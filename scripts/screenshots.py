"""Serve the generated site and capture desktop and mobile PNGs with Playwright.

Install Playwright's Chromium first, then run with uv run --with playwright.
Pass the output folder as the first argument. The server stops on exit.
"""

import argparse
import subprocess
from contextlib import contextmanager
from pathlib import Path
from sys import executable
from time import monotonic, sleep
from urllib.error import URLError
from urllib.parse import urlsplit
from urllib.request import urlopen

from playwright.sync_api import expect, sync_playwright

ROOT = Path(__file__).resolve().parents[1]
CAPTIONS = (
    "A law is like a pile of building blocks",
    "Sometimes a brick says ‘see brick (1)’",
    "Lean is a strict robot",
    "If the string ends on a real brick, ✓ green",
    "If it ends in thin air, the robot writes it down",
)


@contextmanager
def serve(port, directory=ROOT / "site"):
    url = f"http://127.0.0.1:{port}/"
    with subprocess.Popen(
        [executable, "-m", "http.server", str(port), "--bind", "127.0.0.1"],
        cwd=directory, stderr=subprocess.DEVNULL, stdout=subprocess.DEVNULL,
    ) as server:
        try:
            deadline = monotonic() + 8
            while monotonic() < deadline and server.poll() is None:
                try:
                    with urlopen(url, timeout=1) as response:
                        if response.status == 200:
                            break
                except URLError:
                    sleep(.05)
            else:
                raise RuntimeError(f"Local server did not start on port {port}")
            yield url
        finally:
            if server.poll() is None:
                server.terminate()
                server.wait(timeout=5)


def visit(context, url):
    page = context.new_page()
    events = []
    page.on("console", lambda msg: events.append(msg.text) if msg.type == "error" else None)
    page.on("pageerror", lambda error: events.append(str(error)))
    page.on("requestfailed", lambda request: events.append(f"{request.url}: {request.failure}"))
    page.on("response", lambda response: events.append(f"{response.status} {response.url}")
            if response.status >= 400 else None)
    host = urlsplit(url).netloc
    page.on("request", lambda request: events.append(f"External request: {request.url}")
            if urlsplit(request.url).netloc != host else None)
    assert page.goto(url, wait_until="networkidle").ok
    page.evaluate("document.fonts.ready")
    assert page.evaluate("document.fonts.check('700 48px Caveat') && document.fonts.check('400 18px Newsreader')")
    assert not events, events
    return page, events


def no_overflow(page):
    assert page.evaluate("document.documentElement.scrollWidth <= innerWidth"), "Horizontal overflow"


def scroll_pin(page, progress):
    page.evaluate("""(progress) => {
        const pin = document.querySelector(".comic-pin").getBoundingClientRect();
        const stage = document.querySelector(".comic-stage").getBoundingClientRect();
        const nav = document.querySelector(".mast").getBoundingClientRect();
        scrollTo(0, Math.round(scrollY + pin.top - nav.height + (pin.height - stage.height) * progress));
    }""", progress)
    page.wait_for_timeout(850)


def scroll_to(page, selector, viewport_fraction):
    page.locator(selector).evaluate("""(element, fraction) => {
        scrollTo(0, scrollY + element.getBoundingClientRect().top - innerHeight * fraction);
    }""", viewport_fraction)


def animated(browser, url, out, name, width, height):
    with browser.new_context(viewport={"width": width, "height": height},
                             is_mobile=name == "mobile", has_touch=name == "mobile",
                             reduced_motion="no-preference") as context:
        context.grant_permissions(["clipboard-read", "clipboard-write"])
        page, events = visit(context, url)

        def capture(number, suffix):
            no_overflow(page)
            page.screenshot(path=out / f"{name}-{number:02}-{suffix}.png")

        expect(page.locator("html")).to_have_class("js")
        assert page.locator(".comic-stage").evaluate("(node) => getComputedStyle(node).position") == "sticky"
        assert page.locator(".comic-stage").evaluate(
            "(stage) => stage.clientHeight + document.querySelector('.mast').offsetHeight <= innerHeight + 1"
        ), "The stage and its nav exceed the viewport"
        assert page.locator(".hero-links a, .mast a").evaluate_all(
            "(links) => links.filter(link => link.getClientRects().length)"
            ".every(link => link.getBoundingClientRect().height >= 44)"
        ), "A navigation target is too short"
        capture(1, "hero")

        if name == "desktop":
            doodle = page.locator(".doodle").first
            before = doodle.evaluate("(element) => getComputedStyle(element).transform")
            page.evaluate("scrollTo(0, 165)")
            page.wait_for_function(
                "(before) => getComputedStyle(document.querySelector('.doodle')).transform !== before", arg=before
            )

        scroll_to(page, "#problem", .15)
        expect(page.locator("#problem")).not_to_have_class("landing-section problem awaiting")
        page.wait_for_timeout(520)
        capture(2, "problem")

        for index, progress in enumerate((.05, .25, .45, .65, .85, 1)):
            scroll_pin(page, progress)
            expect(page.locator(".pose-caption.active h3")).to_have_text(CAPTIONS[min(index, 4)])
            assert page.locator(".pose-caption.active").evaluate(
                "(element) => element.getBoundingClientRect().bottom <= innerHeight + 1"
            ), "The active caption is clipped"
            capture(index + 3, f"comic-{round(progress * 100):03}")
        scroll_pin(page, .25)
        expect(page.locator(".pose-caption.active h3")).to_have_text(CAPTIONS[1])

        for index, count in enumerate((2, 4, 6)):
            scroll_to(page, f".pipeline-node:nth-child({count})", .66)
            page.wait_for_function(
                "(count) => document.querySelectorAll('.pipeline-node.active').length === count", arg=count
            )
            capture(9 + index, f"pipeline-{index + 1}")

        if name == "mobile":
            for index, key in enumerate(("genuine", "historical", "editorial")):
                scroll_to(page, f".verdict-{key}", .16)
                capture(12 + index, f"example-{key}")
        else:
            scroll_to(page, "#examples", .15)
            capture(12, "examples")

        for selector in (".audit-totals", ".finding-summary"):
            scroll_to(page, selector, .16)
            page.wait_for_function("""(selector) => [...document.querySelectorAll(selector + ' [data-count]')].every(
                node => Number(node.textContent.replaceAll(',', '')) === Number(node.dataset.count)
                  && !node.closest('.awaiting')
            )""", arg=selector)
        if name == "mobile":
            capture(14, "verdict-totals")
        scroll_to(page, "#results", .14)
        capture(14, "results")
        commands = page.locator("#reproduce-commands").inner_text().strip()
        page.get_by_role("button", name="Copy commands").click()
        expect(page.locator(".copy-status")).to_have_text("Copied.")
        assert page.evaluate("navigator.clipboard.readText()") == commands
        page.evaluate("scrollTo(0, document.documentElement.scrollHeight)")
        capture(15, "footer")
        assert not events, events
    print(f"{name}: captions forward and backward, geometry, resources, counters and copy passed")


def static(browser, url, out):
    for mode in ("reduced", "no-js"):
        with browser.new_context(viewport={"width": 1440, "height": 900},
                                 reduced_motion="reduce" if mode == "reduced" else "no-preference",
                                 java_script_enabled=mode != "no-js") as context:
            page, events = visit(context, url)
            expect(page.locator(".comic-panel:visible")).to_have_count(5)
            final = page.locator(".comic-panel").last
            expect(final.locator("h3")).to_have_text(CAPTIONS[-1])
            expect(final.locator("svg")).to_have_attribute("aria-label", CAPTIONS[-1])
            assert page.locator(".comic-stage").evaluate("(node) => getComputedStyle(node).position") == "static"
            assert page.locator(".doodle").first.evaluate("(node) => getComputedStyle(node).transform") == "none"
            reference = page.locator("[data-stat=reference_rows]")
            assert int(reference.inner_text().replace(",", "")) == int(reference.get_attribute("data-count"))
            if mode == "reduced":
                page.locator("#eli5").screenshot(path=out / "desktop-16-reduced.png")
            assert not events, events
    print("Reduced motion and no JavaScript: five static panels, no pin or parallax")


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("output", type=Path)
    parser.add_argument("--port", type=int, choices=range(8790, 8796), default=8794)
    args = parser.parse_args()
    args.output.mkdir(parents=True, exist_ok=True)
    with sync_playwright() as playwright, serve(args.port) as url:
        browser = playwright.chromium.launch(chromium_sandbox=True)
        try:
            animated(browser, url, args.output, "desktop", 1440, 900)
            animated(browser, url, args.output, "mobile", 390, 844)
            static(browser, url, args.output)
        finally:
            browser.close()


if __name__ == "__main__":
    main()

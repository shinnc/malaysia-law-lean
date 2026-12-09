"""Verify and capture the restyled site with Playwright's Chromium."""

import argparse
import csv
from collections import Counter
from pathlib import Path
from tempfile import TemporaryDirectory
from urllib.parse import urljoin

from playwright.sync_api import expect, sync_playwright

from screenshots import CAPTIONS, ROOT, no_overflow, scroll_pin, visit, serve

GENUINE = "finding/24634cca7365acda.html"
HISTORICAL = "finding/9639295c2591106e.html"
PAGES = {
    "landing": "index.html",
    "findings": "findings.html",
    "genuine": GENUINE,
    "historical": HISTORICAL,
    "stats": "stats.html",
    "about": "about.html",
}
SIZES = {"desktop": (1440, 900), "mobile": (390, 844)}


def context_options(width, height, *, reduced=False, javascript=True):
    return dict(viewport={"width": width, "height": height},
                is_mobile=width <= 430, has_touch=width <= 430,
                reduced_motion="reduce" if reduced else "no-preference",
                java_script_enabled=javascript)


def expect_count(page, count):
    expect(page.locator("[data-finding]:visible")).to_have_count(count)
    message = "No findings match these filters." if count == 0 else (
        f"{count} {'finding' if count == 1 else 'findings'}"
    )
    expect(page.locator("#match-count")).to_have_text(message)


def filter_findings(page, counts):
    verdict = page.get_by_label("Verdict")
    document = page.get_by_label("Document")
    expect_count(page, 26)
    assert verdict.evaluate("(node) => node.offsetHeight") >= 44
    assert document.evaluate("(node) => node.offsetHeight") >= 44
    for key, count in (("genuine", 10), ("historical", 16), ("", 26)):
        verdict.select_option(key)
        expect_count(page, count)
        if key:
            expect(page.locator(f'[data-finding]:visible:not([data-verdict="{key}"])')).to_have_count(0)

    keys = document.locator("option").evaluate_all("(options) => options.map(node => node.value).slice(1)")
    assert len(keys) == 7
    for key in keys:
        document.select_option(key)
        expect_count(page, counts[key, "genuine"] + counts[key, "historical"])
        expect(page.locator(f'[data-finding]:visible:not([data-document="{key}"])')).to_have_count(0)
        verdict.select_option("genuine")
        expect_count(page, counts[key, "genuine"])
        verdict.select_option("")
    document.select_option("")
    verdict.select_option("genuine")
    expect_count(page, 10)


def capture_comic(page, out, size):
    scroll_pin(page, .69)
    robot = page.locator('.comic-motion [data-layer="robot"] use')
    expect(robot).to_have_attribute("href", "#verified-robot")
    scroll_pin(page, 1)
    expect(page.locator(".pose-caption.active h3")).to_have_text(CAPTIONS[-1])
    expect(robot).to_have_attribute("href", "#proof-robot")
    expect(page.locator('.comic-motion [data-layer="stop"]')).to_have_css("opacity", "1")
    assert page.locator(".pose-caption.active").evaluate(
        "(caption) => caption.getBoundingClientRect().bottom <= innerHeight"
    ), "The final caption is clipped"
    no_overflow(page)
    page.screenshot(path=out / f"{size}-08-comic-100.png")
    historical = page.locator(".verdict-card.verdict-historical")
    expect(historical.locator("svg.verdict-scroll")).to_have_attribute("aria-hidden", "true")
    historical.screenshot(path=out / f"{size}-landing-historical-icon.png")


def assert_static(page, *, landing):
    assert page.locator("[data-observe]").evaluate_all("""
        (nodes) => nodes.every(node => getComputedStyle(node).opacity === "1" &&
            getComputedStyle(node).transform === "none")
    """)
    if landing:
        expect(page.locator(".comic-panel:visible")).to_have_count(5)
        assert page.locator(".comic-stage").evaluate("(node) => getComputedStyle(node).position") == "static"
        expect(page.locator(".comic-panel").last.locator('use[href="#proof-robot"]')).to_have_count(1)
        expect(page.locator(".comic-panel").last.locator('use[href="#verified-robot"]')).to_have_count(0)


def capture_types(browser, url, out, counts):
    for size, (width, height) in SIZES.items():
        for reduced in (False, True):
            with browser.new_context(**context_options(width, height, reduced=reduced)) as context:
                suffix = "-reduced" if reduced else ""
                for name, path in PAGES.items():
                    page, events = visit(context, urljoin(url, path))
                    no_overflow(page)
                    if reduced:
                        assert_static(page, landing=name == "landing")
                    else:
                        page.wait_for_function("!document.querySelector('h1').classList.contains('awaiting')")
                    page.screenshot(path=out / f"{size}-{name}{suffix}.png")
                    if name == "findings":
                        filter_findings(page, counts)
                        no_overflow(page)
                        page.screenshot(path=out / f"{size}-findings-filtered{suffix}.png")
                    elif name == "landing":
                        if reduced:
                            page.locator(".comic-panel").last.screenshot(path=out / f"{size}-stop-reduced.png")
                        else:
                            capture_comic(page, out, size)
                    assert not events, events
                    page.close()
    print("Desktop and mobile page types, verdict/document filters, animated and static STOP poses passed.")


def assert_nav(page):
    result = page.locator(".mast").evaluate("""
        (header) => {
            const bounds = header.getBoundingClientRect();
            const brand = header.querySelector(".brand").getBoundingClientRect();
            const links = [...header.querySelectorAll(".brand, nav[aria-label='Main navigation'] a")];
            const valid = links.every(link => {
                const rect = link.getBoundingClientRect();
                const range = document.createRange();
                range.selectNodeContents(link);
                const label = range.getBoundingClientRect();
                return rect.height >= 44 && rect.width >= 24 && rect.left >= 0 &&
                    rect.right <= innerWidth && Math.abs(rect.top - brand.top) < 1 &&
                    label.width > 0 && label.left >= rect.left - 1 && label.right <= rect.right + 1 &&
                    label.top >= rect.top && label.bottom <= rect.bottom;
            });
            return {height: bounds.height, valid: links.length === 5 && valid};
        }
    """)
    assert result["height"] <= 72 and result["valid"], result
    chapters = page.locator(".mast .chapter-nav")
    if chapters.count():
        expect(chapters).to_be_hidden()


def navigate_mobile(browser, url, out):
    for width in (320, 360, 390, 430):
        with browser.new_context(**context_options(width, 844)) as context:
            for name in ("landing", "genuine"):
                page, events = visit(context, urljoin(url, PAGES[name]))
                no_overflow(page)
                assert_nav(page)
                page.locator(".mast").screenshot(path=out / f"nav-{width}-{name}.png")
                page.keyboard.press("Tab")
                expect(page.get_by_role("link", name="Skip to content")).to_be_focused()
                page.keyboard.press("Enter")
                expect(page.locator("main#content")).to_be_focused()
                assert not events, events
                page.close()
    print("Single-row mobile nav, tap targets, label bounds and skip link passed at 320/360/390/430px.")


def check_all_pages(browser, url):
    with browser.new_context(**context_options(390, 844)) as context:
        for path in sorted((ROOT / "site").rglob("*.html")):
            relative = path.relative_to(ROOT / "site").as_posix()
            page, events = visit(context, urljoin(url, relative))
            no_overflow(page)
            assert_nav(page)
            assert page.evaluate("""
                [...document.fonts].some(font => font.family === "Caveat" && font.status === "loaded") &&
                [...document.fonts].some(font => font.family === "Newsreader" && font.status === "loaded")
            """), relative
            assert not events, events
            page.close()
    print(f"All 30 pages passed mobile layout and request checks at {url}")


def check_no_js(browser, url):
    with browser.new_context(**context_options(390, 844, javascript=False)) as context:
        for name, path in PAGES.items():
            page, events = visit(context, urljoin(url, path))
            no_overflow(page)
            assert_static(page, landing=name == "landing")
            if name == "findings":
                expect(page.locator(".filters")).to_be_hidden()
                expect_count(page, 26)
            assert not events, events
            page.close()
    print("All page types work without JavaScript. All 26 findings remain visible.")


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("output", type=Path)
    parser.add_argument("--port", type=int, choices=range(8790, 8796), default=8794)
    args = parser.parse_args()
    args.output.mkdir(parents=True, exist_ok=True)
    with (ROOT / "results/faults.csv").open(encoding="utf-8", newline="") as stream:
        counts = Counter((row["document"], row["verdict"]) for row in csv.DictReader(stream))

    with sync_playwright() as playwright:
        browser = playwright.chromium.launch(chromium_sandbox=True)
        try:
            with serve(args.port) as url:
                capture_types(browser, url, args.output, counts)
                navigate_mobile(browser, url, args.output)
                check_all_pages(browser, url)
                check_no_js(browser, url)
            with TemporaryDirectory(dir=args.output.parent) as temporary:
                directory = Path(temporary)
                (directory / "malaysia-law-lean-public").symlink_to(ROOT / "site", target_is_directory=True)
                with serve(args.port, directory) as url:
                    check_all_pages(browser, urljoin(url, "malaysia-law-lean-public/"))
        finally:
            browser.close()


if __name__ == "__main__":
    main()

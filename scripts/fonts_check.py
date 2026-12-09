"""Check computed typography and capture screenshots of the generated site."""

import argparse
from collections import defaultdict
from pathlib import Path
from urllib.parse import urljoin

from playwright.sync_api import sync_playwright

from screenshots import ROOT, no_overflow, serve, visit
from screenshots_restyle import assert_nav

CAPTURES = {
    "landing-brand": "index.html",
    "findings": "findings.html",
    "finding-const-art25-1": "finding/9639295c2591106e.html",
    "about-const": "about.html#const",
    "stats": "stats.html",
}
VIEWPORTS = {"desktop": (1440, 900), "mobile": (390, 844)}
REPRESENTATIVE_DETAILS = ("24634cca7365acda", "9639295c2591106e")


def new_context(browser, width, height):
    return browser.new_context(
        viewport={"width": width, "height": height},
        has_touch=width <= 430,
        reduced_motion="reduce",
    )


def check_font(page, selector, count, family, weight):
    styles = page.locator(selector).evaluate_all("""nodes => nodes.map(node => {
        const {fontFamily, fontWeight} = getComputedStyle(node);
        return [fontFamily, fontWeight];
    })""")
    assert len(styles) == count, (page.url, selector, len(styles))
    for stack, actual_weight in styles:
        first_family = stack.split(",")[0].strip(' \"\'')
        assert (first_family, actual_weight) == (family, weight), (page.url, selector, stack, actual_weight)
        if family != "Caveat":
            assert "Caveat" not in stack, (page.url, selector, stack)
    return {f"{stack} ({actual_weight})" for stack, actual_weight in styles}


def check_text_width(page, selector):
    clipped = page.locator(selector).evaluate_all("""nodes => nodes.filter(node => {
        const box = node.getBoundingClientRect();
        const range = document.createRange();
        range.selectNodeContents(node);
        return [...range.getClientRects()].some(rect => rect.left < box.left - 1 || rect.right > box.right + 1);
    }).map(node => node.textContent)""")
    assert not clipped, (page.url, selector, clipped)


def check_source_anchor(page):
    assert page.locator("#const").evaluate("""node => {
        const top = node.getBoundingClientRect().top;
        return location.hash === '#const' && top >= document.querySelector('.mast').offsetHeight && top < innerHeight;
    }"""), page.url


def check_pages(browser, url, site, out, before):
    pages = sorted(path.relative_to(site).as_posix() for path in site.rglob("*.html"))
    assert len(pages) == 30, len(pages)
    assert all(f"finding/{key}.html" in pages for key in REPRESENTATIVE_DETAILS)
    family, weight = ("Caveat", "700") if before else ("Newsreader", "600")
    results = defaultdict(set)

    for width in (320, 390):
        with new_context(browser, width, 844) as context:
            for path in pages:
                target = path + "#const" if path == "about.html" else path
                page, events = visit(context, urljoin(url, target))
                no_overflow(page)
                assert_nav(page)
                results[f"{width}px nav height"].add(f"{page.locator('.mast').bounding_box()['height']:g}px")
                brand = page.locator(".mast .brand")
                assert brand.inner_text() == "Malaysia Law in Lean", page.url
                results["Brand text"].update(check_font(page, ".mast .brand", 1, "Caveat", "700"))
                if before:
                    assert not brand.locator(".brand-code").count(), page.url
                    results["Brand Lean"].update(results["Brand text"])
                else:
                    assert brand.locator(".brand-code").inner_text() == "Lean", page.url
                    assert brand.evaluate("""node => [...node.childNodes]
                        .filter(child => child.nodeType === Node.TEXT_NODE)
                        .map(child => child.textContent).join('').trim() === 'Malaysia Law in'""")
                    results["Brand Lean"].update(check_font(page, ".brand .brand-code", 1, "ui-monospace", "700"))

                if path.startswith("finding/"):
                    results["Detail titles"].update(check_font(page, "main > h1", 1, family, weight))
                    results["Detail marks"].update(check_font(page, "main > h1 > mark", 1, family, weight))
                    check_font(page, ".detail-sheet h2", 2, "Caveat", "700")
                    check_text_width(page, "main > h1")
                else:
                    results["Page titles"].update(check_font(page, "main h1", 1, "Caveat", "700"))
                if path == "findings.html":
                    results["Findings card titles"].update(check_font(page, ".findings h2", 26, family, weight))
                    check_font(page, ".findings h2 > a", 26, family, weight)
                    check_text_width(page, ".findings h2")
                if path == "about.html":
                    check_source_anchor(page)
                    results["About statute titles"].update(check_font(page, ".source h3", 7, family, weight))
                    check_font(page, ".data-section > h2", 3, "Caveat", "700")
                    check_text_width(page, ".source h3")
                if path == "stats.html":
                    results["Stats reprint names"].update(check_font(
                        page, 'tbody th[scope="row"] > a', 7, "Newsreader", "400" if before else "600"))
                    check_font(page, "tbody th .reprint-date", 7, "Newsreader", "400")
                if path in ("index.html", CAPTURES["finding-const-art25-1"]):
                    name = "landing" if path == "index.html" else "finding-const-art25-1"
                    page.locator(".mast").screenshot(path=out / f"nav-{width}-{name}.png")
                assert not events, (page.url, events)
                page.close()

    for label, styles in results.items():
        print(f"{label}: {', '.join(sorted(styles))}")
    print("All 30 pages passed font, text width and single-row navigation checks at 320px and 390px.")


def capture_pages(browser, url, out):
    for size, (width, height) in VIEWPORTS.items():
        with new_context(browser, width, height) as context:
            for name, path in CAPTURES.items():
                page, events = visit(context, urljoin(url, path))
                if name == "about-const":
                    check_source_anchor(page)
                page.screenshot(path=out / f"{size}-{name}.png")
                assert not events, (page.url, events)
                page.close()


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("output", type=Path)
    parser.add_argument("--site", type=Path, default=ROOT / "site")
    parser.add_argument("--port", type=int, default=8792)
    parser.add_argument("--browser", choices=("chromium", "firefox", "webkit"), default="chromium")
    parser.add_argument("--before", action="store_true", help="Expect the original fonts in a baseline build")
    args = parser.parse_args()
    args.output.mkdir(parents=True, exist_ok=True)
    launch_options = {"chromium_sandbox": True} if args.browser == "chromium" else {}

    with sync_playwright() as playwright:
        browser = getattr(playwright, args.browser).launch(**launch_options)
        try:
            print(f"{args.browser} {browser.version}")
            with serve(args.port, args.site.resolve()) as url:
                check_pages(browser, url, args.site, args.output, args.before)
                capture_pages(browser, url, args.output)
        finally:
            browser.close()
    print("Captured 10 viewport screenshots and 4 navigation crops.")


if __name__ == "__main__":
    main()

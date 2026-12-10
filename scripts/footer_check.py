"""Measure every site's footer at desktop and mobile sizes with Playwright."""

import argparse
import json
from pathlib import Path
from urllib.parse import urljoin

from playwright.sync_api import sync_playwright

from screenshots import ROOT, serve, visit

VIEWPORTS = {"desktop": (1440, 900), "mobile": (390, 844)}
CAPTURES = {"index.html": "landing", "findings.html": "findings", "about.html": "about"}


def measure(page):
    return page.locator("footer.wrap > p").evaluate("""paragraph => {
        const footer = paragraph.parentElement;
        const box = getComputedStyle(footer);
        const container = footer.getBoundingClientRect().width
            - parseFloat(box.paddingLeft) - parseFloat(box.paddingRight)
            - parseFloat(box.borderLeftWidth) - parseFloat(box.borderRightWidth);
        const width = paragraph.getBoundingClientRect().width;
        const style = getComputedStyle(paragraph);
        return {
            container_px: container,
            paragraph_px: width,
            ratio: width / container,
            scroll_width: document.documentElement.scrollWidth,
            inner_width: innerWidth,
            max_width: style.maxWidth,
            text: paragraph.textContent.trim(),
            font: [style.fontFamily, style.fontSize, style.fontWeight, style.lineHeight],
            color: style.color,
        };
    }""")


def capture(page, output):
    page.evaluate("scrollTo({top: document.documentElement.scrollHeight, behavior: 'instant'})")
    assert page.locator("footer.wrap").evaluate("""footer => {
        const rect = footer.getBoundingClientRect();
        return rect.top >= 0 && rect.bottom <= innerHeight + 1;
    }"""), page.url
    page.screenshot(path=output)


def check(browser, url, args, pages):
    rows = []
    for name, (width, height) in VIEWPORTS.items():
        with browser.new_context(
            viewport={"width": width, "height": height},
            has_touch=name == "mobile",
            reduced_motion="reduce",
        ) as context:
            for path in pages:
                page, errors = visit(context, urljoin(url, path))
                result = measure(page)
                location = (path, width, height)
                assert result["inner_width"] == width, (location, result)
                assert result["scroll_width"] <= width, (location, "horizontal overflow", result)
                gap = result["container_px"] - result["paragraph_px"]
                if args.phase == "after":
                    assert abs(gap) <= 1, (location, "footer width mismatch", result)
                elif name == "desktop":
                    assert gap > 1, (location, "baseline cap did not narrow the footer", result)
                if args.shots and path in CAPTURES:
                    capture(page, args.shots / f"{name}-{CAPTURES[path]}-footer.png")
                assert not errors, (location, errors)
                rows.append({"page": path, "viewport": [width, height], **result})
                page.close()
    return rows


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("phase", choices=("before", "after"))
    parser.add_argument("output", type=Path, help="JSON report path")
    parser.add_argument("--site", type=Path, default=ROOT / "site")
    parser.add_argument("--shots", type=Path, help="Capture six footer screenshots in this directory")
    parser.add_argument("--port", type=int, default=8792)
    args = parser.parse_args()
    pages = sorted(path.relative_to(args.site).as_posix() for path in args.site.rglob("*.html"))
    assert len(pages) == 30 and len([path for path in pages if path.startswith("finding/")]) == 26, pages
    if args.shots:
        args.shots.mkdir(parents=True, exist_ok=True)

    with sync_playwright() as playwright:
        browser = playwright.chromium.launch(headless=True)
        try:
            report = {"browser": f"Chromium {browser.version}", "phase": args.phase}
            with serve(args.port, args.site) as url:
                report["measurements"] = check(browser, url, args, pages)
        finally:
            browser.close()

    args.output.parent.mkdir(parents=True, exist_ok=True)
    args.output.write_text(json.dumps(report, indent=2) + "\n", encoding="utf-8")
    print(f"{report['browser']}: {len(report['measurements'])} {args.phase} measurements passed")


if __name__ == "__main__":
    main()

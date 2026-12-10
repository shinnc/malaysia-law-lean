"""Check generated pages, source links and site-relative resources."""

import argparse
import re
from collections import Counter
from html.parser import HTMLParser
from urllib.parse import unquote, urljoin, urlsplit
from urllib.request import urlopen

from build_site import DISCLAIMER, SITE, SITE_URL, read_records

NOT_FOUND = SITE / "404.html"
FOOTER_LINK = "Source code on GitHub"


def css_references(path):
    return re.findall(r"""url\(\s*['"]?([^'")\s]+)['"]?\s*\)""", path.read_text(encoding="utf-8"))


class Page(HTMLParser):
    def __init__(self, text):
        super().__init__()
        self.ids = Counter()
        self.findings = Counter()
        self.links = []
        self.icons = []
        self.descriptions = []
        self.footer = False
        self.footer_text = []
        self.feed(text)

    def handle_starttag(self, tag, attrs):
        attrs = dict(attrs)
        if "id" in attrs:
            self.ids[attrs["id"]] += 1
        if "data-finding" in attrs:
            self.findings[attrs["data-finding"]] += 1
        for attr in ("href", "src", "action"):
            if attr in attrs:
                self.links.append((tag, attr, attrs[attr]))
        if tag == "link" and attrs.get("rel") == "icon":
            self.icons.append(attrs["href"])
        if tag == "meta" and attrs.get("name") == "description":
            self.descriptions.append(attrs["content"])
        if tag == "footer":
            self.footer = True

    def handle_endtag(self, tag):
        if tag == "footer":
            self.footer = False

    def handle_data(self, data):
        if self.footer:
            self.footer_text.append(data)


def canonical_url(path):
    """The canonical URL the page is expected to declare."""
    name = path.relative_to(SITE).as_posix()
    return SITE_URL if name == "index.html" else SITE_URL + name


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--url", help="HTTP URL of the site root, ending in /")
    args = parser.parse_args()
    if args.url and not args.url.endswith("/"):
        parser.error("--url must end in /")

    _, findings = read_records()
    pages = {path: Page(path.read_text(encoding="utf-8")) for path in SITE.rglob("*.html")}
    names = ("index", "findings", "stats", "about")
    expected = {SITE / f"{name}.html" for name in names}
    expected.update(SITE / "finding" / f"{row['id']}.html" for row in findings)
    expected.add(NOT_FOUND)
    assert pages.keys() == expected, "Site pages differ from the publication records"
    assert pages[SITE / "findings.html"].findings == Counter(row["id"] for row in findings)
    for row in findings:
        detail = pages[SITE / "finding" / f"{row['id']}.html"]
        assert ("a", "href", row["source_url"]) in detail.links, row["id"]

    resources = set(pages)
    relative = 0
    for path, page in pages.items():
        assert max(page.ids.values()) == 1, f"Duplicate ID in {path.name}"
        footer = " ".join("".join(page.footer_text).split())
        prefix = "/" if path == NOT_FOUND else "../" if path.parent != SITE else ""
        icon = f"{prefix}favicon.svg"
        assert page.icons == [icon], f"Missing or incorrect favicon in {path.name}"
        assert len(page.descriptions) == 1 and page.descriptions[0].strip(), path.name
        assert footer == f"{DISCLAIMER} {FOOTER_LINK}", f"Missing or different footer in {path.name}"
        for tag, attr, reference in page.links:
            url = urlsplit(reference)
            if url.path.startswith("/") and not url.netloc:
                assert path == NOT_FOUND, f"Root-relative link in {path.name}: {reference}"
                target = (SITE / unquote(url.path.lstrip("/"))).resolve()
                assert target.is_relative_to(SITE) and target.is_file(), (path, reference)
                relative += 1
                resources.add(target)
                continue
            if url.scheme or url.netloc:
                canonical = tag == "link" and attr == "href" and reference == canonical_url(path)
                assert ((tag, attr) == ("a", "href") or canonical) and url.scheme == "https", (path, reference)
                continue
            target = (path.parent / unquote(url.path)).resolve() if url.path else path
            assert target.is_relative_to(SITE) and target.is_file(), (path, reference)
            if url.fragment:
                assert target in pages and pages[target].ids[unquote(url.fragment)] == 1, (path, reference)
            relative += 1
            resources.add(target)

    for path in sorted(resources):
        if path.suffix != ".css":
            continue
        for reference in css_references(path):
            url = urlsplit(reference)
            assert not (url.scheme or url.netloc or url.path.startswith("/")), (path, reference)
            target = (path.parent / unquote(url.path)).resolve()
            assert target.is_relative_to(SITE) and target.is_file(), (path, reference)
            relative += 1
            resources.add(target)

    print(f"{len(pages)} exact footers, {len(findings)} findings, {relative} valid relative links and anchors.")
    if args.url:
        for target in sorted(resources):
            url = urljoin(args.url, target.relative_to(SITE).as_posix())
            with urlopen(url, timeout=10) as response:
                assert response.status == 200 and response.read() == target.read_bytes(), url
        with urlopen(args.url, timeout=10) as response:
            assert response.status == 200 and response.read() == (SITE / "index.html").read_bytes(), args.url
        print(f"{len(resources)} files and the directory index returned HTTP 200 with matching bytes at {args.url}")


if __name__ == "__main__":
    main()

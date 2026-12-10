"""Check the shared shell and local assets in all generated site pages."""

import re
import sys
import unittest
from pathlib import Path
from urllib.parse import urlsplit

ROOT = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(ROOT / "tools"))

from build_site import DISCLAIMER, REPO_URL, SITE, SITE_URL
from check_site import FOOTER_LINK, NOT_FOUND
from check_site import Page, css_references


class RestyleTest(unittest.TestCase):
    def test_all_pages_share_the_notebook_shell(self):
        pages = sorted(SITE.rglob("*.html"))
        self.assertEqual(len(pages), 31)
        overview = (SITE / "index.html").read_text(encoding="utf-8")
        header = re.search(r'<header class="mast">.*?</header>', overview, re.S).group()
        header = re.sub(r'\n      <nav class="chapter-nav".*?</nav>', "", header, flags=re.S)
        header = header.replace(' aria-current="page"', "")

        for path in pages:
            with self.subTest(page=path.relative_to(SITE)):
                markup = path.read_text(encoding="utf-8")
                page = Page(markup)
                prefix = "/" if path == NOT_FOUND else "../" if path.parent != SITE else ""
                stylesheets = [href for tag, attr, href in page.links
                               if (tag, attr) == ("link", "href") and href.endswith(".css")]
                self.assertEqual(stylesheets, ["site.css", "landing.css"] if path.name == "index.html"
                                 else [f"{prefix}site.css"])
                self.assertEqual(page.icons, [f"{prefix}favicon.svg"])
                self.assertEqual(len(page.descriptions), 1)
                self.assertTrue(page.descriptions[0])
                for tag, attr, href in page.links:
                    if (tag, attr) == ("a", "href"):
                        continue
                    url = urlsplit(href)
                    if (tag, attr) == ("link", "href") and href.startswith("https://malaysia-law-lean.pages.dev/"):
                        continue  # canonical link; checked by the canonical test
                    if path == NOT_FOUND and href.startswith("/"):
                        continue  # root-relative assets on the 404 page; checked by the 404 test
                    self.assertFalse(url.scheme or url.netloc or url.path.startswith("/"), href)
                observed = re.search(r'<header class="mast">.*?</header>', markup, re.S).group()
                chapters = r'\n      <nav class="chapter-nav".*?</nav>'
                if path.name == "index.html":
                    self.assertRegex(observed, r'<nav class="chapter-nav"')
                    observed = re.sub(chapters, "", observed, flags=re.S)
                else:
                    self.assertNotIn("chapter-nav", observed)
                observed = observed.replace(' aria-current="page"', "")
                if prefix:
                    observed = observed.replace(f'href="{prefix}', 'href="')
                self.assertEqual(observed, header)
                self.assertEqual(" ".join("".join(page.footer_text).split()), f"{DISCLAIMER} {FOOTER_LINK}")
                self.assertIn('<html lang="en">', markup)
                self.assertRegex(markup, r'<main [^>]*id="content"')
                self.assertIn('<a class="skip" href="#content">', markup)

    def test_styles_reference_local_fonts(self):
        for name in ("site.css", "landing.css"):
            self.assertNotIn("@import", (SITE / name).read_text(encoding="utf-8").lower())
        self.assertEqual(css_references(SITE / "landing.css"), [])
        fonts = css_references(SITE / "site.css")
        self.assertEqual(len(fonts), 3)
        for reference in fonts:
            self.assertRegex(reference, r"^fonts/[\w-]+\.woff2$")
            self.assertTrue((SITE / reference).is_file())

    def test_only_verified_pose_has_the_chest_tick(self):
        overview = (SITE / "index.html").read_text(encoding="utf-8")
        panels = re.findall(r'<li class="comic-panel">.*?</li>', overview, re.S)
        self.assertEqual(len(panels), 5)
        self.assertIn('href="#verified-robot"', panels[3])
        self.assertIn('href="#proof-robot"', panels[4])
        self.assertNotIn('href="#verified-robot"', panels[4])
        self.assertIn('aria-label="If it ends in thin air, the robot writes it down"', panels[4])
        self.assertIn('>FLAGGED</text>', overview)


if __name__ == "__main__":
    unittest.main()


class CanonicalTest(unittest.TestCase):
    def test_every_page_declares_its_pages_dev_canonical_url(self):
        pages = sorted(SITE.rglob("*.html"))
        self.assertEqual(len(pages), 31)
        for path in pages:
            name = path.relative_to(SITE).as_posix()
            if path == NOT_FOUND:
                continue  # the 404 page is noindex and has no canonical URL
            expected = SITE_URL if name == "index.html" else SITE_URL + name
            markup = path.read_text(encoding="utf-8")
            with self.subTest(page=name):
                self.assertIn(f'<link rel="canonical" href="{expected}">', markup)
                self.assertIn(f'<meta property="og:url" content="{expected}">', markup)

    def test_landing_links_to_the_public_repository(self):
        markup = (SITE / "index.html").read_text(encoding="utf-8")
        self.assertIn(f'href="{REPO_URL}"', markup)


class NotFoundAndCrossLinkTest(unittest.TestCase):
    def test_not_found_page_uses_the_shared_shell_and_root_relative_links(self):
        markup = NOT_FOUND.read_text(encoding="utf-8")
        self.assertIn("<title>Page not found | Malaysia Law in Lean</title>", markup)
        self.assertIn('<meta name="robots" content="noindex">', markup)
        self.assertNotIn('rel="canonical"', markup)
        self.assertIn('<span class="brand-code">Lean</span>', markup)
        self.assertIn('<link rel="icon" type="image/svg+xml" href="/favicon.svg">', markup)
        self.assertIn('<link rel="stylesheet" href="/site.css">', markup)
        self.assertRegex(markup, r'<h1[^>]*><mark>Page not found</mark></h1>')
        actions = re.search(r'<p class="not-found-actions">(.*?)</p>', markup, re.S).group(1)
        self.assertIn('href="/index.html"', actions)
        self.assertIn('href="/findings.html"', actions)
        # Every site link on the 404 page is root-relative so nested missing paths still resolve.
        for href in re.findall(r'(?:href|src)="([^"]+)"', markup):
            if not href.startswith(("https://", "#")):
                self.assertTrue(href.startswith("/"), href)

    def test_every_page_links_the_github_source_in_nav_and_footer(self):
        pages = sorted(SITE.rglob("*.html"))
        self.assertEqual(len(pages), 31)
        for path in pages:
            markup = path.read_text(encoding="utf-8")
            with self.subTest(page=path.relative_to(SITE)):
                header = re.search(r'<header class="mast">.*?</header>', markup, re.S).group()
                footer = re.search(r"<footer.*?</footer>", markup, re.S).group()
                self.assertIn(f'<a class="nav-github" href="{REPO_URL}">GitHub</a>', header)
                self.assertIn(f'<a href="{REPO_URL}">Source code on GitHub</a>', footer)

    def test_landing_and_about_link_the_github_source_in_the_page_body(self):
        for name in ("index.html", "about.html"):
            markup = (SITE / name).read_text(encoding="utf-8")
            main = re.search(r"<main.*?</main>", markup, re.S).group()
            with self.subTest(page=name):
                self.assertIn(f'href="{REPO_URL}"', main)

    def test_readme_links_the_live_site_near_the_top(self):
        lines = (ROOT / "README.md").read_text(encoding="utf-8").splitlines()
        self.assertIn(f"**Live site:** <{SITE_URL}>", lines[:6])

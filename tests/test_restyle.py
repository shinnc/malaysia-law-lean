"""Check the shared shell and local assets in all generated site pages."""

import re
import sys
import unittest
from pathlib import Path
from urllib.parse import urlsplit

ROOT = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(ROOT / "tools"))

from build_site import DISCLAIMER, REPO_URL, SITE, SITE_URL
from check_site import Page, css_references


class RestyleTest(unittest.TestCase):
    def test_all_pages_share_the_notebook_shell(self):
        pages = sorted(SITE.rglob("*.html"))
        self.assertEqual(len(pages), 30)
        overview = (SITE / "index.html").read_text(encoding="utf-8")
        header = re.search(r'<header class="mast">.*?</header>', overview, re.S).group()
        header = re.sub(r'\n      <nav class="chapter-nav".*?</nav>', "", header, flags=re.S)
        header = header.replace(' aria-current="page"', "")

        for path in pages:
            with self.subTest(page=path.relative_to(SITE)):
                markup = path.read_text(encoding="utf-8")
                page = Page(markup)
                prefix = "" if path.parent == SITE else "../"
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
                    self.assertFalse(url.scheme or url.netloc or url.path.startswith("/"), href)
                observed = re.search(r'<header class="mast">.*?</header>', markup, re.S).group()
                chapters = r'\n      <nav class="chapter-nav".*?</nav>'
                if path.name == "index.html":
                    self.assertRegex(observed, r'<nav class="chapter-nav"')
                    observed = re.sub(chapters, "", observed, flags=re.S)
                else:
                    self.assertNotIn("chapter-nav", observed)
                observed = observed.replace(' aria-current="page"', "").replace(f'href="{prefix}', 'href="')
                self.assertEqual(observed, header)
                self.assertEqual(" ".join("".join(page.footer_text).split()), DISCLAIMER)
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
        self.assertEqual(len(pages), 30)
        for path in pages:
            name = path.relative_to(SITE).as_posix()
            expected = SITE_URL if name == "index.html" else SITE_URL + name
            markup = path.read_text(encoding="utf-8")
            with self.subTest(page=name):
                self.assertIn(f'<link rel="canonical" href="{expected}">', markup)
                self.assertIn(f'<meta property="og:url" content="{expected}">', markup)

    def test_landing_links_to_the_public_repository(self):
        markup = (SITE / "index.html").read_text(encoding="utf-8")
        self.assertIn(f'href="{REPO_URL}"', markup)

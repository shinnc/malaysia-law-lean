"""Check the generated markup and shared rules for the site typography."""

import re
import sys
import unittest
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(ROOT / "tools"))

from build_site import SITE
from check_site import Page


class FontsTest(unittest.TestCase):
    def test_all_pages_use_the_shared_brand_and_stylesheet(self):
        paths = sorted(SITE.rglob("*.html"))
        self.assertEqual(len(paths), 31)
        for path in paths:
            with self.subTest(page=path.relative_to(SITE)):
                html = path.read_text(encoding="utf-8")
                prefix = "/" if path == SITE / "404.html" else "../" if path.parent != SITE else ""
                brand = (f'<a class="brand" href="{prefix}index.html">Malaysia Law in '
                         '<span class="brand-code">Lean</span></a>')
                self.assertEqual(html.count(brand), 1)
                self.assertEqual(html.count('<span class="brand-code">Lean</span>'), 1)
                self.assertIn(f'<link rel="stylesheet" href="{prefix}site.css">', html)
                self.assertIn("| Malaysia Law in Lean</title>", html)
                self.assertNotIn("Malaysia Law in Lean", "".join(Page(html).footer_text))

    def test_monospace_brand_and_clean_legal_title_rules(self):
        css = (SITE / "site.css").read_text(encoding="utf-8")
        self.assertRegex(css, r"--mono:\s*ui-monospace,[^;]+,\s*monospace;")
        brand_rule = re.search(r"\.brand-code\s*\{([^}]+)\}", css)
        self.assertIsNotNone(brand_rule)
        self.assertIn("font-family: var(--mono);", brand_rule[1])

        clean_selectors = set()
        for selectors, declarations in re.findall(r"([^{}]+)\{([^{}]+)\}", css):
            if "font-family: var(--body);" in declarations and "font-weight: 600;" in declarations:
                self.assertNotIn("var(--hand)", declarations)
                clean_selectors.update(selector.strip() for selector in selectors.split(","))
        self.assertTrue({".findings h2", ".finding-title", ".source h3",
                         'tbody th[scope="row"] > a'} <= clean_selectors)

    def test_legal_title_rules_target_generated_headings(self):
        findings = (SITE / "findings.html").read_text(encoding="utf-8")
        self.assertIn('class="findings"', findings)
        self.assertEqual(len(re.findall(r'<h2><a href="finding/[^"/]+\.html">[^<]+</a></h2>', findings)), 26)
        details = sorted((SITE / "finding").glob("*.html"))
        self.assertEqual(len(details), 26)
        for path in details:
            with self.subTest(page=path.name):
                self.assertRegex(path.read_text(encoding="utf-8"),
                                 r'<h1 class="finding-title" data-observe><mark>[^<]+</mark></h1>')

        about = (SITE / "about.html").read_text(encoding="utf-8")
        stats = (SITE / "stats.html").read_text(encoding="utf-8")
        source_ids = {"const", "act388", "act136", "act709", "act265", "act56", "act574"}
        self.assertEqual(set(re.findall(r'<section class="source" id="([^"]+)">\s*<h3>', about)), source_ids)
        self.assertEqual(set(re.findall(r'<th scope="row">\s*<a href="about\.html#([^"]+)">', stats)), source_ids)


if __name__ == "__main__":
    unittest.main()

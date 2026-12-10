"""Check landing counts in the generated HTML against the public records."""

import csv
import sys
import unittest
from collections import Counter
from html.parser import HTMLParser
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(ROOT / "tools"))

from common import load
from landing_stats import STATS, derive


class LandingNumbers(HTMLParser):
    def __init__(self, html):
        super().__init__()
        self.numbers = {}
        self.counts = {}
        self.key = None
        self.feed(html)

    def handle_starttag(self, tag, attrs):
        attrs = dict(attrs)
        if tag == "span" and "data-stat" in attrs:
            self.key = attrs["data-stat"]
            if self.key in self.numbers:
                raise ValueError(f"Duplicate landing number: {self.key}")
            self.numbers[self.key] = ""
            if "data-count" in attrs:
                self.counts[self.key] = int(attrs["data-count"])

    def handle_data(self, data):
        if self.key:
            self.numbers[self.key] += data

    def handle_endtag(self, tag):
        if tag == "span":
            self.key = None


class LandingTest(unittest.TestCase):
    def test_built_numbers_match_tracked_evidence(self):
        stats = load(STATS)
        self.assertEqual(stats, derive())
        page = LandingNumbers((ROOT / "site/index.html").read_text(encoding="utf-8"))
        expected = {key: item["value"] for key, item in stats.items()}
        self.assertEqual(page.numbers, {key: f"{value:,}" for key, value in expected.items()})
        self.assertEqual(page.counts, {key: expected[key] for key in
                                      ("documents", "reference_rows", "provisions",
                                       "findings", "genuine", "historical", "editorial")})

    def test_reference_coverage(self):
        counts = {key: item["value"] for key, item in derive().items()}
        self.assertEqual(counts["lean_checked"], counts["resolved"] + counts["failure_theorems"])
        self.assertEqual(counts["unchecked"], counts["out_of_corpus"] +
                         counts["context_not_supported"] + counts["ambiguous"])
        self.assertEqual(counts["reference_rows"], counts["lean_checked"] + counts["unchecked"])
        self.assertEqual(counts["textual_faults"], 8)
        self.assertEqual(counts["certified_findings"], 25)

    def test_findings_counts_match_csv(self):
        with (ROOT / "results/faults.csv").open(encoding="utf-8", newline="") as stream:
            counts = Counter(row["verdict"] for row in csv.DictReader(stream))
        page = LandingNumbers((ROOT / "site/index.html").read_text(encoding="utf-8"))
        self.assertEqual(counts, {"genuine": 9, "historical": 16, "editorial": 1})
        for verdict, count in counts.items():
            self.assertEqual(page.numbers[verdict], str(count))
        self.assertEqual(page.numbers["findings"], str(counts.total()))


if __name__ == "__main__":
    unittest.main()

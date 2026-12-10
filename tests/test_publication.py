"""Check the publication join, export parity and reader-facing citations."""

import csv
import sys
import unittest
from collections import Counter
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(ROOT / "tools"))

from build_site import SITE, citation_label, read_records
from common import load
from publish_findings import join, reviewed_verdicts


class PublicationTests(unittest.TestCase):
    def test_join_and_exports_match_review(self):
        sources, rows = read_records()
        candidate_fields = {"verdict", "reason", "document_title", "source", "source_url"}
        candidates = [{key: value for key, value in row.items() if key not in candidate_fields} for row in rows]
        reviews = reviewed_verdicts()
        self.assertEqual(len(candidates), 26)
        self.assertEqual(join(candidates, reviews, sources), rows)
        with self.assertRaisesRegex(ValueError, "IDs must match exactly"):
            join(candidates[:-1], reviews, sources)
        with (ROOT / "results/faults.csv").open(encoding="utf-8", newline="") as stream:
            self.assertEqual(list(csv.DictReader(stream)), [
                {key: str(value) for key, value in row.items()} for row in rows
            ])
        self.assertEqual(load(ROOT / "results/summary.json")["by_verdict"],
                         Counter(row["verdict"] for row in rows))
        editorial, = [row for row in rows if row["verdict"] == "editorial"]
        self.assertEqual(editorial["id"], "53fbaea624112069")
        self.assertIs(editorial["historical"], True)
        self.assertEqual(editorial["basis"], "mechanical")
        self.assertNotIn("Lean:", editorial["note"])

    def test_citation_labels_cover_the_public_records(self):
        examples = {
            "const/art25/1": "Article 25(1)",
            "act265/s60c/1a": "Section 60C(1A)",
            "act709/s2/4/b": "Section 2(4)(b)",
            "const/schedule8/partii/item21/1/b": "Schedule 8, Part II, Section 21(1)(b)",
            "const/schedule9/listi/item27": "Schedule 9, List I, Item 27",
            "act388/s66/def-house-of-representatives": "Section 66, definition of “house of representatives”",
        }
        for key, label in examples.items():
            with self.subTest(key=key):
                self.assertEqual(citation_label(key), label)
        _, rows = read_records()
        self.assertEqual(len(rows), 26)
        for row in rows:
            page = (SITE / "finding" / f'{row["id"]}.html').read_text(encoding="utf-8")
            self.assertIn("<summary>Technical details</summary>", page)
            self.assertNotIn(row["location_id"], page.split("<details")[0])
            self.assertNotIn('<details open', page)

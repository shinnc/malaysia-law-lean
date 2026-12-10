"""Regression cases whose targets are visible on the reviewed pages."""
import csv
import json
import re
import sys
from collections import Counter
from pathlib import Path

from audit_inputs import require_parsed

ROOT = Path(__file__).resolve().parent.parent
sys.path.insert(0, str(ROOT / "tools"))

from references import Catalog, extract

require_parsed(ROOT)
refs = json.loads((ROOT / "data/parsed/references.json").read_text())
cases = [
    ("const/art48/3", 97, "paragraph (d) or paragraph (e) of Clause (1)", {"const/art48/1/d", "const/art48/1/e"}),
    ("const/art48/4/a/i", 97, "the aforesaid paragraph (e)", {"const/art48/1/e"}),
    ("const/art159/4/a", 291, "the Sixth or Seventh Schedule", {"const/schedule6", "const/schedule7"}),
    ("const/schedule8/partiii/item22", 385, "subsections (2) and (6) of section 19",
     {"const/schedule8/parti/item19/2", "const/schedule8/parti/item19/6"}),
    ("act388/s3/def-keeper-of-the-rulers-seal", 16, "sections 3 and 4 of the Fifth Schedule to the Federal Constitution",
     {"const/schedule5/item3", "const/schedule5/item4"}),
    ("act265/s37/1/aa", 42, "subparagraph (a)(i)", {"act265/s37/1/a/i"}),
    ("act265/s60c/1", 56, "paragraph (1)(a) thereof", {"act265/s60a/1/a"}),
    ("act574/s86/1", 51, "paragraph (a) thereof", {"act574/s85/2/a"}),
    ("act574/s4/1", 32, "Chapters VI, VIa and VIb", {"act574/chaptervi", "act574/chaptervia", "act574/chaptervib"}),
    ("act709/s146/2", 99, "Division 2 of Part II", {"act709/partii/division2"}),
    ("act574/s402a", 207, "this Chapter", None),
]
for location, page, quote, targets in cases:
    rows = [r for r in refs if r["location_id"] == location and r["page"] == page and
            (r["quote"] == quote or targets is None and quote in r["quote"])]
    assert rows and all(r["resolution"] == "resolved" for r in rows), (location, page, quote, rows)
    if targets:
        assert {r["target"] for r in rows} == targets, (quote, targets, rows)

titles = ["Courts of Judicature Act 1964", "Revision of Laws Act 1968",
          "Commissions of Enquiry Act 1950", "Mutual Assistance in Criminal Matters Act 2002",
          "Anti-Money Laundering, Anti-Terrorism Financing and Proceeds of Unlawful Activities Act 2001"]
for title in titles:
    assert any(title in r["quote"] and r["resolution"] == "out_of_corpus" for r in refs), title
for ref in refs:
    assert not (ref["kind"] == "schedule" and ref["target"] == ref["location_id"]), ref
    assert not (ref["location_id"] == "act574/s415/illustration1" and ref["quote"] == "this article"), ref
    assert not (ref["target"] == "const" and re.search(
        r"Constitution of (?:the|a|any|that|each|every) States?\b", ref["quote"], re.I)), ref
for ref in refs:
    if ref["resolution"] == "out_of_corpus" and ref["kind"] == "act":
        assert ref["reason"] == "instrument outside the pilot: " + ref["quote"], ref
notes = [r for r in refs if r["editorial_repeal"]]
assert len(notes) == 1 and notes[0]["page"] == 12 and notes[0]["historical"], notes
with (Path(__file__).parent / "instrument_titles.csv").open() as file:
    instrument_cases = Counter(tuple(row) for row in list(csv.reader(file))[1:])
out_of_corpus = Counter(
    (r["document"], str(r["page"]), r["location_id"], r["quote"], r["kind"], r["reason"])
    for r in refs if r["resolution"] == "out_of_corpus"
)
assert not instrument_cases - out_of_corpus, instrument_cases - out_of_corpus
print(f"{instrument_cases.total()} reviewed title rows match")
for filename in ("reference-context", "parse-overrides"):
    rules = json.loads((ROOT / f"data/{filename}.json").read_text())
    for doc, entries in rules.items():
        pages = json.loads((ROOT / "data/parsed/text" / f"{doc}.json").read_text())
        for rule in entries.values():
            page = pages[rule["page"] - 1]
            quote = "".join(rule["quote"].split()).casefold()
            assert any(quote in "".join(page[key].split()).casefold() for key in ("layout", "pymupdf")), rule

site = {"id": "sample/s5", "kind": "s", "parent": None, "status": "in_force", "page": 1}
sample = {"id": "sample", "title": "Test Code", "notes": [], "units": [site]}
for title in ("Companies Code", "Foo Agreement", "Companies Act", "Tax Order", "Shipping Ordinance", sample["title"]):
    sentence = f"section 5 of the {title}"
    site["lines"] = [{"text": sentence, "page": 1}]
    row, = extract(Catalog([sample]), sample)
    assert row["quote"] == sentence, row
    outcome = ("resolved", "sample/s5") if title == sample["title"] else ("out_of_corpus", None)
    assert (row["resolution"], row["target"]) == outcome, row
print("Five unseen instruments are out of corpus; one local title resolves.")

for location, page, quote in (
    ("const/art180/1", 325, "The Tenth Schedule to the Federation of Malaya Agreement"),
    ("act388/s66/def-federal-ordinance/a", 49, "Part V of the Federation of Malaya Agreement"),
):
    row, = [r for r in refs if (r["location_id"], r["page"], r["quote"]) == (location, page, quote)]
    assert (row["resolution"], row["target"]) == ("out_of_corpus", None), row

print(f"{len(cases)} exact scope cases and {len(titles)} external titles checked")

"""Page-side regression checks for marker continuations and sibling placement."""
import json
import re
import subprocess
import sys
from collections import Counter
from pathlib import Path

from audit_inputs import require_parsed

ROOT = Path(__file__).resolve().parent.parent
PHANTOMS = [
    ("const/art110/2", 189, "(2) or (4) shall not be paid"),
    ("const/art139/1/f", 243, "(f) of Clause (1) of Article 132"),
    ("const/art169/c/a", 321, "(a) and (b) shall apply"),
    ("act388/s97/4", 71, "(4) and Clause (5) of Article 144"),
    ("act709/s40/2/viii", 44, "(viii) or (ix) is not to be regarded"),
    ("act265/s25/4/b", 35, "(b) to be a recognized approved issuer"),
    ("act265/s60d/1/b/a", 57, "(a) and (b),"),
    ("act265/s67/c/a", 73, "(a) shall first inform"),
]
SIBLINGS = {
    "act136/s33": (30, ["b"]),
    "act136/s184": (84, ["b"]),
    "act265/s60/3": (51, ["b", "b/i", "b/ii", "c", "d"]),
    "act574/s130a": (None, ["e", "f", "g", "h", "h/a", "h/a/i", "h/a/ii", "h/a/iii",
                           "h/b", "i", "i/a", "i/b"]),
}


def run(root, summary=False):
    require_parsed(root)
    docs = {p.stem: json.loads(p.read_text()) for p in (root / "data/parsed/structure").glob("*.json")}
    units = [u for d in docs.values() for u in d["units"]]
    duplicates = len(units) - len({u["id"] for u in units})
    phantom_count = 0
    for identifier, page, quote in PHANTOMS:
        pdf = root / f"data/raw/{identifier.split('/')[0]}.pdf"
        raw = subprocess.check_output(["pdftotext", "-layout", "-f", str(page), "-l", str(page), str(pdf), "-"], text=True)
        assert quote in " ".join(raw.split()), (pdf, page, quote)
        markerless = quote[quote.index(")") + 1:].lstrip()
        phantom_count += any(u["id"] == identifier and u["page"] == page and u["lines"]
                             and u["lines"][0]["text"].startswith(markerless) for u in units)
    misnested = 0
    for parent, (page, paths) in SIBLINGS.items():
        for path in paths:
            peers = [u for u in units if u["id"] == f"{parent}/{path}" and (page is None or u["page"] == page)]
            misnested += len(peers) != 1
    # These are the node changes attributable to the leaked savings note, independent of the marker test.
    leaked = sum(u["id"].startswith("act709/s146/") and u["page"] == 100 for u in units)
    print(f"duplicate rows: {duplicates}; PDF continuation cases parsed as units: {phantom_count}/8; "
          f"incorrect expected placements: {misnested}/19; footnote units: {leaked}")
    if not summary:
        assert duplicates == phantom_count == misnested == leaked == 0
        by_id = {u["id"]: u for u in units}
        for label, page, quote in (
            ("a/proviso1", 54, "Provided that any work carried out on a rest day"),
            ("aa", 55, "Any person who is dissatisfied with any decision"),
            ("ab", 55, "In deciding any appeal made to him under paragraph (aa)"),
        ):
            pdf = root / "data/raw/act265.pdf"
            text = subprocess.check_output(
                ["pdftotext", "-layout", "-f", str(page), "-l", str(page), str(pdf), "-"], text=True
            )
            unit = by_id["act265/s60a/4/" + label]
            assert quote in " ".join(text.split()) and unit["page"] == page, unit
            assert unit["lines"][0]["text"].startswith(quote), unit
        labels = set(by_id)
        assert {"const/schedule9/list" + r for r in ("i", "ii", "iia", "iii", "iiia")} <= labels
        assert {"act265/s31/1/proviso2/a", "act574/s375/exception1/expl1/a",
                "act265/s37/1/a/i", "act265/s37/1/a/ii"} <= labels


if __name__ == "__main__":
    run(Path(sys.argv[1]) if len(sys.argv) > 1 else ROOT, "--summary" in sys.argv)

"""Compare enacted headings and scan all Illustration lines in Poppler layout."""

import argparse
import json
import re
import subprocess
from collections import Counter, defaultdict
from pathlib import Path

from audit_inputs import require_parsed

WINDOWS = {"const": (19, 333), "act388": (11, 84), "act136": (13, 87),
           "act709": (11, 101), "act265": (11, 107), "act56": (13, 104), "act574": (31, 250)}
HEADING = re.compile(r"^[*†‡]?\s*(?:(?:First|Second|Third|Fourth|Fifth|Sixth|Seventh|Eighth|Ninth|Tenth)\s+)?"
                     r"(Explanation|Exception)(?:\s+\d+)?\s*-?[—–:]")
NUMBERED = re.compile(r"^(?:\d+[a-z]*\.|\((?:\d+[a-z]*|[a-z]{1,5})\))\s+", re.I)
ILLUSTRATION = re.compile(r"^\*?\s*ILLUSTRATIONS?$", re.I)
MOVED = {
    (40, "this section", "act574/s29", "act574/s29/expl1"),
    *((55, "sections 88, 89 and 92", f"act574/s{n}", "act574/s92/expl1") for n in (88, 89, 92)),
    (119, "section 176", "act574/s176", "act574/s177/expl1"),
    (119, "this section", "act574/s177", "act574/s177/expl1"),
    (208, "this section", "act574/s403", "act574/s403/expl1"),
    (211, "this section", "act574/s405", "act574/s405/expl1"),
}


def normalized(text):
    return " ".join(text.split())


def scan(root, doc, start, end):
    units = json.loads((root / f"data/parsed/structure/{doc}.json").read_text())["units"]
    layout = subprocess.check_output(["pdftotext", "-layout", "-f", str(start), "-l", str(end - 1),
                                      root / f"data/raw/{doc}.pdf", "-"], text=True)
    printed, parsed, inside, signals = Counter(), Counter(), Counter(), Counter()
    lines = defaultdict(list)
    for page, content in enumerate(layout.split("\f"), start):
        raw = content.splitlines()
        # Measure the section margin from printed Arabic designations when present.
        margin = min((len(line) - len(line.lstrip()) for line in raw
                      if re.match(r"\s*\d+[a-z]*\.\s+", line, re.I)), default=0)
        for index, line in enumerate(raw):
            text = normalized(line)
            if match := HEADING.match(text):
                printed[match[1].lower()] += 1
            if ILLUSTRATION.fullmatch(text):
                printed["illustration"] += 1
            if text:
                indent = len(line) - len(line.lstrip())
                after_blank = index == 0 or not raw[index - 1].strip()
                lines[page, text].append((indent <= margin, after_blank))
    candidates = []
    for unit in units:
        kind = unit["kind"]
        if kind in {"explanation", "exception", "illustration"}:
            parsed[kind] += 1
        if kind != "illustration":
            continue
        for line in unit["lines"]:
            text, page = line["text"], line["page"]
            if match := HEADING.match(text):
                inside[match[1].lower()] += 1
            if ILLUSTRATION.fullmatch(text):
                continue
            numbered = bool(NUMBERED.match(text))
            matches = lines[page, normalized(text)]
            at_margin = any(margin for margin, _ in matches)
            new_margin = any(margin and blank for margin, blank in matches)
            signals.update({"numbered": numbered, "margin": at_margin, "new_margin": new_margin,
                            "unmatched": not matches})
            if numbered or new_margin:
                candidates.append((page, unit["id"], "marker" if numbered else "margin", text))
    return printed, parsed, inside, signals, candidates, units


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("root", type=Path, nargs="?", default=Path("."))
    parser.add_argument("--summary", action="store_true")
    parser.add_argument("--show", action="store_true")
    args = parser.parse_args()
    require_parsed(args.root)
    for doc, (start, end) in WINDOWS.items():
        printed, parsed, swallowed, signals, candidates, units = scan(args.root, doc, start, end)
        print(f"{doc}: printed/parsed Explanation {printed['explanation']}/{parsed['explanation']}, "
              f"Exception {printed['exception']}/{parsed['exception']}, "
              f"Illustration {printed['illustration']}/{parsed['illustration']}; swallowed {sum(swallowed.values())}; "
              f"numbered {signals['numbered']}, section margin {signals['margin']} "
              f"({signals['new_margin']} after a blank), unmatched layout lines {signals['unmatched']}")
        if args.show:
            for candidate in candidates:
                print(*candidate, sep=" | ")
        if not args.summary:
            assert printed == parsed and not swallowed, doc
        if doc == "act574":
            penal_units = {unit["id"]: unit for unit in units}

    references = json.loads((args.root / "data/parsed/references.json").read_text())
    actual = {(row["page"], row["quote"], row["target"], row["location_id"]) for row in references}
    print(f"Penal Code reference ownership: {len(MOVED & actual)}/{len(MOVED)}")
    if not args.summary:
        assert MOVED <= actual, MOVED - actual
        starred = "act574/s158/illustration1"
        assert penal_units[starred]["heading"] == "*ILLUSTRATION"
        assert (110, "section 144", "act574/s144", starred) in actual
        provision = "act574/s300/exception1/proviso1"
        assert penal_units[provision]["parent"] == "act574/s300/exception1"
        assert [unit["label"] for unit in penal_units.values() if unit["parent"] == provision] == ["a", "b", "c"]
        for section, kind, count in ((299, "expl", 3), (300, "exception", 5), (499, "exception", 10)):
            for number in range(1, count + 1):
                parent = f"act574/s{section}"
                assert penal_units[f"{parent}/{kind}{number}"]["parent"] == parent


if __name__ == "__main__":
    main()

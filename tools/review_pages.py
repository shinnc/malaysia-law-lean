"""Print source and target excerpts directly from cached PDFs for manual review."""

import argparse
import re
import subprocess
from functools import cache

from common import PARSED, RAW, RESULTS, load


@cache
def page_text(document, page):
    return subprocess.check_output(
        ["pdftotext", "-f", str(page), "-l", str(page), "-layout", str(RAW / (document + ".pdf")), "-"],
        text=True,
    )


def excerpt(text, quote, width=175):
    text = " ".join(text.split())
    at = text.casefold().find(" ".join(quote.casefold().split()))
    if at < 0:
        return "QUOTE DOES NOT MATCH POPPLER VERBATIM | " + text[:width * 2]
    return text[max(0, at - width):at + len(quote) + width]


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("ids", nargs="*", help="Fault IDs to review. With no IDs, review the 50 references.")
    args = parser.parse_args()
    if args.ids:
        candidates = {row["id"]: row for row in load(RESULTS / "faults.json")}
        for identifier in args.ids:
            row = candidates[identifier]
            print(f"\n{identifier} | {row['document']} PDF {row['page']} | {row['location_id']}"
                  f" | {row['kind']} | {row['quote']!r}\n{row['note']}")
            for page in range(row["page"], row["end_page"] + 1):
                print(page_text(row["document"], page).removesuffix("\f"))
        return
    units = {}
    for doc in load(PARSED / "extraction.json"):
        for row in load(PARSED / "structure" / (doc["id"] + ".json"))["units"]:
            units[row["id"]] = row
    for index, row in enumerate(load(RESULTS / "reference-sample.json"), 1):
        print(f"\n{index:02d} {row['id']} | {row['document']} PDF {row['page']}–{row['end_page']}"
              f" | {row['location_id']} | {row['quote']!r}")
        pages = " ".join(page_text(row["document"], p) for p in sorted({row["page"], row["end_page"]}))
        print(excerpt(pages, row["quote"]))
        targets = list({(ref["target"], ref["resolution"]) for ref in row["mention_targets"]})
        for target, resolution in sorted(targets, key=lambda pair: pair[0] or ""):
            unit = units.get(target)
            if unit:
                source_doc = target.split("/")[0]
                printed = unit["lines"][0]["text"] if unit["lines"] else unit["heading"]
                text = page_text(source_doc, unit["page"])
                print(f"  ⇒ {target} | {resolution} | PDF {unit['page']} | {excerpt(text, printed, 55)}")
            else:
                print(f"  ⇒ {target} | {resolution} | {row['reason']}")


if __name__ == "__main__":
    main()

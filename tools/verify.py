"""Verify finding quotes independently against the cached PDF text."""
import re
import subprocess
from collections import Counter

from common import PARSED, RAW, RESULTS, dump, load


def pdf_span(doc, start, end, layout):
    return subprocess.check_output(
        ["pdftotext", "-f", str(start), "-l", str(end), *layout, str(RAW / (doc + ".pdf")), "-"],
        text=True,
    )


def check_quote(doc, start, end, quote):
    normalized = " ".join(quote.split())
    for layout in ([], ["-layout"]):
        text = pdf_span(doc, start, end, layout)
        if normalized in " ".join(text.split()):
            return "layout" if layout else "reading order"
    # A running title can interrupt a citation on a page boundary.
    if end > start:
        for layout in ([], ["-layout"]):
            pages = [" ".join(pdf_span(doc, page, page, layout).split()) for page in range(start, end + 1)]
            for match in re.finditer(" ", normalized):
                if normalized[:match.start()] in pages[0] and normalized[match.end():] in pages[-1]:
                    return "page-spanning"
    raise ValueError(f"{doc} PDF {start}–{end}: quote mismatch: {quote!r}")


def main():
    findings = load(RESULTS / "faults.json")
    certificates = set(load(PARSED / "certificates.json").values())
    matched = Counter()
    for row in findings:
        matched[check_quote(row["document"], row["page"], row["end_page"], row["quote"])] += 1
        if row["basis"] == "table-checked":
            theorem = re.search(r"Lean: (MyLaw\.[a-zA-Z0-9_.]+)\.$", row["note"])
            assert theorem and theorem[1] in certificates, row["id"]
    verification = dict(findings=len(findings), matching_quotes=dict(sorted(matched.items())),
                        table_checked=sum(row["basis"] == "table-checked" for row in findings))
    dump(RESULTS / "verification.json", verification)
    print(f"Stage 9: {verification}")


if __name__ == "__main__":
    main()

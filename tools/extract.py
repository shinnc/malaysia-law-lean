"""Compare independent PDF text layers and retain both with physical page numbers."""

import re
import subprocess
import unicodedata
from collections import Counter
from datetime import datetime

import pymupdf

from common import PARSED, RAW, dump, load

WORD = re.compile(r"[^\W_]+")
DATE = r"\d{1,2}\s+[A-Za-z]+\s+\d{4}"
TITLES = {
    "const": "Federal Constitution",
    "act388": "Interpretation Acts 1948 and 1967",
    "act136": "Contracts Act 1950",
    "act709": "Personal Data Protection Act 2010",
    "act265": "Employment Act 1955",
    "act56": "Evidence Act 1950",
    "act574": "Penal Code",
}


def words(text):
    text = unicodedata.normalize("NFKC", text).casefold().replace("\N{SOFT HYPHEN}", "")
    return Counter(WORD.findall(text))


def disagreement(left, right):
    one, two = words(left), words(right)
    return (one - two).total() + (two - one).total(), one.total(), two.total()


def cover_info(doc, pages):
    front = " ".join(" ".join(pages[:2]).split())
    pattern = re.escape(TITLES[doc])
    if not re.search(pattern, front, re.I):
        raise ValueError(f"{doc}: expected cover title {TITLES[doc]!r}")
    if doc != "const" and not re.search(rf"\bAct\s+{doc[3:]}\b", front, re.I):
        raise ValueError(f"{doc}: expected AGC Act number on cover")
    for basis, prefix in (
        ("printed as at", r"\bas\s+(?:at|on)\s+"),
        ("cover amendments through", r"\bamendments\s+up\s+to\s+"),
    ):
        match = re.search(prefix + rf"({DATE})", front, re.I)
        if match:
            day = datetime.strptime(match[1], "%d %B %Y").date().isoformat()
            return dict(title=TITLES[doc], reprint_as_at=day, date_basis=basis, date_quote=match[0])
    return dict(title=TITLES[doc], reprint_as_at=None, date_basis="no as-at date on cover", date_quote=None)


def main():
    metrics = []
    failed = []
    for entry in load(RAW / "MANIFEST.json"):
        doc = entry["id"]
        file = RAW / entry["file"]
        separate = subprocess.check_output(["pdftotext", "-layout", str(file), "-"], text=True)
        layout = separate.removesuffix("\f").split("\f")
        with pymupdf.open(file) as pdf:
            fitz = [page.get_text(sort=True) for page in pdf]
        if len(layout) != len(fitz):
            raise ValueError(f"{doc}: page counts differ ({len(layout)} vs {len(fitz)})")
        counts = [disagreement(left, right) for left, right in zip(layout, fitz, strict=True)]
        mismatched, poppler, mupdf = map(sum, zip(*counts))
        rate = mismatched / (poppler + mupdf)
        metrics.append(dict(id=doc, pages=len(layout), mismatched_words=mismatched,
                            poppler_words=poppler, pymupdf_words=mupdf, disagreement=rate,
                            **cover_info(doc, layout)))
        print(f"{doc}: {len(layout)} pages, {poppler:,}/{mupdf:,} words,"
              f" {mismatched:,} unmatched ({rate:.3%}), date {metrics[-1]['reprint_as_at']}", flush=True)
        dump(PARSED / "text" / (doc + ".json"),
             [dict(page=index, layout=left, pymupdf=right) for index, (left, right)
              in enumerate(zip(layout, fitz, strict=True), 1)])
        if rate > 0.02:
            failed.append(doc)
    dump(PARSED / "extraction.json", metrics)
    if failed:
        raise SystemExit(f"Stage 2 failed: extractor disagreement exceeded 2% for {', '.join(failed)}")
    print(f"Stage 2: {len(metrics)} documents, all within 2%")


if __name__ == "__main__":
    main()

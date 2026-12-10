"""Join regenerated candidates to the reviewed publication verdicts."""

import argparse
import csv
from collections import Counter

from acquire import PORTAL
from common import RAW, RESULTS, ROOT, dump, load

PUBLIC = ROOT / "results"
VERDICTS = ROOT / "data/verdicts.csv"


def reviewed_verdicts():
    with VERDICTS.open(encoding="utf-8", newline="") as stream:
        reviews = list(csv.DictReader(stream))
    by_id = {row.pop("id"): row for row in reviews}
    if not by_id or len(by_id) != len(reviews):
        raise ValueError("Review table is empty or has duplicate finding IDs")
    return by_id


def join(candidates, reviews, sources):
    ids = {row["id"] for row in candidates}
    if ids != reviews.keys() or len(candidates) != len(ids):
        raise ValueError("Candidate and reviewed finding IDs must match exactly")
    rows = []
    for row in candidates:
        doc = sources[row["document"]]
        if row["reprint_as_at"] != doc["reprint_as_at"]:
            raise ValueError(f"Reprint date changed for {row['id']}")
        if row["kind"] == "editorial_repeal_note":
            row = row | {"note": f"The reprint footnote on PDF page {row['page']} records the repeal of the cited Act."}
        url = f"{doc['pdf_url']}#page={row['page']}" if doc["http_status"] == 200 else PORTAL + "/"
        rows.append(row | reviews[row["id"]] | {
            "document_title": doc["title"], "source": doc["source"], "source_url": url,
        })
    return rows


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--check", action="store_true", help="Compare with the tracked exports")
    args = parser.parse_args()
    sources = load(PUBLIC / "sources.json")
    if {r["id"]: r["sha256"] for r in load(RAW / "MANIFEST.json")} != {
        key: doc["sha256"] for key, doc in sources.items()
    }:
        raise ValueError("Cached PDF digests differ from the reviewed sources")
    rows = join(load(RESULTS / "faults.json"), reviewed_verdicts(), sources)
    summary = load(RESULTS / "summary.json")
    summary["by_verdict"] = dict(sorted(Counter(row["verdict"] for row in rows).items()))
    if args.check:
        if rows != load(PUBLIC / "faults.json") or summary != load(PUBLIC / "summary.json"):
            raise ValueError("Regenerated findings differ from the publication exports")
        print(f"{len(rows)} regenerated candidates match the reviewed publication and summary.")
        return
    dump(PUBLIC / "faults.json", rows)
    dump(PUBLIC / "summary.json", summary)
    with (PUBLIC / "faults.csv").open("w", encoding="utf-8", newline="") as stream:
        writer = csv.DictWriter(stream, fieldnames=list(rows[0]), lineterminator="\n")
        writer.writeheader()
        writer.writerows(rows)


if __name__ == "__main__":
    main()

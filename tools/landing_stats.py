"""Derive the landing page counts from the public audit evidence."""

import argparse
import csv
import re
from collections import Counter

from common import PARSED, ROOT, dump, load

STATS = ROOT / "results/landing-stats.json"
METRICS = ROOT / "results/audit-metrics.json"


def record_metrics():
    """Record fresh stage results after tools/run_all.sh and a clean Lake build."""
    stages = ROOT / ".local/run"
    audit = (stages / "audit_all.log").read_text(encoding="utf-8")
    build = (stages / "build.log").read_text(encoding="utf-8")
    theorem_counts = re.search(r"Theorems: (\d+) public and (\d+) private", audit)
    job_count = re.search(r"Build completed successfully \((\d+) jobs\)", build)
    if not theorem_counts or not job_count:
        raise ValueError("Run the full pipeline from a clean Lean build to record counts")
    outcomes = Counter()
    for doc in load(PARSED / "reference-counts.json").values():
        outcomes.update(doc["by_resolution"])
    dump(METRICS, {
        "reference_outcomes": dict(sorted(outcomes.items())),
        "public_theorems": int(theorem_counts[1]),
        "private_theorems": int(theorem_counts[2]),
        "build_jobs": int(job_count[1]),
    })


def derive():
    with (ROOT / "results/faults.csv").open(encoding="utf-8", newline="") as stream:
        findings = list(csv.DictReader(stream))
    verdicts = Counter(row["verdict"] for row in findings)
    citations = {(row["location_id"], row["page"], row["quote"]) for row in findings
                 if row["verdict"] == "genuine"}
    refs = "\n".join(path.read_text(encoding="utf-8") for path in (ROOT / "MyLaw/Refs").glob("*.lean"))
    data = "\n".join(path.read_text(encoding="utf-8") for path in (ROOT / "MyLaw/Data").glob("*.lean"))
    source = "\n".join(path.read_text(encoding="utf-8") for path in (ROOT / "MyLaw").rglob("*.lean"))
    metrics = load(METRICS)
    outcomes = metrics["reference_outcomes"]

    def count(pattern, contents):
        return len(re.findall(pattern, contents, re.MULTILINE))

    rows = sum(map(int, re.findall(r"_referenceCount : \w+_allRefs\.length = (\d+)", refs)))
    unchecked = sum(map(int, re.findall(r"_uncheckedCount : \w+_unchecked\.length = (\d+)", refs)))
    inactive = count(r"^theorem \w+_inactive :", refs)
    absent = count(r"^theorem \w+_absent :", refs)
    unresolved = unchecked + inactive + absent
    provisions = count(r'^\s+⟨"[^"]+", \d+, \.\w+, \.\w+, "[a-f0-9]{64}"⟩', data)
    live_theorems = count(r"^theorem refs_\w+_checked : allLive ", refs)
    public, private = metrics["public_theorems"], metrics["private_theorems"]
    if (rows, rows - unresolved, inactive, absent) != (
        sum(outcomes.values()), outcomes["resolved"], outcomes["inactive"], outcomes["absent"]
    ):
        raise ValueError("Stage 4 counts differ from the Lean reference partition")

    ref_counts = "MyLaw/Refs/*_referenceCount and *_uncheckedCount theorems"
    measured = METRICS.relative_to(ROOT).as_posix()
    faults = "results/faults.csv"
    return {
        key: {"value": value, "source": evidence}
        for key, value, evidence in (
            ("documents", len(load(ROOT / "results/sources.json")), "results/sources.json"),
            ("reference_rows", rows, ref_counts),
            ("resolved", rows - unresolved, "MyLaw/Refs (partition less unresolved rows)"),
            ("unresolved", unresolved, "MyLaw/Refs (unchecked counts plus inactive and absent proofs)"),
            ("lean_checked", rows - unchecked, ref_counts),
            ("unchecked", unchecked, ref_counts),
            ("out_of_corpus", outcomes["out_of_corpus"], measured),
            ("inactive", inactive, "MyLaw/Refs/*Faults_*.lean (inactive target proofs)"),
            ("context_not_supported", outcomes["context_not_supported"], measured),
            ("absent", absent, "MyLaw/Refs/*Faults_*.lean (absent target proofs)"),
            ("ambiguous", outcomes["ambiguous_target"], measured),
            ("provisions", provisions, "MyLaw/Data/*.lean (provision records)"),
            ("findings", len(findings), faults),
            ("genuine", verdicts["genuine"], faults),
            ("historical", verdicts["historical"], faults),
            ("editorial", verdicts["editorial"], faults),
            ("textual_faults", len(citations), faults + " (distinct genuine citations)"),
            ("certified_findings", sum(row["basis"] == "table-checked" for row in findings), faults),
            ("theorems", public + private, measured),
            ("public_theorems", public, measured),
            ("private_theorems", private, measured),
            ("source_theorems", count(r"^\s*(?:private )?theorem ", source), "MyLaw/**/*.lean (theorem declarations)"),
            ("live_theorems", live_theorems, "MyLaw/Refs/*.lean (allLive proofs)"),
            ("failure_theorems", inactive + absent, "MyLaw/Refs/*Faults_*.lean (inactive and absent target proofs)"),
            ("build_jobs", metrics["build_jobs"], measured),
        )
    }


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--record-audit", action="store_true", help="Refresh measured metrics from the pipeline")
    if parser.parse_args().record_audit:
        record_metrics()
    counts = derive()
    dump(STATS, counts)
    for name, item in counts.items():
        print(f"{name:24} {item['value']:>5,}  {item['source']}")

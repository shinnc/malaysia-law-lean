# Release verification

Ran on 2026-12-09 from the public worktree and scratch copies of the archived
source commit `59003b9`. The source project was used as a read-only input.

## Lean and local pipeline

`lake build` in the new publication folder used the already installed
Lean 4.31.0 compiler and standard library. No project build artifacts were
present at the start. The wrapper recorded this result.

```text
Build completed successfully (85 jobs).
Lake exit 0, 137.35 s wall, 5429.5 MiB maximum child RSS
```

A second build used an elan cache copied into scratch. It completed 85 jobs,
exit 0, in 0.17 seconds with the existing public build artifacts.

`tools/audit.sh`, `lake env lean tests/ReferenceCounts.lean`, and
`lake env lean tests/AuditAll.lean` passed. The source audit scanned 84 Lean
files. The all-theorem audit found 844 public and 166 private theorems.
Of these, 966 used no axioms, 17 used only `propext`, and 27 used
`propext` and `Quot.sound`.

The data-independent `tests/audit_source.py` passed in the public directory.
The six `tests/lean_mutations.py` cases rejected their changes and the build
after the mutations passed.

The public checkout has no raw or parsed inputs. The tests for placeholders,
placeholder boundaries, subsection margins, illustration boundaries,
provision structure, reference verdicts, round-three reference verdicts,
reference scopes, stable fault IDs, numbering evidence, and the local viewer
require those inputs, so they were skipped there. All ran with the archived
PDFs in scratch. `scripts/regenerate.sh --cached --port 8792` used those seven
PDFs and the public build cache. The two local viewer tests passed, including
HTTP responses from all nine viewer pages. The regeneration script passed
`bash -n`.

```text
Stage 1: 7 PDFs, 8,540,213 bytes
Stage 4: 3156 target rows, 2990 resolved, 166 unresolved
Stage 5: 6902 provisions, 1778 root groups, 3156 reference rows, 751 live-reference theorems, 26 failure theorems
Stage 9: {'findings': 26, 'matching_quotes': {'reading order': 26}, 'table_checked': 25}
Generated 9 pages in 0.113 s.
Local viewer HTTP 200
Ran 2 tests in 1.325s
OK
```

A count of the archived regeneration's Stage 4 reference export confirmed
121 out-of-corpus, 17 context-not-supported, and 2 ambiguous target rows.
The remaining unresolved rows comprise 21 inactive and 5 absent targets.
The public Lean tables retain the first three outcomes as one unchecked group.

The regenerated Lean files matched the public files byte for byte. An
independent comparison recomputed 6,902 provision digests and checked all
6,311 generated reference rows covering 3,156 distinct references. All 118
entries in the local reproducibility manifest passed the checksum check.
The cached run covers extraction through viewer startup. The fresh AGC
download was intentionally skipped.

## Static site and source links

`uv run --frozen python tools/build_site.py` reported
`Built 30 pages for 26 findings from 7 reprints.`

A scratch `git clone` contained no raw or parsed data, local results, Lean
cache, or Python environment. There, `uv run --offline --frozen --python 3.11.14
python tools/build_site.py` produced the same 30 pages. The link checker
passed and `git diff --exit-code` exited 0.

On port 8790 at the root and port 8791 under `/malaysia-law-lean-public/`,
curl returned HTTP 200 for `index.html`, `findings.html`,
`finding/9639295c2591106e.html`, and `about.html`, which lists every PDF.
The link checker reported 30 exact footers, 26 findings, and 278 valid
relative links and anchors. At both mount points, all 32 files and the
directory index returned HTTP 200 with matching bytes. The findings page
also loaded through a local file URL. After shutdown, ports 8790, 8791 and
8792 had no listeners.

The served filter script ran in jsdom. All 26 entries appeared before
filtering and after reset. It showed 10 genuine entries, 5 genuine Employment
Act entries, 0 historical Employment Act entries, and 12 historical
Constitution entries. The list retained all 26 entries without JavaScript.
Chrome launch was blocked in this environment, so these checks cover DOM
behavior and HTTP responses. Visual browser layout remains unverified.

Each exact acquisition URL was tested with `curl -sI` and a browser
User-Agent. The source link from the first Constitution finding also
returned HTTP 200 to a HEAD request. A HEAD response measures reachability.
The fragment asks the reader's PDF viewer to open physical page 50.

| Acquisition ID | HTTP status |
| --- | ---: |
| const | 200 |
| act388 | 200 |
| act136 | 200 |
| act709 | 200 |
| act265 | 200 |
| act56 | 200 |
| act574 | 200 |

## Text and history scan

`git log --all --stat` and `git ls-tree -r --name-only` for each commit
showed zero PDFs and zero prohibited raw, parsed, brief, review, and cache
paths. The same scan covered the public working tree. The repository has
no configured remote. The workspace policy denied direct creation of
the publication folder's Git metadata, so the fresh `main` history uses
external metadata in the private scratch folder.

The fixed-seed scan chose 50 of 3,839 candidate sentences longer than 80
characters from the seven archived parsed structure files. Fixed-string
`git grep` found zero sampled sentences in the public files. A broader
scan compared normalized 81-character windows from provision text and
notes. The 11 matching lines contain only short printed references and
instrument titles. The 83-character Schedule 9 citation matches in
`results/faults.csv` line 16, `results/faults.json` line 303,
`site/findings.html` line 133 and its corresponding detail page line 32.
Seven more lines contain citation-only test fixtures in
`tests/instrument_titles.csv` lines 11, 17 and 18,
`tests/reference_scopes.py` line 39 and
`tests/round3_reference_verdicts.csv` lines 19–21.
The CSV and JSON exports matched on all 26 records. The longest quote is
83 characters.

All 63 lines longer than 400 characters are accounted for below.
Lengths are measured in characters.

| File and line | Length | Content |
| --- | ---: | --- |
| `MyLaw/Data/Act136.lean` 257 | 1,030 | Generated proof expression |
| `MyLaw/Data/Act265.lean` 236 | 967 | Generated proof expression |
| `MyLaw/Data/Act388.lean` 183 | 715 | Generated proof expression |
| `MyLaw/Data/Act56.lean` 237 | 967 | Generated proof expression |
| `MyLaw/Data/Act574.lean` 781 | 3,361 | Generated proof expression |
| `MyLaw/Data/Act709.lean` 209 | 841 | Generated proof expression |
| `MyLaw/Data/Const.lean` 328 | 1,345 | Generated proof expression |
| `results/faults.csv` 2–27 | 495–693 | One finding per line, with IDs, metadata, verdict, reason, short citation and PDF URL |
| `site/about.html` 70, `site/findings.html` 206, `site/index.html` 45, `site/stats.html` 68 | 476 each | Disclaimer footer |
| Every `site/finding/*.html`, line 40 | 476 each | Disclaimer footer on all 26 detail pages |

The credential and absolute-home-path scan found zero matches for the five
requested patterns and checked common private-key and access-key markers.
The ignore check covered the PDFs, parsed output, local reports, and caches.

The source status command returned the same 18 lines before and after.
`cmp` exited 0 and both snapshots had SHA-256
`d66680b011bf95d783c4b327c1cb38fe9943f8e11085f9b17cfa2f3f940ee9b4`.
The exact outputs are in the private scratch folder as
`source-status-before.txt` and `source-status-after.txt`.

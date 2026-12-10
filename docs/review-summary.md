# Round-four review summary

The AI-assisted review replayed the pipeline from a clean copy and checked the
PDF context for all 26 records. This publication classifies nine as apparent
drafting faults, 16 as historical references and one as an editorial repeal
note. The Employment Act citation in section 25(4) generates two rows, leaving
eight distinct apparent textual faults. The verdicts apply to the stated
reprint dates and are recorded in [data/verdicts.csv](../data/verdicts.csv).

The review reproduced the repaired Penal Code illustration boundaries for
the 35 cases previously reported. It also confirmed the new theorem for
reference IDs. The public copy addresses the release hygiene issue through a
fresh history with structural Lean data and short citation excerpts.

Open issues from the review include the following.

- The reference partition compares IDs. Two review mutations that changed
  target fields without changing the IDs still built.
- Several unfamiliar instrument title patterns can be mistaken for internal
  citations. A known Constitution Schedule 9 paragraph reference resolves
  to the wrong level in the provision tree.
- Some layout cases remain difficult to parse, including a plural
  Explanations block in Penal Code section 161 and a column merge in the
  Employment Act's First Schedule.
- The added reference partition proof raised clean-build time and memory use.
- The review left authoritative language, later amendments, and complete
  extraction accuracy unverified. Its comparison of the source files was a
  snapshot. The public link checks measure current URL reachability.

Review results are separate from the build and release checks recorded in
[VERIFICATION.md](VERIFICATION.md).

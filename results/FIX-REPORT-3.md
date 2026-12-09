# Round-three fix report

This is a summary of the local pilot's round-three changes and checks.

- The team removed the vacuous coverage claim, retaining reference counts
  for the generated lists and proofs of specific lookup results.
- Scope regression checks found zero remaining cases among 26 reviewed wrong
  targets. The resolver stopped treating several provisions in Schedules as
  Constitution Articles.
- Historical citizenship references now require printed contextual evidence.
  The run retained all 16 previously reviewed historical cases.
- The replay checked 801 Lean theorems. Of those, 790 used no axioms.
- An independent check had flagged misplaced material inside Penal Code
  illustrations. The structural work carried over to round four.

The local build and review used the cached English reprints. See
[round four](FIX-REPORT-4.md) for the later verification and open issues.

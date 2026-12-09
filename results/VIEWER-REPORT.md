# Full-text local viewer

Run `scripts/regenerate.sh` to prepare the data and start the viewer. The
loopback-only viewer reads the regenerated provisions, references and findings
and generates HTML in memory. The Library links to each provision's PDF page
and Lean ID. Search works by number or phrase, and the Findings page links
each candidate to its citation in context.

For the published input files, the reviewed verdicts apply to 26 records.
The Act 709 repeal note uses the genuine review verdict while keeping the
automated historical flag. If the input bytes change, the viewer uses the
unreviewed label for the affected document's candidates.

The pilot's viewer rendered 6,902 provision anchors, 3,156 reference rows and
26 highlighted findings. The version in the public copy is covered by the
local viewer checks in [VERIFICATION.md](../docs/VERIFICATION.md).
The deployable [findings-only site](../site/index.html) uses only the
published citation excerpts and metadata.

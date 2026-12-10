"""Build the findings-only site from the tracked publication records."""

import re
from collections import Counter
from html import escape as h
from pathlib import Path
from shutil import copyfile

from acquire import PORTAL, SOURCES, source_url
from common import ROOT, dump, load
from landing import DESCRIPTION, landing
from landing_stats import STATS, derive
from publish_findings import reviewed_verdicts

SITE = ROOT / "site"
ASSETS = Path(__file__).resolve().parent / "site"
REPO_URL = "https://github.com/shinnc/malaysia-law-lean"
SITE_URL = "https://malaysia-law-lean.pages.dev/"
SITE_FONTS = (
    "OFL.txt", "caveat-latin-700-normal.woff2",
    "newsreader-latin-400-normal.woff2", "newsreader-latin-600-normal.woff2",
)
VERDICTS = {
    "genuine": "Apparent drafting fault",
    "historical": "Historical reference",
    "editorial": "Editorial note (not a fault)",
}
FILTERS = {"genuine": "Genuine faults", "historical": "Historical references", "editorial": "Editorial notes"}
TERMS_URL = PORTAL + "/tnc.php"
DISCLAIMER = " ".join((ROOT / "DISCLAIMER").read_text(encoding="utf-8").split())
NAV = {"index.html": "Overview", "findings.html": "Findings", "stats.html": "Stats", "about.html": "About"}


def read_records():
    documents = load(ROOT / "results/sources.json")
    findings = load(ROOT / "results/faults.json")
    if documents.keys() != SOURCES.keys():
        raise ValueError("Publication sources differ from the acquisition list")

    reviews = reviewed_verdicts()
    seen = set()
    for row in findings:
        key = row["id"]
        doc = documents[row["document"]]
        if not re.fullmatch(r"[a-f0-9]{16}", key) or key in seen:
            raise ValueError(f"Invalid or duplicate finding ID: {key}")
        if row["verdict"] not in VERDICTS or not 0 < len(row["quote"]) <= 200:
            raise ValueError(f"Invalid verdict or quote length for {key}")
        if not 1 <= row["page"] <= row["end_page"] <= doc["pages"]:
            raise ValueError(f"Invalid PDF page for {key}")
        if row["source_url"] != pdf_link(row["document"], doc, row["page"])[0]:
            raise ValueError(f"Incorrect source URL for {key}")
        if reviews.get(key) != {field: row[field] for field in ("verdict", "reason")}:
            raise ValueError(f"Publication verdict differs from the reviewed record for {key}")
        seen.add(key)
    if seen != reviews.keys():
        raise ValueError("Review table contains unpublished IDs")
    return documents, findings


def pdf_link(key, doc, page=None):
    url = source_url(key)
    if doc["http_status"] != 200:
        return PORTAL + "/", f"Open the AGC portal (PDF HEAD returned {doc['http_status']})"
    if page is None:
        return url, "Open the official PDF"
    return f"{url}#page={page}", f"Open the PDF at page {page}"


def link(url, text):
    return f'<a href="{h(url)}">{h(text)}</a>'


def citation_label(identifier):
    """Render the forms of provision ID used by the public findings."""
    _, root, *parts = identifier.split("/")
    if match := re.fullmatch(r"(art|s)([0-9]+[a-z]*)", root):
        group, number = match.groups()
        label = f'{"Article" if group == "art" else "Section"} {number.upper()}'
        if parts and parts[0].startswith("def-"):
            definition = parts.pop(0)[4:].replace("-", " ")
            return f'{label}, definition of “{definition}”'
    elif root.startswith("schedule"):
        schedule = root.removeprefix("schedule")
        label = f"Schedule {schedule}"
        for prefix, word in (("part", "Part"), ("list", "List"), ("item", "Section" if schedule in {"2", "8"} else "Item")):
            if parts and parts[0].startswith(prefix):
                label += f", {word} {parts.pop(0)[len(prefix):].upper()}"
    else:
        return f"Provision {identifier}"
    return label + "".join(f"({part.upper() if part[0].isdigit() else part})" for part in parts)


def page(title, body, current, prefix="", *, name="", description, heading=None, heading_class=None,
         not_found=False):
    if not_found:
        # Cloudflare serves 404.html at any missing path, including nested ones,
        # so its links must start at the site root.
        prefix = "/"
    slug = name if current is None else current
    canonical = SITE_URL if slug == "index.html" else SITE_URL + slug
    canonical_html = (
        '\n  <meta name="robots" content="noindex">' if not_found else
        f'\n  <link rel="canonical" href="{h(canonical)}">'
        f'\n  <meta property="og:url" content="{h(canonical)}">'
    )
    nav = []
    for filename, label in NAV.items():
        active = ' aria-current="page"' if current == filename else ""
        nav.append(f'      <a href="{prefix}{filename}"{active}>{label}</a>')
    nav.append(f'      <a class="nav-github" href="{h(REPO_URL)}">GitHub</a>')
    head = f'\n  <script src="{prefix}reveal.js" defer></script>'
    main_class = "wrap data-page"
    heading_attr = f' class="{heading_class}"' if heading_class else ""
    heading_html = f'\n    <h1{heading_attr} data-observe>{heading or f"<mark>{h(title)}</mark>"}</h1>'
    anchors = ""
    if current == "index.html":
        head = f'''
  <meta property="og:type" content="website">
  <meta property="og:title" content="{h(title)}">
  <meta property="og:description" content="{h(DESCRIPTION)}">
  <link rel="stylesheet" href="landing.css">
  <script src="landing.js" defer></script>'''
        main_class = "wrap"
        heading_html = ""
        anchors = '''
      <nav class="chapter-nav" aria-label="On this page">
        <a href="#eli5">ELI5</a>
        <a href="#how">Method</a>
        <a href="#reproduce">Reproduce</a>
      </nav>'''
    footer = h(DISCLAIMER, quote=False).replace("AGC's portal terms", link(TERMS_URL, "AGC's portal terms"))
    return f"""<!doctype html>
<html lang="en">
<head>
  <meta charset="utf-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title>{h(title)} | Malaysia Law in Lean</title>
  <meta name="description" content="{h(description)}">{canonical_html}
  <link rel="icon" type="image/svg+xml" href="{prefix}favicon.svg">
  <link rel="stylesheet" href="{prefix}site.css">{head}
</head>
<body{(' class="landing"' if current == 'index.html' else '')}>
  <a class="skip" href="#content">Skip to content</a>
  <header class="mast">
    <div class="wrap">
      <a class="brand" href="{prefix}index.html">Malaysia Law in <span class="brand-code">Lean</span></a>
      <nav aria-label="Main navigation">
{chr(10).join(nav)}
      </nav>{anchors}
    </div>
  </header>
  <main class="{main_class}" id="content" tabindex="-1">{heading_html}
{body}
  </main>
  <footer class="wrap">
    <p>{footer}</p>
    <p class="footer-links"><a href="{h(REPO_URL)}">Source code on GitHub</a></p>
  </footer>
</body>
</html>
"""


def badge(verdict):
    return f'<span class="badge verdict-{verdict}">{VERDICTS[verdict]}</span>'


def finding_list(findings, documents):
    options = "\n".join(
        f'          <option value="{key}">{h(doc["title"])}</option>' for key, doc in documents.items()
    )
    counts = Counter(row["verdict"] for row in findings)
    verdict_options = "\n".join(
        f'          <option value="{key}">{label} ({counts[key]})</option>' for key, label in FILTERS.items()
    )
    entries = []
    for row in findings:
        key, verdict, doc = row["id"], row["verdict"], row["document"]
        entries.append(f"""      <li class="verdict-{verdict}" data-observe data-finding="{key}" data-verdict="{verdict}" data-document="{doc}">
        <h2>{link(f"finding/{key}.html", citation_label(row["location_id"]))}</h2>
        <p class="meta">{h(documents[doc]["title"])} · PDF page {row["page"]}</p>
        <p class="citation"><q>{h(row["quote"])}</q></p>
        {badge(verdict)}
      </li>""")
    return f"""    <p class="lede">Browse the flagged records by verdict and source document.</p>
    <div class="filters" hidden>
      <div>
        <label for="verdict">Verdict</label>
        <select id="verdict">
          <option value="">All verdicts</option>
{verdict_options}
        </select>
      </div>
      <div>
        <label for="document">Document</label>
        <select id="document">
          <option value="">All documents</option>
{options}
        </select>
      </div>
    </div>
    <p id="match-count" role="status">{len(findings)} findings</p>
    <ol id="findings" class="findings" role="list">
{chr(10).join(entries)}
    </ol>
    <script src="filter.js" defer></script>"""


def finding_detail(row, doc):
    page_number = str(row["page"])
    if row["page"] != row["end_page"]:
        page_number += f'–{row["end_page"]}'
    source_url, source_label = pdf_link(row["document"], doc, row["page"])
    note, _, lean = row["note"].partition(" Lean: ")
    target, _, condition = note.removeprefix("Target ").partition(". ") if lean else ("", "", "")
    if row["kind"] == "dangling_reference":
        annotation = f"The generated table has no entry for {citation_label(target)}."
    elif row["kind"] == "reference_to_inactive":
        status_id, _, status = condition.partition(" printed as ")
        annotation = f"{citation_label(status_id)} is printed as {status}"
    else:
        annotation = note
    target_details = ""
    if lean:
        target_details = f"""
        <div><dt>Target ID</dt><dd><code>{h(target)}</code></dd></div>
        <div><dt>Lean proof</dt><dd><code>{h(lean.removesuffix("."))}</code></dd></div>"""
    return f"""    <p>{badge(row["verdict"])}</p>
    <p class="lede">{h(doc["title"])}</p>
    <dl class="details">
      <div><dt>Reprint date</dt><dd>{h(doc["reprint_as_at"])}</dd></div>
      <div><dt>PDF page</dt><dd>{page_number}</dd></div>
      <div><dt>Source</dt><dd>{h(doc["source"])}</dd></div>
    </dl>
    <article class="sheet detail-sheet verdict-{row["verdict"]}" data-observe>
      <h2>Printed <mark>reference</mark></h2>
      <blockquote><p>{h(row["quote"])}</p></blockquote>
      <div class="data-section">
        <h2>Reason for <mark>verdict</mark></h2>
        <p>{h(row["reason"])}</p>
        <p class="meta">{h(annotation)}</p>
      </div>
      <details class="technical">
        <summary>Technical details</summary>
        <dl class="details evidence">
          <div><dt>Record ID</dt><dd><code>{h(row["id"])}</code></dd></div>
          <div><dt>Source provision ID</dt><dd><code>{h(row["location_id"])}</code></dd></div>{target_details}
        </dl>
      </details>
      <a class="notebook-button" href="{h(source_url)}">{h(source_label)}</a>
    </article>
    <p class="data-back"><a class="text-link" href="../findings.html">← Back to all findings</a></p>"""


def stats(findings, documents):
    by_doc = Counter((row["document"], row["verdict"]) for row in findings)
    table = []
    for key, doc in documents.items():
        date = doc["reprint_as_at"]
        if doc["date_basis"] == "cover amendments through":
            date = f"Amendments through {date}"
        cells = "".join(f"<td>{by_doc[key, verdict]}</td>" for verdict in VERDICTS)
        table.append(f"""          <tr>
            <th scope="row">
              {link(f"about.html#{key}", doc["title"])}
              <span class="meta reprint-date">{h(date)}</span>
            </th>
            {cells}
          </tr>""")
    counts = Counter(row["verdict"] for row in findings)
    totals = "".join(f"<td>{counts[verdict]}</td>" for verdict in VERDICTS)
    evidence = load(ROOT / "results/verification.json")
    return f"""    <div class="table-scroll" tabindex="0" role="region" aria-label="Findings by reprint and reviewed verdict">
      <table>
        <caption>Findings by reprint and reviewed verdict</caption>
        <thead><tr>
          <th scope="col">Reprint</th><th scope="col">Genuine</th><th scope="col">Historical</th><th scope="col">Editorial</th>
        </tr></thead>
        <tbody>
{chr(10).join(table)}
        </tbody>
        <tfoot><tr>
          <th scope="row">Total</th>{totals}
        </tr></tfoot>
      </table>
    </div>
    <section class="data-section" data-observe>
      <h2>Reading the <mark>totals</mark></h2>
      <p>{evidence["table_checked"]} of {len(findings)} findings have a Lean lookup certificate.
      The editorial note is supported by the printed page.</p>
      <p>Two rows record the two targets of one printed reference in the Employment Act.</p>
    </section>"""


def about(documents):
    sources = []
    for key, doc in documents.items():
        label = "Amendments through" if doc["date_basis"] == "cover amendments through" else "As at"
        act = f" (Act {key[3:]})" if key.startswith("act") else ""
        sources.append(f"""      <section class="source" id="{key}">
        <h3>{h(doc["title"] + act)}</h3>
        <p>{label} {h(doc["reprint_as_at"])} · {link(*pdf_link(key, doc))}</p>
      </section>""")
    return f"""    <section class="data-section" data-observe>
      <h2>How to read a <mark>verdict</mark></h2>
      <p>{badge("genuine")} A printed reference that appears broken or outdated in the reviewed reprint.</p>
      <p>{badge("historical")} A reference to earlier law in a context where that reference makes sense.</p>
      <p>{badge("editorial")} A reprint editor’s note explaining the repeal of an Act cited in the text.</p>
    </section>
    <section class="data-section" data-observe>
      <h2>How verdicts were <mark>produced</mark></h2>
      <p>The pipeline flags candidate records. An AI-assisted review checked the PDF context for all 26
      and the validation recorded visual spot checks on selected pages. The reviewed verdicts and reasons
      are kept by finding ID in <code>data/verdicts.csv</code>.</p>
      <p>Parts of the pipeline, proofs, review and site were produced with AI coding assistants under
      Shinn Chong’s direction. Builds and tests checked the results. Findings are automated and
      AI-assisted and have not been reviewed by a lawyer.</p>
    </section>
    <section class="data-section" data-observe>
      <h2>What the checks <mark>cover</mark></h2>
      <p>Lean checks target lookups against provision tables produced from the English reprints. A failure
      certificate checks the lookup in the table selected by the Python generator. Lean leaves the choice
      of table and the accuracy and completeness of the extraction to the pipeline.</p>
      <p>The study used only the dated English reprints. Articles 152 and 160b of the Federal Constitution
      name Malay as the national language and provide for a prescribed Malay text of the Constitution to
      prevail in a conflict. The authoritative text for each instrument, later amendments and legal effect
      were outside this study. Check the Malay text and applicable amendments before relying on a finding.</p>
    </section>
    <section class="data-section" data-observe>
      <h2>Sources and <mark>reprint dates</mark></h2>
      <p>Attorney General's Chambers, Malaysia</p>
{chr(10).join(sources)}
    </section>
    <section class="data-section" data-observe>
      <h2>Source <mark>code</mark></h2>
      <p>The Lean proofs, the extraction pipeline and the generator for this site are public on
      <a href="{REPO_URL}">GitHub</a>. The README there explains how to rebuild the findings and this site.</p>
    </section>
    <section class="data-section" data-observe>
      <h2>Terms of use and <mark>licence</mark></h2>
      <p>The <a href="{TERMS_URL}">AGC portal terms</a> distinguish online versions and print-outs from
      official printed reprints and Gazette copies. The terms direct readers to Percetakan Nasional Malaysia
      Berhad for authoritative printed Gazette copies and carry AGC’s copyright notice.</p>
      <p>This site includes only short citation excerpts. The MIT licence covers Shinn Chong’s code and findings
      and excludes law text and AGC reprints.</p>
    </section>"""


def not_found():
    return """    <section class="data-section not-found" data-observe>
      <p>The address you opened does not match a page on this site. It may have been mistyped, or the page
      may have moved.</p>
      <p class="not-found-actions">
        <a class="notebook-button primary-link" href="/index.html">Go to the overview</a>
        <a class="notebook-button" href="/findings.html">Browse the findings</a>
      </p>
    </section>"""


def main():
    documents, findings = read_records()
    counts = derive()
    dump(STATS, counts)
    notebook = landing(findings, documents, counts, REPO_URL)
    notebook = "\n".join(line.rstrip() for line in notebook.strip("\n").splitlines())
    pages = {
        "index.html": page(
            "Cross-references in Malaysian law reprints, checked with a proof assistant",
            notebook,
            "index.html",
            description=DESCRIPTION,
        ),
        "findings.html": page(
            "Findings", finding_list(findings, documents), "findings.html",
            description="Browse flagged cross-references by verdict and Malaysian law reprint.",
        ),
        "stats.html": page(
            "Stats", stats(findings, documents), "stats.html",
            description="Compare apparent drafting faults, historical references and editorial notes by reprint.",
        ),
        "about.html": page(
            "About and terms", about(documents), "about.html", heading="About and <mark>terms</mark>",
            description="Read how the audit produced its verdicts, which AGC reprints it used and what the checks cover.",
        ),
    }
    pages["404.html"] = page(
        "Page not found", not_found(), None, name="404.html", not_found=True,
        description="This address does not match a page on Malaysia Law in Lean. Go to the overview or browse the findings.",
    )
    for row in findings:
        name = f'finding/{row["id"]}.html'
        body = finding_detail(row, documents[row["document"]])
        label = citation_label(row["location_id"])
        pages[name] = page(
            label, body, None, "../", name=name, heading_class="finding-title",
            description=f'{row["document_title"]}, {label}, PDF page {row["page"]}. {VERDICTS[row["verdict"]]}. {row["reason"]}',
        )
    for name, contents in pages.items():
        destination = SITE / name
        destination.parent.mkdir(parents=True, exist_ok=True)
        destination.write_text(contents, encoding="utf-8")
    for stale in (SITE / "finding").glob("*.html"):
        if re.fullmatch(r"[a-f0-9]{16}", stale.stem) and f"finding/{stale.name}" not in pages:
            stale.unlink()
    (SITE / "fonts").mkdir(exist_ok=True)
    assets = ("site.css", "filter.js", "reveal.js", "landing.css", "landing.js", "favicon.svg",
              *(f"fonts/{filename}" for filename in SITE_FONTS))
    for filename in assets:
        copyfile(ASSETS / filename, SITE / filename)
    print(f"Built {len(pages)} pages for {len(findings)} findings from {len(documents)} reprints.")


if __name__ == "__main__":
    main()

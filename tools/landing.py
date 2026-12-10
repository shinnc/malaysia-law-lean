"""Render the notebook landing page from the public records."""

from html import escape as h

DESCRIPTION = (
    "Explore the cross-references extracted from seven Malaysian federal law reprints and the checks run in Lean 4. "
    "Browse the flagged records and reproduce the audit."
)

# The same drawings serve the scroll scene and its five static panels.
DRAWINGS = """
<svg class="scene-definitions" width="0" height="0" aria-hidden="true" focusable="false">
  <defs>
    <filter id="pencil-edge" x="-8%" y="-8%" width="116%" height="116%" color-interpolation-filters="sRGB">
      <feTurbulence type="fractalNoise" baseFrequency=".062" numOctaves="2" seed="8" result="grain"/>
      <feDisplacementMap in="SourceGraphic" in2="grain" scale="2.1" xChannelSelector="R" yChannelSelector="G"/>
    </filter>
    <g id="brick">
      <path d="M4 24 32 6l110 1 22 18-25 17L27 42Z" fill="currentColor"/>
      <path d="M4 24 139 26l-1 51L4 75Z" fill="currentColor"/>
      <path d="m139 26 25-1-1 38-25 14Z" fill="currentColor"/>
      <path d="m139 26 25-1-1 38-25 14Z" fill="#1d2433" fill-opacity=".18" stroke="none"/>
      <path d="M36 14v9c1 6 23 6 24 0v-9m41 0v9c1 6 23 6 24 0v-9" fill="currentColor"/>
      <ellipse cx="48" cy="14" rx="12" ry="4.7" fill="currentColor"/>
      <ellipse cx="113" cy="14" rx="12" ry="4.7" fill="currentColor"/>
    </g>
    <g id="law-bricks" class="drawing-lines">
      <g transform="translate(36 182) rotate(-4)"><use href="#brick" class="teal"/><text x="68" y="60">s. 67</text></g>
      <g transform="translate(93 113) rotate(5)"><use href="#brick" class="yellow"/><text x="68" y="60">(2)</text></g>
      <g transform="translate(389 72) rotate(-7)"><use href="#brick" class="sky"/><text x="68" y="60">Art. 25</text></g>
      <g transform="translate(422 180) rotate(4)"><use href="#brick" class="coral"/><text x="68" y="60">(1)</text></g>
    </g>
    <g id="proof-robot" class="drawing-lines">
      <path d="m45 26 2-17m-24 91-14 17 4 15m52-31 15 18-2 13m-52-4-3 14-14 2m47-16 4 14 15 1" fill="none" stroke-width="4"/>
      <circle cx="47" cy="7" r="6" fill="var(--brick-yellow)"/>
      <path d="m15 31 54-2q12 0 12 12l-1 34q0 8-8 9l-54 1q-9 0-9-8l-1-34q0-10 7-12Z" fill="#dce8fa"/>
      <path d="M26 88h37l5 36-48 1Z" fill="#8fafea"/>
      <path d="M26 62q17 13 35 0" fill="none"/>
      <circle cx="27" cy="51" r="3" fill="#1d2433"/><circle cx="61" cy="50" r="3" fill="#1d2433"/>
    </g>
    <g id="verified-robot">
      <use href="#proof-robot"/>
      <path d="m37 105 5 5 10-12" fill="none" stroke="var(--green)" stroke-width="3" stroke-linecap="round" stroke-linejoin="round"/>
    </g>
    <path id="link-top" d="M252 149C315 41 336 52 393 115" pathLength="1"/>
    <path id="link-bottom" d="M169 227C244 286 344 291 432 230" pathLength="1"/>
    <path id="link-broken" d="M249 176C288 176 308 187 310 209S300 241 316 248" pathLength="1"/>
    <g id="checked-marks" class="drawing-lines">
      <circle cx="378" cy="94" r="15" fill="#e4f4e8" stroke="#18734c"/>
      <path d="m371 94 5 5 9-10" fill="none" stroke="#18734c"/>
      <circle cx="408" cy="246" r="15" fill="#e4f4e8" stroke="#18734c"/>
      <path d="m401 246 5 5 9-10" fill="none" stroke="#18734c"/>
    </g>
    <g id="stop-sign" class="drawing-lines">
      <path d="m391 221 1-59" fill="none" stroke-width="4"/>
      <path d="m372 153 10-12 22-2 12 10 1 20-10 10-24 1-12-10Z" fill="#d9383a"/>
      <text x="394" y="165" class="stop-label">STOP</text>
    </g>
    <g id="build-tag" class="drawing-lines" transform="rotate(3 337 278)">
      <path d="m253 258 165 1 2 38-169-1Z" fill="#f8e1dd" stroke="#a82329"/>
      <text x="336" y="285" class="build-label">FLAGGED</text>
    </g>
  </defs>
</svg>"""

CAPTIONS = (
    ("A law is like a pile of building blocks", "A section, subsection, or article gets its own labelled brick."),
    ("Sometimes a brick says ‘see brick (1)’", "A string shows which brick the reference points to."),
    ("Lean is a strict robot", "It follows the strings and checks where they end."),
    ("If the string ends on a real brick, ✓ green", "The target exists in the table and is marked in force."),
    ("If it ends in thin air, the robot writes it down", "Review the printed page. A flag could point to an apparent fault or a deliberate reference to older law."),
)

PIPELINE = (
    ("AGC reprint PDF", "Start with English reprints from the Attorney General’s Chambers (AGC)."),
    ("Parse", "Python and pdftotext read the PDFs and identify provisions and printed references."),
    ("Lean data", "Each provision becomes a record with its own ID. A resolved cross-reference links to a target ID."),
    ("Theorems", "State which targets must exist and be marked in force. Check that provision and reference IDs are unique."),
    ("Lean kernel check", "The build fails if a required proof fails. Separate proofs certify that some targets are absent or inactive."),
    ("Findings", "Review flagged records against the reprints. A missing target and a deliberate historical reference need different verdicts."),
)

OUTCOMES = (
    ("resolved", "Resolved"), ("out_of_corpus", "Outside the reprints"), ("inactive", "Inactive"),
    ("context_not_supported", "Context unsupported"), ("absent", "Absent"), ("ambiguous", "Ambiguous"),
)
COMMANDS = """lake build
uv run --frozen python tools/build_site.py
uv run --frozen python tools/check_site.py
scripts/regenerate.sh"""


def hero():
    return """
    <section class="hero" aria-labelledby="landing-title">
      <div class="hero-copy">
        <p class="hero-tag">A cross-reference audit in Lean 4</p>
        <h1 id="landing-title">Cross-references in Malaysian law, checked with a <span class="hero-circled">proof assistant<svg viewBox="0 0 420 112" preserveAspectRatio="none" aria-hidden="true" focusable="false">
          <g filter="url(#pencil-edge)" fill="none" stroke="currentColor" stroke-linecap="round">
            <path d="M341 15C269-2 142 0 58 25S-8 79 73 97c91 20 241 13 307-14 67-28 37-54-39-68" stroke-width="3.4"/>
            <path d="M58 93q-33-13-33-24m300-58q43 4 63 16" stroke-width="1.5"/>
          </g>
        </svg></span></h1>
        <p class="hero-intro">We extracted cross-references from seven English reprints. Lean 4 checks whether resolved references point to provisions marked in force in the generated tables.</p>
        <div class="hero-links">
          <a class="notebook-button primary-link" href="findings.html">Findings <span aria-hidden="true">→</span></a>
          <a class="notebook-button" href="#how">How it works <span aria-hidden="true">↓</span></a>
          <a class="notebook-button" href="#reproduce">Reproduce it <span aria-hidden="true">→</span></a>
        </div>
        <p class="hero-disclaimer">Unofficial research project. Not legal advice. Only short citation excerpts are quoted.</p>
      </div>
      <div class="hero-art" aria-hidden="true">
        <svg viewBox="0 0 390 375" class="drawing-lines hero-diagram" focusable="false">
          <path d="M42 69 318 31l39 262L81 331Z" fill="#e8e6d9" stroke="none"/>
          <path d="M30 58 311 29l28 266L57 324Z" fill="#fffcf1"/>
          <path d="m49 112 244-26M54 141l245-26M57 170l244-26m-240 54 243-25M65 228l244-26M68 256l246-26M72 285l244-26" stroke="#dfdcd0" fill="none"/>
          <path d="M109 172c27-96 147-77 132 9-9 45-55 18-54-5" class="hero-string"/>
          <g transform="translate(65 171) rotate(-11) scale(.87)"><use href="#brick" class="yellow"/><text x="68" y="60">s. 67</text></g>
          <g transform="translate(192 182) rotate(11) scale(.77)"><use href="#brick" class="teal"/><text x="68" y="60">(1)</text></g>
          <path d="M115 279c34 15 76 21 124 5" stroke="#7d827d" stroke-dasharray="4 8" fill="none"/>
          <g transform="translate(167 60) rotate(9) scale(.84)"><use href="#verified-robot"/></g>
          <path d="M51 57q6-21 29-28m-26 35q20-9 29-3m251 202 27 9m-30 2 16 19" fill="none"/>
        </svg>
        <svg class="doodle doodle-brick drawing-lines" viewBox="0 0 175 88" data-speed=".18" focusable="false"><g transform="translate(7 0)"><use href="#brick" class="sky"/></g></svg>
        <svg class="doodle doodle-loop" viewBox="0 0 91 54" data-speed=".27" focusable="false"><path d="M2 44c62 24 45-46 27-38-26 12 11 63 59 29" fill="none" stroke="currentColor" stroke-width="2.4" stroke-linecap="round"/></svg>
        <svg class="doodle doodle-check" viewBox="0 0 62 58" data-speed=".35" focusable="false"><path d="M12 31q4 3 13 14 8-18 27-32M3 47q-1-20 14-34m18-8 6-2" fill="none" stroke="currentColor" stroke-width="4" stroke-linecap="round" stroke-linejoin="round"/></svg>
        <svg class="doodle doodle-robot drawing-lines" viewBox="0 0 98 150" data-speed=".23" focusable="false"><g transform="translate(5 0)"><use href="#verified-robot"/></g></svg>
      </div>
    </section>"""


def scene_svg(step=None):
    def layer(key, content, show):
        if step is None:
            return f'<g data-layer="{key}">{content}</g>'
        return content if show else ""

    animated = step is None
    pose = -1 if animated else step
    links = "green-string" if pose >= 3 else "ink-string"
    title = "Bricks and a proof-checking robot" if animated else CAPTIONS[step][0]
    rough = ' filter="url(#pencil-edge)"' if animated else ""
    robot_id = "verified-robot" if pose == 3 else "proof-robot"
    robot_position = '' if animated else ' transform="translate(330 155) scale(.77)"'
    robot = f'<use href="#{robot_id}"{robot_position}/>'
    return f"""<svg class="comic-drawing" viewBox="0 0 600 310" role="img" aria-label="{h(title)}" focusable="false">
      <title>{h(title)}</title>
      <path class="comic-baseline" d="M25 282q197 7 552-5" fill="none" stroke-dasharray="3 8"/>
      {layer("first", f'<use href="#link-top" class="{links}"/>', pose >= 1)}
      {layer("second", f'<use href="#link-bottom" class="{links}"/>', pose >= 2)}
      {layer("good", '<use href="#link-top" class="green-string"/><use href="#link-bottom" class="green-string"/><use href="#checked-marks"/>', False)}
      {layer("broken", '<use href="#link-broken" class="red-string"/>', pose == 4)}
      <use href="#law-bricks"{rough}/>
      {layer("robot", robot, pose >= 2)}
      {'<use href="#checked-marks"/>' if pose >= 3 else ""}
      {layer("stop", '<use href="#stop-sign"/><use href="#build-tag"/>', pose == 4)}
    </svg>"""


def comic():
    panels = "\n".join(
        f"""        <li class="comic-panel">
          {scene_svg(index)}
          <div><h3>{h(title)}</h3><p>{h(caption)}</p></div>
        </li>"""
        for index, (title, caption) in enumerate(CAPTIONS)
    )
    captions = "\n".join(
        f'          <div class="pose-caption"><h3>{h(title)}</h3><p>{h(caption)}</p></div>'
        for title, caption in CAPTIONS
    )
    dots = '<span></span>' * len(CAPTIONS)
    return f"""
    <section class="comic-section" id="eli5" aria-labelledby="comic-title">
      <div class="comic-pin">
        <div class="comic-stage">
          <h2 id="comic-title">Imagine a law <mark>built with bricks</mark></h2>
          <div class="comic-motion" aria-hidden="true">
            <div class="comic-board">{scene_svg()}</div>
            <div class="pose-captions">
{captions}
            </div>
            <div class="comic-dots">{dots}</div>
            <p class="scroll-hint">Scroll to follow the string ↓</p>
          </div>
          <ol class="comic-panels" aria-label="Five steps in the illustrated story">
{panels}
          </ol>
        </div>
      </div>
    </section>"""


def pipeline():
    items = "\n".join(
        f"""        <li class="pipeline-node">
          <span class="node-number" aria-hidden="true">{index}</span>
          <div><h3>{h(title)}</h3><p>{h(description)}</p></div>
        </li>"""
        for index, (title, description) in enumerate(PIPELINE, start=1)
    )
    return f"""
    <section class="landing-section pipeline" id="how" aria-labelledby="how-title">
      <div class="pipeline-intro">
        <h2 id="how-title">How it <mark>really works</mark></h2>
        <p>Lean checks cross-references in the parsed tables. Whether the law is correct, or the parser read the PDF correctly, is outside that check.</p>
        <p>The public site shows short citation excerpts. The Lean tables keep IDs, pages, status flags, links and SHA-256 digests. The full text stays with the local pipeline, which runs from AGC’s PDFs.</p>
        <a class="text-link" href="#reproduce">Run the local pipeline ↓</a>
      </div>
      <div class="pipeline-diagram">
        <div class="pipeline-track" aria-hidden="true"><span class="pipeline-line"></span><span class="pipeline-packet"></span></div>
        <ol class="pipeline-list">
{items}
        </ol>
      </div>
    </section>"""


def example(row, doc, title, location):
    if len(row["quote"]) > 80:
        raise ValueError("Landing example exceeds the printed citation limit")
    if row["verdict"] == "genuine":
        icon = '<span class="verdict-icon" aria-hidden="true">×</span>'
    elif row["verdict"] == "editorial":
        icon = '<span class="verdict-icon" aria-hidden="true">i</span>'
    else:
        icon = """<svg class="verdict-scroll" viewBox="0 0 36 36" aria-hidden="true" focusable="false">
          <path d="M10 7q0-3 4-3l14 1q4 0 4 5l-6 1m2-6q-4 1-3 6l-1 14q0 5-5 6L7 30q-4 0-4-5l14 1q0 4 3 5M10 7l-1 17m5-13 7 .4m-7 4 7 .4m-7 4 6 .3" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"/>
        </svg>"""
    return f"""      <article class="verdict-card verdict-{row['verdict']}">
        {icon}
        <h3>{h(title)}</h3>
        <p class="case-locator">{h(doc['title'])} · {h(location)} · PDF page {row['page']}</p>
        <blockquote><q>{h(row['quote'])}</q></blockquote>
        <p>{h(row['reason'])}</p>
        <a class="text-link" href="finding/{row['id']}.html">Open this finding <span aria-hidden="true">→</span></a>
      </article>"""


def numbers(stats):
    def number(key, animate=False):
        value = stats[key]["value"]
        counter = f' data-count="{value}"' if animate else ""
        return f'<span data-stat="{key}"{counter}>{value:,}</span>'

    totals = "\n".join(
        f"        <div><dt>{label}</dt><dd>{number(key, animate=True)}</dd></div>"
        for key, label in (("documents", "official reprints"), ("reference_rows", "reference rows extracted"),
                           ("provisions", "provisions in the tables"))
    )
    bar_max = max(stats[key]["value"] for key, _ in OUTCOMES)
    bars = "\n".join(
        f"""          <li style="--fraction:{stats[key]['value'] / bar_max:.6f};--bar-order:{index}">
            <span>{label}</span><span class="bar-track" aria-hidden="true"><span></span></span>{number(key)}
          </li>"""
        for index, (key, label) in enumerate(OUTCOMES)
    )
    return f"""
    <section class="landing-section" id="results" aria-labelledby="results-title">
      <h2 id="results-title">Results <mark>in numbers</mark></h2>
      <dl class="audit-totals" data-observe>
{totals}
      </dl>
      <div class="result-columns">
        <div class="outcome-chart" data-observe>
          <h3>Where references led</h3>
          <ul class="bars" aria-label="Reference outcomes">
{bars}
          </ul>
          <p>{number('lean_checked')} rows have a Lean check. These include live lookups and
          separate certificates for absent or inactive targets. {number('unchecked')} rows have no Lean check.</p>
          <p>{number('unresolved')} rows were unresolved, including inactive and absent targets.</p>
        </div>
        <div class="finding-summary" data-observe>
          <h3>{number('findings', animate=True)} flagged records</h3>
          <dl>
            <div><dt>Genuine faults (apparent)</dt><dd>{number('genuine', animate=True)}</dd></div>
            <div><dt>Historical references</dt><dd>{number('historical', animate=True)}</dd></div>
            <div><dt>Editorial note</dt><dd>{number('editorial', animate=True)}</dd></div>
          </dl>
          <p>The genuine rows cover {number('textual_faults')} distinct apparent textual faults.
          Two rows cover two targets of one printed Employment Act citation.</p>
          <a class="text-link" href="stats.html">See findings by reprint <span aria-hidden="true">→</span></a>
        </div>
      </div>
      <details class="proof-totals">
        <summary>Lean build and theorem counts</summary>
        <p>The build completed {number('build_jobs')} jobs. The source contains {number('source_theorems')} explicit theorem declarations.
        The compiled environment audit counted {number('theorems')} theorems ({number('public_theorems')} public and {number('private_theorems')} private).</p>
        <p>The generated source includes {number('live_theorems')} live-reference theorems and {number('failure_theorems')} proofs for absent or inactive targets.
        Of the flagged records, {number('certified_findings')} have those certificates. One certificate belongs to an unpublished reference, and the editorial note has page evidence.
        Run <code>bash tools/audit.sh</code> after <code>lake build</code> to repeat the environment audit.</p>
      </details>
    </section>"""


def deeper(repo_url):
    code_link = f'<a class="resource-link" href="{h(repo_url)}">Code on GitHub</a>' if repo_url else ""
    return f"""
    <section class="landing-section" id="reproduce" aria-labelledby="reproduce-title">
      <h2 id="reproduce-title">Go <mark>deeper</mark></h2>
      <div class="resource-links">
        <a class="resource-link" href="findings.html">All findings</a>
        <a class="resource-link" href="stats.html">Statistics</a>
        <a class="resource-link" href="about.html">Sources and reprint dates</a>
        {code_link}
      </div>
      <div class="reproduce-layout">
        <div>
          <h3>Regenerate it yourself</h3>
          <p>Open <code>README.md</code> and <code>REPRODUCE.md</code> in the project checkout for setup instructions. The Python tools are in <code>tools/</code> and the Lean proofs are in <code>MyLaw/</code>.</p>
          <p>Run the first three commands to build and check the public files. The last command downloads the PDFs and runs the full audit locally.</p>
        </div>
        <div class="command-panel">
          <pre><code id="reproduce-commands">{h(COMMANDS)}</code></pre>
          <button type="button" class="notebook-button copy-commands" hidden>Copy commands</button>
          <span class="copy-status" role="status"></span>
        </div>
      </div>
      <p class="licence-note">See <code>LICENSE</code> and <code>NOTICE</code> in the checkout. The MIT licence covers the code and findings only. See the copyright notice in <a href="https://lom.agc.gov.my/tnc.php">AGC’s portal terms</a>. The fonts have their own <a href="fonts/OFL.txt">Open Font License</a>.</p>
    </section>"""


def landing(findings, documents, stats, repo_url):
    by_id = {row["id"]: row for row in findings}
    broken = by_id["24634cca7365acda"]
    historical = by_id["9639295c2591106e"]
    editorial = by_id["53fbaea624112069"]
    return f"""
    {DRAWINGS}
    {hero()}
    <section class="landing-section problem" id="problem" aria-labelledby="problem-title" data-observe>
      <div>
        <h2 id="problem-title">What if a reference <mark>leads nowhere?</mark></h2>
        <p>Laws often point to other parts of the same Act, with a reference like <q>see section 60</q> or <q>subsection (1)</q>. If the target is missing, the reader can’t follow the reference to see how it applies.</p>
        <a class="text-link" href="#eli5">See the illustrated example ↓</a>
      </div>
      <svg viewBox="0 0 265 105" class="drawing-lines problem-drawing" aria-hidden="true" focusable="false">
        <path d="M16 13 100 18l-4 70-82-4Z" fill="#faedb4"/>
        <text x="56" y="58">s. 60?</text>
        <path d="M97 54q35-36 62-5t37 16" fill="none" stroke="#aa2c32" stroke-dasharray="7 6"/>
        <path d="m210 16 37 2-2 69-37-1Z" fill="none" stroke="#807b71" stroke-dasharray="4 5"/>
        <path d="m220 43 16 16m-17 0 17-18" fill="none" stroke="#aa2c32"/>
      </svg>
    </section>
    {comic()}
    {pipeline()}
    <section class="landing-section" id="examples" aria-labelledby="examples-title">
      <h2 id="examples-title">Three kinds of <mark>flagged records</mark></h2>
      <div class="verdict-cards">
{example(broken, documents[broken['document']], "Apparent drafting fault", "Section 67(2)")}
{example(historical, documents[historical['document']], "Historical reference", "Article 25(1)")}
{example(editorial, documents[editorial['document']], "Editorial note", "Section 2(4)(b)")}
      </div>
    </section>
    {numbers(stats)}
    {deeper(repo_url)}"""

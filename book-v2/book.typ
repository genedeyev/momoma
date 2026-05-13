// =============================================================================
// How to Benefit from Tokenization — A Founder's Playbook for Real-World
// Asset Tokenization (US & UK).  Chs. 1–4, ~7,700 words, $29 ebook.
//
// Publisher: The RWA Brief · rwa.consulting · 2026 edition.
// Source body: book-draft (rev 7) — MOM-1 / MOM-3.
// Visual identity: tokens.json v0 — MOM-35 (board-accepted 2026-05-09).
// v2 · 2026-05-09 · Lane B cover propagation per MOM-35 rev 4 (MOM-52).
//
// Render: typst compile book.typ how-to-benefit-from-tokenization-v2.pdf
// Cover preview PNG (page 1 only):
//   typst compile book.typ cover-preview-v2-{n}.png --ppi 144 --pages 1
// =============================================================================

// Locked Lane B title-page module (sourced from MOM-35 cover-lane-b.typ +
// _common.typ verbatim — front-cover layout only). Per MOM-35 rev 4: book
// interior opens with the Lane B masthead/title page; the cap-stack motif is
// echoed in chapter-opener marginalia only, never repeated as a full diagram.
#import "cover-lane-b-front.typ": lane-b-front


// ---------- design tokens (mirrors tokens.json v0) ---------------------------

#let brand-ink      = rgb("#0B2545")  // brand.ink — masthead, headlines
#let brand-indigo   = rgb("#13315C")  // brand.indigo
#let brand-gold     = rgb("#8B6A22")  // brand.gold — pull-quote rule, drops
#let text-primary   = rgb("#0F172A")
#let text-secondary = rgb("#475569")
#let text-muted     = rgb("#64748B")
#let surface-page   = rgb("#FAFAF7")  // warm off-white paper
#let surface-subtle = rgb("#F1EFE7")  // warm panel/quote bg
#let surface-raised = rgb("#FFFFFF")
#let line-rule      = rgb("#C9C3B2")  // warm divider
#let line-hairline  = rgb("#1F2A44")  // editorial hairline
#let line-subtle    = rgb("#E6E2D4")
#let semantic-flag  = rgb("#8C2F39")  // burgundy — needs-verify
#let semantic-ok    = rgb("#2F6B4F")  // sober forest — decided

// Canonical brand fonts (SIL OFL): Source Serif 4 / Inter / JetBrains Mono.
// Rendered here in the macOS system stand-ins (per mood-board build host).
#let serif = ("Charter", "New York", "Times New Roman", "Times")
#let sans  = ("SF Pro Display", "SF Pro Text", "Helvetica Neue", "Helvetica", "Arial")
#let mono  = ("Menlo", "Courier New", "Courier")


// ---------- page geometry (book layout from tokens.json) ---------------------

#let page-width  = 6in
#let page-height = 9in
#let margin-outer = 0.625in
#let margin-inner = 0.875in
#let margin-top   = 0.75in
#let margin-bot   = 0.875in


// ---------- helpers ----------------------------------------------------------

#let microcaps(body, size: 8pt, fill: text-muted, weight: "semibold") = text(
  font: sans, size: size, weight: weight,
  tracking: 0.22em, fill: fill, upper(body),
)

#let kicker(body) = microcaps(body, size: 8pt, fill: text-secondary)

#let hairline(stroke-color: line-hairline, weight: 0.4pt) = line(
  length: 100%, stroke: weight + stroke-color,
)

#let section-rule() = block(
  width: 100%, above: 1.4em, below: 1.4em,
  align(center)[
    #grid(
      columns: (1fr, auto, 1fr),
      column-gutter: 8pt,
      align: (right + horizon, center + horizon, left + horizon),
      line(length: 100%, stroke: 0.4pt + line-rule),
      text(font: serif, size: 11pt, fill: brand-gold)[\u{2022}],
      line(length: 100%, stroke: 0.4pt + line-rule),
    )
  ],
)


// ---------- chapter / section headings show rules ---------------------------

// Subtle cap-stack marginalia mark — a four-rung shorthand of the Lane B
// motif. Three monochrome hairlines descending in width over a single
// gold-tinted token rung. Used as an editorial signature in the chapter-
// numeral block, not a repeat of the full cover diagram (per MOM-35 rev 4).
#let cap-stack-mark() = block(width: 0.5in, [
  #set align(left)
  #stack(spacing: 2.2pt,
    line(length: 0.5in,  stroke: 0.5pt + line-hairline),
    line(length: 0.42in, stroke: 0.5pt + line-hairline),
    line(length: 0.34in, stroke: 0.5pt + line-hairline),
    line(length: 0.22in, stroke: 0.7pt + brand-gold),
  )
])

#let chapter-page(title-line: "", chap-num: "", chap-title: "", deck: "") = {
  pagebreak(weak: true)
  // Chapter opener page — large numeral, hairline, title, deck
  block(
    height: 100%, width: 100%, inset: 0pt,
    [
      #v(0.6in)
      // marginalia: subtle cap-stack signature mark
      #cap-stack-mark()
      #v(10pt)
      // kicker
      #microcaps(
        size: 9pt, fill: text-secondary, weight: "semibold",
      )[Chapter #chap-num]
      #v(8pt)
      // huge serif numeral
      #text(
        font: serif, size: 96pt, weight: "regular",
        tracking: -0.04em, fill: brand-ink,
      )[#chap-num]
      #v(-6pt)
      // hairline accent
      #block(width: 1.6in, line(length: 100%, stroke: 1.2pt + brand-gold))
      #v(14pt)
      // chapter title
      #text(
        font: serif, size: 26pt, weight: "regular",
        tracking: -0.012em, fill: brand-ink,
      )[#chap-title]
      #v(10pt)
      // deck / epigraph
      #if deck != "" {
        text(
          font: serif, size: 13pt, style: "italic",
          fill: text-secondary,
        )[#deck]
      }
    ],
  )
}

// Chapter (level-1) headings in the body source come through as `=`. We
// intercept them and render the chapter-opener page; subsequent levels
// render normally.
#let parse-chapter-line(s) = {
  // expects "Chapter N — Title text"
  let dash = "—"
  if s.starts-with("Chapter ") and s.contains(dash) {
    let rest = s.slice("Chapter ".len())
    let parts = rest.split(dash)
    let num = parts.at(0).trim()
    let title = parts.slice(1).join(dash).trim()
    return (num: num, title: title)
  }
  return (num: "", title: s)
}

// Walk a content tree and concatenate all text. Robust for headings
// whose body is a `sequence` rather than a plain `text` element.
#let plain-text(c) = {
  if c == none { return "" }
  if type(c) == str { return c }
  if type(c) != content { return "" }
  // smartquote elements report no `text` field; map them to typographic
  // glyphs so we don't drop apostrophes/quote marks from chapter titles.
  if c.func() == smartquote {
    let f = c.fields()
    let dbl = f.at("double", default: false)
    return if dbl { "\u{201D}" } else { "\u{2019}" }
  }
  let f = c.fields()
  if "text" in f { return f.text }
  if "children" in f {
    let parts = ()
    for ch in f.children { parts.push(plain-text(ch)) }
    return parts.join("")
  }
  if "body" in f { return plain-text(f.body) }
  return ""
}


// ---------- pull-quote / note / summary blocks -------------------------------

#let pull-quote(body, attr: none) = block(
  width: 100%, breakable: false,
  inset: (left: 14pt, right: 4pt, top: 8pt, bottom: 8pt),
  above: 14pt, below: 14pt,
  fill: surface-subtle,
  stroke: (left: 1.6pt + brand-gold),
  [
    #text(
      font: serif, size: 14pt, style: "italic",
      tracking: -0.005em, fill: brand-ink,
    )[#body]
    #if attr != none [
      #v(4pt)
      #microcaps(size: 7.5pt, fill: text-muted)[\u{2014} #attr]
    ]
  ],
)

#let note-box(body) = block(
  width: 100%, breakable: false, inset: (x: 14pt, y: 10pt),
  above: 12pt, below: 12pt,
  fill: surface-subtle, stroke: 0.4pt + line-rule, radius: 2pt,
  [
    #set par(leading: 0.55em)
    #text(font: sans, size: 9.5pt, fill: text-primary)[#body]
  ],
)

#let epigraph(body) = block(
  width: 90%, inset: 0pt, above: 12pt, below: 14pt,
  align(center)[
    #text(
      font: serif, size: 12pt, style: "italic",
      fill: text-secondary,
    )[#body]
  ],
)

#let chapter-summary(body) = block(
  width: 100%, breakable: false,
  fill: surface-subtle,
  stroke: (top: 1.6pt + brand-ink, bottom: 0.4pt + line-rule),
  inset: (x: 16pt, top: 14pt, bottom: 14pt),
  above: 18pt, below: 6pt,
  [
    #microcaps(size: 8.5pt, fill: brand-ink, weight: "bold")[Chapter summary]
    #v(8pt)
    #set par(leading: 0.6em, justify: false)
    #set list(spacing: 6pt, marker: text(fill: brand-gold)[\u{25aa}])
    #text(font: serif, size: 10.5pt, fill: text-primary)[#body]
  ],
)


// ---------- table helper ------------------------------------------------------

#let book-table(
  columns: 0,
  align: (),
  header: (),
  ..rows-args,
) = {
  let rows = rows-args.named().pairs().map(p => p.at(1)).flatten()
  // collect positional rows from variadic — supplied as named "row:"
  // (md2typ emits each row as `row: (...)`; with multiple bindings, all
  // collapse to a single value. To keep it simple, collect positional rows
  // from the unnamed positional args instead.)
  let positional = rows-args.pos()
  let body-cells = ()
  for r in positional {
    if type(r) == array {
      body-cells = body-cells + r
    }
  }
  // Also support named "row:" (last-row-wins behaviour collapses these)
  // — md2typ emits positional via the helper below, so this branch just
  // covers the non-positional fallback.
  // Tables with > 4 columns get a smaller body and tighter inset
  let many = columns >= 5
  let body-size = if many { 8pt } else { 9.5pt }
  let header-size = if many { 6.5pt } else { 7.5pt }
  let inset-x = if many { 5pt } else { 8pt }
  let inset-y = if many { 6pt } else { 7pt }
  // For wide tables, give the first column extra weight so platform names
  // don't break across multiple lines and the description columns get the
  // breathing room they need.
  let col-spec = if columns == 5 {
    (1.4fr, 1fr, 1.5fr, 1.2fr, 1.5fr)
  } else if columns == 6 {
    (1.5fr, 1fr, 1.5fr, 1fr, 1.4fr, 1.4fr)
  } else {
    (1fr,) * columns
  }
  block(
    width: 100%, above: 12pt, below: 12pt,
    breakable: true,
    [
      #set par(justify: false, leading: 0.5em, first-line-indent: 0pt)
      #set text(hyphenate: false)
      #table(
        columns: col-spec,
        align: (col, _) => align.at(col),
        stroke: (x, y) => (
          top: if y == 0 { 1.2pt + brand-ink }
               else if y == 1 { 0.6pt + line-hairline }
               else { 0.3pt + line-subtle },
          bottom: 0pt,
          left: 0pt,
          right: 0pt,
        ),
        inset: (x: inset-x, y: inset-y),
        fill: (col, row) => if row == 0 { surface-subtle } else { none },
        // header row
        ..header.map(h => [
          #text(
            font: sans, size: header-size, weight: "semibold",
            tracking: 0.10em, fill: brand-ink,
          )[#upper(h)]
        ]),
        // body cells
        ..body-cells.map(c => text(font: serif, size: body-size, fill: text-primary)[#c]),
      )
    ],
  )
}


// ---------- decision tree (Ch. 1.5) — real flowchart, not ASCII --------------

#let dt-node(body, kind: "step") = {
  let fill = if kind == "yes" { surface-subtle }
             else if kind == "stop" { rgb("#F4E6E8") }
             else if kind == "wait" { rgb("#F2EBDC") }
             else { surface-raised }
  let stroke = if kind == "yes" { 0.6pt + semantic-ok }
               else if kind == "stop" { 0.6pt + semantic-flag }
               else if kind == "wait" { 0.6pt + brand-gold }
               else { 0.6pt + brand-ink }
  block(
    width: 100%, breakable: false,
    fill: fill, stroke: stroke, radius: 2pt,
    inset: (x: 12pt, y: 9pt),
    [
      #set par(leading: 0.5em)
      #text(font: sans, size: 9.5pt, fill: text-primary)[#body]
    ],
  )
}

#let dt-arrow() = align(center)[
  #v(2pt)
  #text(font: sans, size: 11pt, fill: brand-ink)[\u{2193}]
  #v(2pt)
]

#let dt-leg(label, body, kind: "stop") = grid(
  columns: (28pt, 1fr),
  column-gutter: 8pt,
  align: (left + horizon, left + horizon),
  text(
    font: sans, size: 8pt, weight: "bold",
    tracking: 0.18em, fill: if kind == "stop" { semantic-flag } else { brand-gold },
  )[#upper(label)],
  block(
    width: 100%,
    fill: if kind == "stop" { rgb("#F4E6E8") } else { rgb("#F2EBDC") },
    stroke: 0.4pt + (if kind == "stop" { semantic-flag } else { brand-gold }),
    radius: 2pt,
    inset: (x: 10pt, y: 6pt),
    [
      #set par(leading: 0.5em)
      #text(font: sans, size: 9pt, fill: text-primary)[#body]
    ],
  ),
)

#let decision-tree-ch1() = block(
  width: 100%, breakable: true,
  above: 14pt, below: 14pt,
  inset: (x: 8pt, y: 10pt),
  fill: surface-page,
  stroke: 0.4pt + line-rule,
  [
    #microcaps(size: 8pt, fill: text-secondary)[Decision tree \u{00b7} should you tokenize?]
    #v(8pt)
    #stack(
      spacing: 6pt,
      dt-node(kind: "step")[
        *Q1.* Is the underlying asset already a security
        (or can it be wrapped as one)?
      ],
      dt-leg("no", "Stop. Tokenization will not help. You likely need a different structure first.",
             kind: "stop"),
      dt-arrow(),
      dt-node(kind: "step")[
        *Q2.* Will you have $\u{2265}$ 100 holders, *or* holders across $\u{2265}$ 3
        jurisdictions, *or* ongoing programmable cashflows
        (dividends, coupons, revenue share)?
      ],
      dt-leg("no", "Not yet. The operational gain is probably less than the build cost. Revisit when one of these conditions becomes true.",
             kind: "wait"),
      dt-arrow(),
      dt-node(kind: "step")[
        *Q3.* Can you fund a fully-loaded build budget of
        \$80k–\$300k for the first issuance, with \$20k–\$60k of recurring annual cost?
        _(Typical 2026 ranges; verify against current platform quotes.)_
      ],
      dt-leg("no", "Not yet. Either grow the deal until the math works, or use a turnkey platform with revenue-share pricing instead of a fixed build.",
             kind: "wait"),
      dt-arrow(),
      dt-node(kind: "step")[
        *Q4.* Do you have, or can you retain within 30 days,
        securities counsel licensed in every jurisdiction
        where you'll offer?
      ],
      dt-leg("no", "Stop. Get counsel first. The legal line item is the largest in your build budget for a reason.",
             kind: "stop"),
      dt-arrow(),
      dt-node(kind: "yes")[
        *Yes — proceed to Ch. 2 to identify the best structural fit, and Ch. 3 to pick your cheapest compliant path.*
      ],
    )
  ],
)


// =============================================================================
// PAGE SETUP
// =============================================================================

#set document(
  title: "How to Benefit from Tokenization — A Founder's Playbook for Real-World Asset Tokenization (US & UK)",
  author: "Gene Deyev",
  description: "Published by The RWA Brief — 2026 edition. rwa.consulting",
  keywords: ("tokenization", "RWA", "real-world assets", "Reg D", "FCA", "private credit", "CRE"),
)

#set page(
  paper: "us-letter",
  width: page-width,
  height: page-height,
  margin: (
    top: margin-top, bottom: margin-bot,
    inside: margin-inner, outside: margin-outer,
  ),
  fill: surface-page,
  binding: left,
  header: none,
  footer: none,
)

#set text(
  font: serif, size: 10.5pt, fill: text-primary,
  lang: "en", region: "GB",
  hyphenate: true,
)
#set par(
  justify: true, leading: 0.62em, first-line-indent: 14pt,
  spacing: 0.92em,
)

// First paragraph after a heading should not be indented
#show heading: it => {
  set par(first-line-indent: 0pt)
  it
}

// Headings
#show heading.where(level: 1): it => {
  let raw = plain-text(it.body)
  if raw.starts-with("Chapter ") {
    let info = parse-chapter-line(raw)
    chapter-page(chap-num: info.num, chap-title: info.title)
  } else if raw == "Front matter" {
    pagebreak(weak: true)
    block(
      width: 100%, inset: 0pt,
      [
        #v(0.6in)
        #microcaps(size: 9pt, fill: text-secondary)[Front matter]
        #v(6pt)
        #block(width: 1.2in, line(length: 100%, stroke: 1.2pt + brand-gold))
      ],
    )
  } else {
    pagebreak(weak: true)
    block(
      width: 100%, inset: 0pt,
      [
        #v(0.6in)
        #text(
          font: serif, size: 26pt, weight: "regular",
          tracking: -0.012em, fill: brand-ink,
        )[#it.body]
      ],
    )
  }
}

#show heading.where(level: 2): it => {
  block(
    above: 22pt, below: 8pt,
    [
      #set par(first-line-indent: 0pt)
      #text(
        font: serif, size: 17pt, weight: "regular",
        tracking: -0.008em, fill: brand-ink,
      )[#it.body]
    ],
  )
}

#show heading.where(level: 3): it => {
  block(
    above: 14pt, below: 4pt,
    [
      #set par(first-line-indent: 0pt)
      #text(
        font: serif, size: 12.5pt, weight: "bold",
        tracking: 0pt, fill: brand-ink,
      )[#it.body]
    ],
  )
}

// Justified body, hyphenation, slightly looser leading for serif reading
#show par: set par(justify: true)

// Lists
#set list(spacing: 7pt, marker: text(fill: brand-gold)[\u{25aa}])
#set enum(spacing: 7pt)

// Links — quiet underline, indigo
#show link: it => text(fill: brand-indigo, underline(offset: 1.5pt, stroke: 0.4pt + brand-indigo)[#it.body])

// Raw / inline code
#show raw.where(block: false): it => box(
  fill: surface-subtle,
  inset: (x: 3pt, y: 0pt),
  outset: (y: 1.5pt),
  radius: 1pt,
  text(font: mono, size: 9pt, fill: brand-ink)[#it.body],
)


// =============================================================================
// COVER (page 1) — Lane B title-page treatment, locked on MOM-35 rev 4.
// Replaces the v1 inline navy-ground cover. v1 is preserved on MOM-36 as
// shipped; v2 propagates the canonical brand cover lane.
// =============================================================================

#lane-b-front()


// =============================================================================
// HALF-TITLE (page 2 — left page; we let it fall naturally)
// =============================================================================

#page(
  margin: (top: 1.4in, bottom: margin-bot, inside: margin-inner, outside: margin-outer),
  header: none, footer: none,
  [
    #set par(justify: false, first-line-indent: 0pt, leading: 0.62em)
    #set text(hyphenate: false)
    #v(0.4in)
    #microcaps(size: 9pt, fill: text-secondary)[Published by The RWA Brief]
    #v(8pt)
    #block(width: 1in, line(length: 100%, stroke: 1pt + brand-gold))
    #v(20pt)
    #block(width: 100%,
      text(
        font: serif, size: 24pt, weight: "regular",
        tracking: -0.01em, fill: brand-ink,
      )[How to Benefit from Tokenization]
    )
    #v(4pt)
    #block(width: 100%,
      text(
        font: serif, size: 12pt, style: "italic", fill: text-secondary,
      )[A founder's playbook for real-world asset tokenization \u{2014} US & UK]
    )
  ],
)


// =============================================================================
// COPYRIGHT + DISCLAIMER (verso)
// =============================================================================

#page(
  margin: (top: margin-top, bottom: 0.6in, inside: margin-inner, outside: margin-outer),
  align(left)[
    #v(1fr)
    #set par(justify: false, first-line-indent: 0pt, leading: 0.65em)
    #text(font: sans, size: 9.5pt, fill: text-primary)[
      *How to Benefit from Tokenization* \u{2014} A Founder's Playbook for Real-World Asset Tokenization (US & UK), 2026 edition. \
      First publication, May 2026.
    ]
    #v(10pt)
    #text(font: sans, size: 9pt, fill: text-secondary)[
      © 2026 Gene Deyev. All rights reserved. Published by *The RWA Brief* (#link("https://rwa.consulting")[rwa.consulting]). Cover and interior typography by The RWA Brief design system. Set in Source Serif 4 (canonical), Inter, and JetBrains Mono — all under the SIL Open Font License — rendered on the build host using Charter / SF Pro Display / Menlo as system stand-ins where the OFL families are not installed.
    ]
    #v(10pt)
    #text(font: sans, size: 8.5pt, fill: text-muted)[
      No part of this publication may be reproduced, stored, or transmitted in any form or by any means, including photocopy, recording, or information storage and retrieval, without permission from the publisher, except for brief excerpts cited in book reviews. Bulk and educational licences: write to *info\@rwa.consulting*.
    ]
    #v(18pt)
    #microcaps(size: 8.5pt, fill: brand-ink, weight: "bold")[Disclaimer]
    #v(6pt)
    #text(font: sans, size: 9.5pt, fill: text-primary)[
      This book is general information, not legal, tax, or investment advice. It does not create a client relationship of any kind. Securities laws differ by jurisdiction, and your facts will differ from any example here. Engage qualified counsel in every jurisdiction where you intend to offer or distribute. Where this book describes a regulation, it describes the author's reading of public guidance as of the publication date; rules change, and your counsel's reading governs.
    ]
    #v(10pt)
    #text(font: sans, size: 8.5pt, fill: text-muted)[
      The author is the founder of Stobox, a tokenization platform discussed in Ch. 4. The platform comparison in §4.3 is written to be useful to the reader regardless of platform choice; Stobox is named as a disclosure, not an endorsement.
    ]
    #v(14pt)
    #microcaps(size: 7.5pt, fill: text-muted)[ISBN \u{00b7} pending \u{00b7} Issue MOM-52 \u{00b7} v2]
  ],
)


// =============================================================================
// TABLE OF CONTENTS
// =============================================================================

#page(
  header: none, footer: none,
  margin: (top: 0.85in, bottom: margin-bot, inside: margin-inner, outside: margin-outer),
  [
    #microcaps(size: 9pt, fill: text-secondary)[Contents]
    #v(6pt)
    #block(width: 1in, line(length: 100%, stroke: 1pt + brand-gold))
    #v(20pt)

    #set par(first-line-indent: 0pt, leading: 0.65em)

    // Custom outline rendering — dot leaders.
    #context {
      let entries = query(
        selector(heading).after(here())
      )

      // Pick the entries we want in the TOC: the front-matter marker, the
      // four chapters, and one major section heading per chapter.
      let kept = ()
      for it in entries {
        let lvl = it.level
        let txt = plain-text(it.body)
        let show-h1 = lvl == 1
        // Major sections: top-of-chapter §X.1 … §X.5/§X.7
        let show-h2 = lvl == 2 and (
          txt.starts-with("1.5 ") or txt.starts-with("1.6 ")
            or txt.starts-with("2.6 ") or txt.starts-with("2.7 ")
            or txt.starts-with("3.1 ") or txt.starts-with("3.2 ") or txt.starts-with("3.3 ")
            or txt.starts-with("4.1 ") or txt.starts-with("4.3 ") or txt.starts-with("4.4 ")
            or txt == "About the author"
        )
        if not (show-h1 or show-h2) { continue }
        kept.push(it)
      }

      set par(first-line-indent: 0pt, justify: false, leading: 0.5em)

      let dots = box(width: 1fr,
        repeat(text(font: serif, size: 8.5pt, fill: line-rule)[.\u{00a0}\u{00a0}]),
      )

      for it in kept {
        let lvl = it.level
        let txt = plain-text(it.body)
        let pg = counter(page).at(it.location()).first()
        if lvl == 1 {
          v(12pt)
          grid(
            columns: (1fr, auto),
            column-gutter: 8pt,
            align: (left + horizon, right + horizon),
            text(font: serif, size: 12pt, weight: "bold", fill: brand-ink, hyphenate: false)[#it.body],
            text(font: mono, size: 10pt, fill: text-secondary)[#pg],
          )
          v(-4pt)
          line(length: 30pt, stroke: 0.6pt + brand-gold)
        } else {
          v(2pt)
          // Use a single line layout: indent + title + dot leader + page.
          block(width: 100%,
            box(width: 100%)[
              #h(14pt)
              #text(font: serif, size: 10pt, fill: text-primary, hyphenate: false)[#it.body]
              #h(8pt)
              #dots
              #h(8pt)
              #text(font: mono, size: 9.5pt, fill: text-secondary)[#pg]
            ]
          )
        }
      }
    }
  ],
)


// =============================================================================
// RUNNING HEADS + FOLIOS — turn on after TOC
// =============================================================================

#set page(
  header: context {
    let pg = counter(page).get().first()
    let is-even = calc.even(pg)
    // Don't render header on chapter-opener pages: a heading at level 1 is on the page.
    let on-this-page = query(<chapter-marker>).filter(m => m.location().page() == pg)
    if on-this-page.len() > 0 [
      // suppress
    ] else [
      #set text(font: sans, size: 8pt, fill: text-muted)
      #if is-even {
        // verso — book title
        grid(
          columns: (auto, 1fr),
          column-gutter: 12pt,
          microcaps(size: 7.5pt, fill: text-muted)[How to Benefit from Tokenization],
          line(length: 100%, stroke: 0.4pt + line-rule),
        )
      } else {
        // recto — chapter title (look up nearest preceding chapter heading)
        let chap-headings = query(selector(heading.where(level: 1)).before(here()))
        let chap-text = if chap-headings.len() > 0 { plain-text(chap-headings.last().body) } else { "" }
        let parts = chap-text.split("—")
        let label = if parts.len() > 1 { parts.slice(1).join("—").trim() } else { chap-text }
        grid(
          columns: (1fr, auto),
          column-gutter: 12pt,
          line(length: 100%, stroke: 0.4pt + line-rule),
          microcaps(size: 7.5pt, fill: text-muted)[#label],
        )
      }
    ]
  },
  footer: context {
    let pg = counter(page).get().first()
    let is-even = calc.even(pg)
    set text(font: sans, size: 9pt, fill: text-muted, features: ("tnum",))
    if is-even {
      align(left)[#text(font: mono, size: 9pt)[#pg]]
    } else {
      align(right)[#text(font: mono, size: 9pt)[#pg]]
    }
  },
)

// reset folio counter to 1 at the start of front matter
#counter(page).update(1)


// =============================================================================
// BODY (front matter + Chapters 1-4) — generated content
// =============================================================================

#eval(read("book-body.typ"), mode: "markup", scope: (
  serif: serif, sans: sans, mono: mono,
  brand-ink: brand-ink, brand-indigo: brand-indigo, brand-gold: brand-gold,
  text-primary: text-primary, text-secondary: text-secondary, text-muted: text-muted,
  surface-page: surface-page, surface-subtle: surface-subtle, surface-raised: surface-raised,
  line-rule: line-rule, line-hairline: line-hairline, line-subtle: line-subtle,
  semantic-flag: semantic-flag, semantic-ok: semantic-ok,
  microcaps: microcaps, kicker: kicker, hairline: hairline,
  section-rule: section-rule,
  pull-quote: pull-quote, note-box: note-box, epigraph: epigraph,
  chapter-summary: chapter-summary,
  book-table: book-table,
  decision-tree-ch1: decision-tree-ch1,
))


// =============================================================================
// END NOTE + BACK MATTER
// =============================================================================

#pagebreak(weak: true)
#block(
  width: 100%, inset: 0pt,
  [
    #v(0.5in)
    #microcaps(size: 9pt, fill: text-secondary)[End note]
    #v(6pt)
    #block(width: 1.2in, line(length: 100%, stroke: 1.2pt + brand-gold))
    #v(20pt)
    #text(
      font: serif, size: 22pt, weight: "regular",
      tracking: -0.01em, fill: brand-ink,
    )[End of chapters 1\u{2013}4]
    #v(14pt)
    #set par(first-line-indent: 0pt, leading: 0.6em)
    #text(font: serif, size: 11pt, fill: text-primary)[
      Chapters 5\u{2013}9 \u{2014} distribution and liquidity, economics with three worked examples (\$5M deal, \$20M syndicate, £30M UK SME equity), the 90-day execution plan, the ten mistakes founders keep making, and the templates and checklists \u{2014} are scoped under separate issues and ship in a follow-on edition. Buyers of v1 receive the v2 update at no charge within twelve months of purchase.
    ]
    #v(10pt)
    #text(font: serif, size: 11pt, fill: text-primary)[
      If a citation in this edition has gone stale by the time you read it, write to *info\@rwa.consulting* and we will update it in the next revision. Tokenization regulation moves quickly. The citations are your starting point, not your finish line.
    ]
    #v(14pt)
    #pull-quote(attr: [Gene Deyev \u{00b7} 2026 edition])[
      The token is a wrapper. The wrapper does not pay rent. Make the call on the asset.
    ]
  ],
)


// ---------- Citations & sources ----------------------------------------------

#pagebreak(weak: true)
#block(
  width: 100%, inset: 0pt,
  [
    #v(0.5in)
    #microcaps(size: 9pt, fill: text-secondary)[Sources & citations]
    #v(6pt)
    #block(width: 1.2in, line(length: 100%, stroke: 1.2pt + brand-gold))
    #v(16pt)
    #text(
      font: serif, size: 22pt, weight: "regular",
      tracking: -0.01em, fill: brand-ink,
    )[Primary sources]
    #v(10pt)
    #set par(first-line-indent: 0pt, leading: 0.55em, justify: false)
    #text(font: sans, size: 9.5pt, fill: text-secondary)[
      All claims and references in chapters 1\u{2013}4 are linked inline to a primary source. The list below is the consolidated reference set, grouped by jurisdiction. URLs were live at publication date (May 2026); verify against the regulator's current handbook at the time of your offering.
    ]
    #v(14pt)

    #microcaps(size: 8.5pt, fill: brand-ink, weight: "bold")[United States]
    #v(6pt)
    #set par(first-line-indent: 0pt, leading: 0.55em)
    #set list(spacing: 5pt, marker: text(fill: brand-gold)[\u{25aa}])
    - SEC, *Regulation D \u{2014} Rules Governing the Limited Offer and Sale of Securities Without Registration* \u{2014} #link("https://www.sec.gov/resources-small-businesses/exempt-offerings/regulation-d-offerings")[sec.gov]
    - SEC, *Rule 506(c) general solicitation guidance* \u{2014} #link("https://www.sec.gov/resources-small-businesses/exempt-offerings/general-solicitation-rule-506c")[sec.gov]
    - SEC, *Accredited Investor Definition (Rule 501)* \u{2014} #link("https://www.sec.gov/resources-small-businesses/small-business-compliance-guides/amendments-accredited-investor-definition")[sec.gov]
    - SEC, *Regulation A+ overview* \u{2014} #link("https://www.sec.gov/resources-small-businesses/exempt-offerings/regulation")[sec.gov]
    - SEC, *Regulation Crowdfunding* \u{2014} #link("https://www.sec.gov/resources-small-businesses/exempt-offerings/regulation-crowdfunding")[sec.gov]
    - 17 CFR § 230.903 (Reg S) \u{2014} #link("https://www.law.cornell.edu/cfr/text/17/230.903")[law.cornell.edu]
    - *SEC v. W. J. Howey Co.*, 328 U.S. 293 (1946) \u{2014} #link("https://supreme.justia.com/cases/federal/us/328/293/")[justia]

    #v(12pt)
    #microcaps(size: 8.5pt, fill: brand-ink, weight: "bold")[United Kingdom]
    #v(6pt)
    #set list(spacing: 5pt, marker: text(fill: brand-gold)[\u{25aa}])
    - *Financial Services and Markets Act 2000 (Regulated Activities) Order 2001* (SI 2001/544) \u{2014} #link("https://www.legislation.gov.uk/uksi/2001/544/contents")[legislation.gov.uk]
    - *Financial Promotion Order* (SI 2005/1529) \u{2014} #link("https://www.legislation.gov.uk/uksi/2005/1529/contents")[legislation.gov.uk]
    - *Public Offers and Admissions to Trading Regulations 2024* \u{2014} #link("https://www.legislation.gov.uk/uksi/2024/105/contents")[legislation.gov.uk]
    - FCA, *PS25/9 \u{2014} New rules: public offers and admissions to trading regime* \u{2014} #link("https://www.fca.org.uk/publications/policy-statements/ps25-9-new-rules-public-offers-admissions-trading-regime")[fca.org.uk]
    - FCA, *PS25/10 \u{2014} Final rules: public offer platforms* \u{2014} #link("https://www.fca.org.uk/publications/policy-statements/ps25-10-final-rules-public-offer-platforms")[fca.org.uk]
    - FCA, *PS23/6 \u{2014} Financial promotion rules for cryptoassets (8 October 2023)* \u{2014} #link("https://www.fca.org.uk/publications/policy-statements/ps23-6-financial-promotion-rules-cryptoassets")[fca.org.uk]
    - FCA, *Cryptoassets / fund tokenisation* \u{2014} #link("https://www.fca.org.uk/firms/cryptoassets-our-work/fund-tokenisation")[fca.org.uk]
    - FCA, *CP25/28 \u{2014} Progressing fund tokenisation (Oct 2025)* \u{2014} #link("https://www.fca.org.uk/publications/consultation-papers/cp25-28-progressing-fund-tokenisation")[fca.org.uk]
    - Investment Association, *UK Fund Tokenisation \u{2014} A Blueprint for Implementation* (Nov 2023) \u{2014} #link("https://www.theia.org/sites/default/files/2023-11/UK%20Fund%20Tokenisation%20-%20A%20Blueprint%20for%20Implementation.pdf")[theia.org]
    - Investment Association, *Further Fund Tokenisation \u{2014} Achieving IF3 Through Collaboration* (Mar 2024) \u{2014} #link("https://www.theia.org/sites/default/files/2024-03/Further%20Fund%20Tokenisation%20-%20Achieving%20IF3%20Through%20Collaboration%20%20Mar24.pdf")[theia.org]
    - *Financial Services and Markets Act 2023 (Digital Securities Sandbox) Regulations 2023* \u{2014} #link("https://www.legislation.gov.uk/uksi/2023/1398/contents")[legislation.gov.uk]
    - Bank of England, *Digital Securities Sandbox* \u{2014} #link("https://www.bankofengland.co.uk/financial-stability/digital-securities-sandbox")[bankofengland.co.uk]
    - Bank of England, *RTGS renewal & synchronisation* \u{2014} #link("https://www.bankofengland.co.uk/payment-and-settlement/synchronisation")[bankofengland.co.uk]
    - FCA, *Consumer Duty* \u{2014} #link("https://www.fca.org.uk/firms/consumer-duty")[fca.org.uk]

    #v(12pt)
    #microcaps(size: 8.5pt, fill: brand-ink, weight: "bold")[Platforms (descriptions reflect public materials at publication)]
    #v(6pt)
    #set list(spacing: 5pt, marker: text(fill: brand-gold)[\u{25aa}])
    - Securitize \u{2014} #link("https://securitize.io")[securitize.io]
    - Stobox \u{2014} #link("https://www.stobox.io")[stobox.io] _(author disclosure: Gene Deyev is co-founder and CEO of Stobox)_
    - Tokeny \u{2014} #link("https://tokeny.com")[tokeny.com]
    - Polymesh / Polymath \u{2014} #link("https://polymesh.network")[polymesh.network]
    - INX \u{2014} #link("https://inx.co")[inx.co]
    - Backed \u{2014} #link("https://backed.fi")[backed.fi]
    - Ondo Finance \u{2014} #link("https://ondo.finance")[ondo.finance]
  ],
)


// ---------- colophon ---------------------------------------------------------

#pagebreak(weak: true)
#block(
  width: 100%, inset: 0pt,
  [
    #v(1.4in)
    #align(center)[
      #microcaps(size: 9pt, fill: text-secondary)[Colophon]
      #v(8pt)
      #block(width: 1in, line(length: 100%, stroke: 1pt + brand-gold))
      #v(20pt)
      #text(
        font: serif, size: 14pt, style: "italic",
        fill: brand-ink, tracking: -0.005em,
      )[Where real-world assets meet on-chain markets.]
      #v(20pt)
      #set par(first-line-indent: 0pt, leading: 0.62em, justify: false)
      #block(width: 80%)[
        #text(font: serif, size: 11pt, fill: text-primary)[
          *How to Benefit from Tokenization* (v2, 2026 edition) is set in Source Serif 4 (display & body), Inter (UI & captions), and JetBrains Mono (tabular figures and code) \u{2014} all under the SIL Open Font License. Primary navy is *brand.ink* \#0B2545; editorial accent is *brand.gold* \#8B6A22 (antique gold, AA on paper at body sizes). Page surface is the warm *surface.page* \#FAFAF7. Page geometry: 6 \u{00d7} 9 inches, 0.875" inner gutter, 0.625" outer.
        ]
        #v(8pt)
        #text(font: sans, size: 9pt, fill: text-secondary)[
          Typeset in Typst from a single deterministic source. Visual identity v0 board-accepted on 2026-05-09 (issue MOM-35). Cover lane: Lane B \u{2014} cap-stack diagrammatic motif, board-accepted on 2026-05-09 (MOM-35 rev 4). v2 propagation tracked under issue MOM-52. Body source: book-draft rev 7 (issue MOM-1).
        ]
      ]
      #v(40pt)
      #microcaps(size: 8pt, fill: text-muted)[The RWA Brief \u{00b7} rwa.consulting \u{00b7} 2026]
    ]
  ],
)

// Lane B front cover — single-page module for embedding in book.typ.
// Reproduces the canonical Lane B title-page layout from cover-lane-b.typ verbatim
// (front-cover page only — spine and back-cover are scoped to the print cover
// deliverable, not the interior).
//
// Source-of-truth layout: MOM-35 attachment cover-lane-b.typ (board-accepted rev 4).
// Tokens: MOM-35 attachment _common.typ.

#import "_common.typ": *

#let cap-rung(w, label, accent: false) = box(width: 100%, [
  #set align(center)
  #stack(dir: ltr, spacing: 5mm,
    rect(
      width: w, height: 5mm,
      stroke: 0.5pt + (if accent { gold } else { line-on-ink }),
      fill: if accent { gold.transparentize(82%) } else { none },
      radius: 0pt,
    ),
    align(left + horizon, box(height: 5mm, align(horizon, text(
      font: sans, size: 6.4pt, tracking: 0.28em,
      fill: if accent { gold } else { text-on-ink },
      weight: "semibold", upper(label)
    )))),
  )
])

#let lane-b-front() = page(
  width: trim-w, height: trim-h,
  margin: (x: 12mm, y: 14mm),
  fill: ink,
  header: none, footer: none,
  {
    set text(font: sans, fill: text-on-ink, size: 9pt)
    set par(leading: 0.55em, justify: false, first-line-indent: 0pt)

    wordmark-small()
    v(3.5mm)
    hairline()

    v(8mm)

    align(center, block(width: 100%, [
      #set par(leading: 0.18em)
      #text(font: serif, size: 38pt, weight: "regular", fill: text-on-ink, tracking: -0.015em)[
        How to\
        Benefit from\
        Tokenization
      ]
    ]))

    v(6mm)

    align(center, block(width: 84%, [
      #set par(leading: 0.42em)
      #text(font: serif, size: 11pt, style: "italic", fill: text-on-ink-2)[
        A Founder's Playbook for Real-World Asset Tokenization — US & UK
      ]
    ]))

    v(11mm)

    align(center, block(width: 100%, [
      #grid(
        columns: (1fr, auto, 1fr),
        column-gutter: 4mm,
        align: (right+horizon, center+horizon, left+horizon),
        line(length: 28mm, stroke: 0.4pt + line-on-ink),
        microcaps("Capital stack of an issuer", fill: text-on-ink-2, size: 6pt, tracking: 0.3em),
        line(length: 28mm, stroke: 0.4pt + line-on-ink),
      )
      #v(4mm)

      #stack(spacing: 2.5mm,
        cap-rung(96mm, "Senior debt"),
        cap-rung(82mm, "Mezzanine"),
        cap-rung(68mm, "Preferred equity"),
        cap-rung(56mm, "Common equity"),
        cap-rung(40mm, "Token issuance", accent: true),
      )

      #v(3mm)
      #line(length: 110mm, stroke: 0.4pt + line-on-ink)
      #v(2mm)
      #text(font: sans, size: 6pt, fill: text-on-ink-2, tracking: 0.16em, style: "italic")[
        Token issuance is one tranche, structured under existing securities law.
      ]
    ]))

    v(1fr)

    author-block()

    v(3mm)

    align(center, microcaps("2026 · The RWA Brief · rwa.consulting", fill: text-on-ink-2, size: 6pt, tracking: 0.28em))
  }
)

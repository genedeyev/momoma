// The RWA Brief — Visual Identity v0
// Mood-board (one page, A4)
// Typeset in Typst. Render: typst compile mood-board.typ mood-board.pdf

// ---------- tokens (mirrors tokens.json) ----------
#let ink            = rgb("#0B2545")  // brand.ink — primary navy
#let indigo         = rgb("#13315C")  // brand.indigo — alt mark / hover
#let gold           = rgb("#8B6A22")  // brand.gold — antique gold, AA on paper (4.80:1)
#let text-primary   = rgb("#0F172A")
#let text-secondary = rgb("#475569")
#let text-muted     = rgb("#64748B")
#let surface-page   = rgb("#FAFAF7")  // warm paper
#let surface-subtle = rgb("#F1EFE7")  // warm pull-quote bg
#let line-rule      = rgb("#C9C3B2")  // warm divider
#let line-hairline  = rgb("#1F2A44")  // dark editorial hairline
#let semantic-flag  = rgb("#8C2F39")  // burgundy — needs-verify
#let semantic-ok    = rgb("#2F6B4F")  // sober green — decided

// Canonical brand fonts: Source Serif 4 / Inter / JetBrains Mono (all SIL OFL).
// Rendered here in macOS system stand-ins (New York / SF Pro Display / Menlo)
// because the OFL families are not installed on the build host.
#let serif  = ("New York", "Charter", "Times New Roman", "Times")
#let sans   = ("SF Pro Display", "Helvetica Neue", "Helvetica", "Arial")
#let mono   = ("Menlo", "Courier New", "Courier")

// ---------- page setup ----------
#set page(
  paper: "a4",
  margin: (x: 11mm, y: 9mm),
  fill: surface-page,
)
#set text(font: sans, size: 7.5pt, fill: text-primary)
#set par(leading: 0.5em)

// helpers
#let microcaps(body) = text(
  font: sans, size: 6.5pt, weight: "semibold",
  tracking: 0.18em, fill: text-secondary, upper(body)
)
#let hairline(stroke-color: line-hairline) = line(length: 100%, stroke: 0.4pt + stroke-color)
#let label(body) = text(
  font: sans, size: 6pt, weight: "semibold",
  tracking: 0.16em, fill: text-muted, upper(body)
)
#let card(body) = block(
  width: 100%, inset: (x: 6mm, y: 5mm),
  stroke: 0.3pt + line-rule, radius: 0pt, fill: white, body
)

// ---------- running head ----------
#grid(
  columns: (1fr, auto),
  align: (left, right),
  microcaps[The RWA Brief — Visual Identity v0],
  microcaps[Designer · 2026-05-09 · for board review (MOM-35)],
)
#v(1.5mm)
#hairline()
#v(2mm)

// ---------- hero / primary wordmark ----------
#block(
  width: 100%, inset: (x: 0pt, y: 0pt),
  [
    #text(font: serif, size: 30pt, weight: "regular",
      tracking: -0.01em, fill: ink)[The RWA Brief]
    #v(-1.5mm)
    #grid(
      columns: (auto, 1fr),
      column-gutter: 6mm,
      align: (left+horizon, left+horizon),
      [
        #text(font: serif, size: 9pt, style: "italic",
          fill: text-secondary)[Where real-world assets meet on-chain markets.]
      ],
      [
        #align(right)[
          #text(font: sans, size: 7pt, weight: "medium",
            tracking: 0.22em, fill: text-secondary)[RWA.CONSULTING]
        ]
      ],
    )
  ],
)
#v(2mm)
#hairline(stroke-color: line-rule)
#v(2.5mm)

// ---------- two-column body ----------
#grid(
  columns: (1fr, 1fr),
  column-gutter: 6mm,
  row-gutter: 3.5mm,

  // ===== WORDMARK OPTIONS =====
  [
    #label[01 · Wordmark — three options]
    #v(2mm)
    #stack(spacing: 3mm,
      // Option A — Editorial classic
      [
        #grid(columns: (auto, 1fr), column-gutter: 3mm,
          align: (left+horizon, left+horizon),
          [#text(font: sans, size: 6pt, weight: "bold", fill: gold)[A]],
          [
            #text(font: serif, size: 19pt, weight: "regular",
              tracking: -0.005em, fill: ink)[The RWA Brief]
            #v(-1.5mm)
            #text(font: sans, size: 6pt, weight: "medium",
              tracking: 0.22em, fill: text-muted)[RWA.CONSULTING]
          ],
        )
        #v(0.5mm)
        #text(font: sans, size: 6.2pt, fill: text-secondary)[
          Editorial classic. Serif display + all-cap sans URL. Masthead, book title page, web hero.
        ]
      ],
      hairline(stroke-color: line-rule),
      // Option B — Stacked masthead
      [
        #grid(columns: (auto, 1fr), column-gutter: 3mm,
          align: (left+horizon, left+horizon),
          [#text(font: sans, size: 6pt, weight: "bold", fill: gold)[B]],
          [
            #text(font: sans, size: 6.5pt, weight: "semibold",
              tracking: 0.32em, fill: text-muted)[T H E]
            #v(-1mm)
            #text(font: serif, size: 22pt, weight: "bold",
              tracking: -0.01em, fill: ink)[RWA Brief]
          ],
        )
        #v(0.5mm)
        #text(font: sans, size: 6.2pt, fill: text-secondary)[
          Stacked masthead. Digest issue header; "THE" as kicker, "RWA Brief" anchors the issue.
        ]
      ],
      hairline(stroke-color: line-rule),
      // Option C — Compact monoline
      [
        #grid(columns: (auto, 1fr), column-gutter: 3mm,
          align: (left+horizon, left+horizon),
          [#text(font: sans, size: 6pt, weight: "bold", fill: gold)[C]],
          [
            #text(font: sans, size: 17pt, weight: "semibold",
              tracking: -0.02em, fill: ink)[RWA Brief.]
          ],
        )
        #v(0.5mm)
        #text(font: sans, size: 6.2pt, fill: text-secondary)[
          Compact monoline. Sans-only with terminal period. Favicon, app icon, social, footer.
        ]
      ],
    )
  ],

  // ===== TYPE PAIRING =====
  [
    #label[02 · Type pairing]
    #v(2mm)
    // Display sample
    #text(font: serif, size: 16pt, weight: "regular",
      tracking: -0.005em, fill: ink)[
      Tokenization makes settlement programmable.
    ]
    #v(0.5mm)
    #text(font: serif, size: 8pt, style: "italic",
      fill: text-secondary)[Source Serif 4 — display, 16 / 19pt, regular & italic]
    #v(2mm)
    // Body sample
    #par(justify: true, leading: 0.6em)[
      #text(font: sans, size: 7.5pt, fill: text-primary)[
        BlackRock's BUIDL crossed \$1.0bn in AUM within 90 days of launch — a reference issuer most CFOs already know. The question for treasury teams is no longer #emph[whether] tokenized money-market exposure belongs on the balance sheet, but #emph[which custodian, which chain, and which redemption window] survives an FOMC surprise.
      ]
    ]
    #v(0.5mm)
    #text(font: sans, size: 6.2pt, fill: text-secondary)[
      Inter — body, 7.5 / 11pt at this scale (8.5 / 13pt at production). Justified, hyphenated.
    ]
    #v(2mm)
    // Tabular numerals
    #block(width: 100%, fill: surface-subtle, inset: 2.5mm,
      [
        #grid(columns: (1fr, auto, auto, auto),
          column-gutter: 4mm, row-gutter: 1.2mm,
          align: (left, right, right, right),
          text(font: sans, size: 6.5pt, weight: "semibold",
            tracking: 0.1em, fill: text-muted, upper("Issuer")),
          text(font: sans, size: 6.5pt, weight: "semibold",
            tracking: 0.1em, fill: text-muted, upper("AUM")),
          text(font: sans, size: 6.5pt, weight: "semibold",
            tracking: 0.1em, fill: text-muted, upper("APY")),
          text(font: sans, size: 6.5pt, weight: "semibold",
            tracking: 0.1em, fill: text-muted, upper("Δ 30d")),

          text(font: serif, size: 8pt)[BlackRock — BUIDL],
          text(font: mono, size: 7.5pt, features: ("tnum", "lnum"))[\$1,042.0M],
          text(font: mono, size: 7.5pt, features: ("tnum", "lnum"))[5.21%],
          text(font: mono, size: 7.5pt, features: ("tnum", "lnum"), fill: semantic-ok)[+12.4%],

          text(font: serif, size: 8pt)[Franklin — FOBXX],
          text(font: mono, size: 7.5pt, features: ("tnum", "lnum"))[\$423.7M],
          text(font: mono, size: 7.5pt, features: ("tnum", "lnum"))[5.18%],
          text(font: mono, size: 7.5pt, features: ("tnum", "lnum"), fill: text-secondary)[+2.1%],

          text(font: serif, size: 8pt)[Ondo — USDY],
          text(font: mono, size: 7.5pt, features: ("tnum", "lnum"))[\$612.4M],
          text(font: mono, size: 7.5pt, features: ("tnum", "lnum"))[5.05%],
          text(font: mono, size: 7.5pt, features: ("tnum", "lnum"), fill: semantic-flag)[−0.8%],
        )
        #v(1mm)
        #text(font: sans, size: 5.8pt, fill: text-muted)[
          JetBrains Mono — tabular lining figures. Columns align on the decimal; signed deltas keyed by colour, not glyph weight.
        ]
      ]
    )
  ],

  // ===== COLOR PALETTE =====
  grid.cell(colspan: 2,
    [
      #label[03 · Palette — semantic, regulator-aware]
      #v(2mm)
      #grid(
        columns: (1fr, 1fr, 1fr, 1fr, 1fr, 1fr),
        column-gutter: 3mm, row-gutter: 1mm,
        // row 1 — chips
        block(height: 10mm, fill: ink, width: 100%),
        block(height: 10mm, fill: indigo, width: 100%),
        block(height: 10mm, fill: gold, width: 100%),
        block(height: 10mm, fill: surface-subtle, width: 100%,
          stroke: 0.3pt + line-rule),
        block(height: 10mm, fill: semantic-flag, width: 100%),
        block(height: 10mm, fill: semantic-ok, width: 100%),
        // row 2 — names
        text(font: sans, size: 6.5pt, weight: "semibold")[brand.ink],
        text(font: sans, size: 6.5pt, weight: "semibold")[brand.indigo],
        text(font: sans, size: 6.5pt, weight: "semibold")[brand.gold],
        text(font: sans, size: 6.5pt, weight: "semibold")[surface.subtle],
        text(font: sans, size: 6.5pt, weight: "semibold")[semantic.flag],
        text(font: sans, size: 6.5pt, weight: "semibold")[semantic.ok],
        // row 3 — hex (mono)
        text(font: mono, size: 6.5pt, fill: text-secondary)[\#0B2545],
        text(font: mono, size: 6.5pt, fill: text-secondary)[\#13315C],
        text(font: mono, size: 6.5pt, fill: text-secondary)[\#8B6A22],
        text(font: mono, size: 6.5pt, fill: text-secondary)[\#F1EFE7],
        text(font: mono, size: 6.5pt, fill: text-secondary)[\#8C2F39],
        text(font: mono, size: 6.5pt, fill: text-secondary)[\#2F6B4F],
        // row 4 — role
        text(font: sans, size: 6pt, fill: text-muted)[masthead, headlines],
        text(font: sans, size: 6pt, fill: text-muted)[hover, secondary],
        text(font: sans, size: 6pt, fill: text-muted)[pull-quotes, drops],
        text(font: sans, size: 6pt, fill: text-muted)[quote bg, panels],
        text(font: sans, size: 6pt, fill: text-muted)[needs-verify, alert],
        text(font: sans, size: 6pt, fill: text-muted)[decided, positive],
      )
      #v(1.5mm)
      // contrast strip
      #grid(
        columns: (1fr, 1fr, 1fr, 1fr),
        column-gutter: 2.5mm,
        block(width: 100%, fill: surface-page, inset: 2mm,
          stroke: 0.3pt + line-rule)[
          #text(font: sans, size: 6.5pt, fill: ink, weight: "semibold")[ink on paper]
          #linebreak()
          #text(font: mono, size: 5.5pt, fill: text-muted)[14.71 : 1 — AAA]
        ],
        block(width: 100%, fill: surface-page, inset: 2mm,
          stroke: 0.3pt + line-rule)[
          #text(font: sans, size: 6.5pt, fill: text-secondary, weight: "semibold")[secondary on paper]
          #linebreak()
          #text(font: mono, size: 5.5pt, fill: text-muted)[7.25 : 1 — AAA]
        ],
        block(width: 100%, fill: ink, inset: 2mm)[
          #text(font: sans, size: 6.5pt, fill: surface-page, weight: "semibold")[paper on ink]
          #linebreak()
          #text(font: mono, size: 5.5pt, fill: rgb("#C9C3B2"))[14.71 : 1 — AAA]
        ],
        block(width: 100%, fill: surface-page, inset: 2mm,
          stroke: 0.3pt + line-rule)[
          #text(font: sans, size: 6.5pt, fill: gold, weight: "semibold")[gold on paper]
          #linebreak()
          #text(font: mono, size: 5.5pt, fill: text-muted)[4.80 : 1 — AA]
        ],
      )
      #v(0.8mm)
      #text(font: sans, size: 5.8pt, fill: text-muted)[
        Computed (not estimated) WCAG 2.1 relative-luminance ratios against #text(font: mono, size: 5.8pt)[surface.page \#FAFAF7]. Gold passes AA on paper at body sizes; on #text(font: mono, size: 5.8pt)[surface.subtle] it's 4.36 : 1 — reserve gold-on-subtle for ≥18pt regular or ≥14pt bold.
      ]
    ]
  ),

  // ===== PULL QUOTE TREATMENT =====
  [
    #label[04 · Pull-quote treatment]
    #v(2mm)
    #block(width: 100%, fill: surface-subtle, inset: (x: 4mm, y: 3mm),
      stroke: (left: 1.6pt + gold))[
      #text(font: serif, size: 11pt, style: "italic",
        fill: ink, tracking: -0.005em)[
        "If the redemption window doesn't survive an FOMC surprise, you're not holding a money-market fund — you're holding a story."
      ]
      #v(1mm)
      #text(font: sans, size: 6pt, weight: "semibold",
        tracking: 0.16em, fill: text-muted, upper("— treasurer, US insurer · interview, March 2026"))
    ]
  ],

  // ===== SECTION DIVIDER =====
  [
    #label[05 · Section divider]
    #v(2mm)
    #grid(columns: (auto, 1fr, auto), column-gutter: 3mm,
      align: (left+horizon, center+horizon, right+horizon),
      text(font: sans, size: 6.5pt, weight: "semibold",
        tracking: 0.22em, fill: text-secondary)[CHAPTER 03],
      line(length: 100%, stroke: 0.4pt + line-hairline),
      text(font: serif, size: 8.5pt, style: "italic", fill: ink)[Custody],
    )
    #v(2mm)
    #text(font: serif, size: 12pt, weight: "regular",
      tracking: -0.005em, fill: ink)[Where the asset actually sits.]
    #v(0.5mm)
    #text(font: sans, size: 6.2pt, fill: text-muted)[
      Hairline + ALL-CAPS kicker + italic right-anchor. Between digest sections and book chapters. Never decorative; always navigational.
    ]
  ],

  // ===== PAGE GRID =====
  grid.cell(colspan: 2,
    [
      #label[06 · Page grid — 12 columns, baseline 4pt]
      #v(1.5mm)
      #block(width: 100%, height: 22mm, stroke: 0.3pt + line-rule,
        inset: 0pt,
        [
          #place(top + left, dx: 0pt, dy: 0pt,
            grid(
              columns: (1fr,)*12,
              column-gutter: 1.5mm,
              ..range(12).map(i =>
                block(width: 100%, height: 22mm,
                  fill: rgb(160, 122, 44, 18))
              )
            )
          )
          // sample type set on grid
          #place(top + left, dx: 3mm, dy: 2mm,
            text(font: sans, size: 5.5pt, weight: "semibold",
              tracking: 0.18em, fill: text-muted)[TREASURY · ISSUE 02])
          #place(top + left, dx: 3mm, dy: 5mm,
            text(font: serif, size: 13pt, weight: "regular",
              fill: ink)[Why BUIDL ate three quarters of the new issuance])
          #place(top + left, dx: 3mm, dy: 14mm,
            box(width: 110mm,
              text(font: sans, size: 6.2pt, fill: text-primary)[
                Headline spans cols 1–8. Deck cols 1–6. Body cols 1–7 with marginalia / pull-quote in 9–12. Tabular figures align to the 4pt baseline.
              ]
            )
          )
        ]
      )
    ]
  ),
)

// ---------- footer ----------
#v(1fr)
#hairline(stroke-color: line-rule)
#v(1.5mm)
#grid(columns: (1fr, auto), align: (left+horizon, right+horizon),
  text(font: serif, size: 7pt, style: "italic", fill: text-secondary)[
    Where real-world assets meet on-chain markets. · Rendered in New York / SF Pro Display / Menlo as system stand-ins; canonical brand fonts are Source Serif 4, Inter, JetBrains Mono (all SIL OFL).
  ],
  text(font: sans, size: 5.8pt, weight: "semibold",
    tracking: 0.22em, fill: text-muted)[ · RWA.CONSULTING · v0 · BOARD REVIEW],
)

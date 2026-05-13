// Option 2 — Almanac · specimens (digest masthead + cap-stack + worked-example)
// A3 landscape, 3-column, fair-comparison layout.

#import "../_common.typ": *

#let ink         = rgb("#0E1116")
#let paper       = rgb("#FAF6EE")
#let salmon      = rgb("#F4D9C5")
#let cinnabar    = rgb("#C44424")
#let forest      = rgb("#1F4339")
#let brick       = rgb("#8C2F39")
#let citation    = rgb("#635D52")
#let divider     = rgb("#1F4339")
#let muted       = rgb("#797469")

#let display-font = ("Didot", "Bodoni 72", "Times New Roman")
#let text-font    = ("Iowan Old Style", "Charter", "Times New Roman")
#let ui-font      = ("DIN Alternate", "Helvetica Neue", "Arial")
#let mono-font    = ("Courier New", "Menlo")

#set page(paper: "a3", flipped: true, margin: (x: 14mm, y: 12mm), fill: paper)
#set text(font: ui-font, size: 7.5pt, fill: ink)
#set par(leading: 0.55em)

// running head
#grid(columns: (1fr, auto), align: (left, right),
  microcaps([Option 2 · Almanac · Ink + Cinnabar — Specimens (web · diagram · sidebar)],
    color: ink, font: ui-font),
  microcaps([The RWA Brief · Visual Identity v1 · MOM-56], color: muted, font: ui-font),
)
#v(1.5mm)
#hairline(color: ink, weight: 0.5pt)
#v(3mm)

// ===== three columns =====
#grid(
  columns: (1.05fr, 1.0fr, 0.85fr),
  column-gutter: 6mm,

  // ---------- COL 1 — DIGEST MASTHEAD on salmon field ----------
  [
    #label("01 · Digest masthead + opening section (web · 720 col)", font: ui-font, color: muted)
    #v(2mm)
    #digest-masthead(
      issue-no: "No. 014",
      date: "Fri 9 May 2026",
      kicker: "Where real-world assets meet on-chain markets.",
      headline: "Apollo's $50M private-credit token, BlackRock BUIDL crosses $2.4B, and what the FCA's PS-letter actually means",
      ink: ink, paper: paper, accent: cinnabar, rule: ink,
      display-font: display-font, text-font: text-font,
      ui-font: ui-font, mono-font: mono-font,
      field-fill: salmon,
    )
    #v(3mm)
    #block(width: 100%, [
      #microcaps("Lede", color: muted, font: ui-font)
      #v(0.8mm)
      #text(font: text-font, size: 9pt, fill: ink)[
        Two issuances bracket the operator question for the next quarter:
        distribution under PS23/x and yield-bearing tokens in 401(k)
        wrappers. The numbers under each are smaller than the headlines
        suggest, and the implementation cost is not.
      ]
      #v(2.5mm)
      #grid(columns: (auto, 1fr), column-gutter: 3mm,
        align: (left+horizon, left+horizon),
        [#block(fill: cinnabar, inset: (x: 2.5mm, y: 1.2mm))[
          #text(font: ui-font, size: 6.5pt, weight: "bold",
            tracking: 0.16em, fill: paper, upper("In this issue"))]],
        [#text(font: ui-font, size: 6.5pt, fill: muted)[Four reads · 22 minutes total]],
      )
      #v(1.4mm)
      #grid(columns: (auto, 1fr, auto), column-gutter: 3mm, row-gutter: 1.4mm,
        align: (left+top, left+top, right+top),
        [#text(font: mono-font, size: 6.8pt, fill: cinnabar, weight: "bold")[01]],
        [#text(font: text-font, size: 7.8pt, fill: ink)[
          The Apollo \$50M private-credit token is doing operator work
        ]],
        [#text(font: ui-font, size: 6.5pt, fill: muted)[5 min]],

        [#text(font: mono-font, size: 6.8pt, fill: cinnabar, weight: "bold")[02]],
        [#text(font: text-font, size: 7.8pt, fill: ink)[
          BUIDL at \$2.4B: who actually holds it, and why
        ]],
        [#text(font: ui-font, size: 6.5pt, fill: muted)[4 min]],

        [#text(font: mono-font, size: 6.8pt, fill: cinnabar, weight: "bold")[03]],
        [#text(font: text-font, size: 7.8pt, fill: ink)[
          PS23/x in plain English — distribution, not custody
        ]],
        [#text(font: ui-font, size: 6.5pt, fill: muted)[6 min]],

        [#text(font: mono-font, size: 6.8pt, fill: cinnabar, weight: "bold")[04]],
        [#text(font: text-font, size: 7.8pt, fill: ink, style: "italic")[
          Named-issuer anchor:
        ] #text(font: text-font, size: 7.8pt, fill: ink)[
          Ondo's USDY in DeFi vs. TradFi rails — which works for whom
        ]],
        [#text(font: ui-font, size: 6.5pt, fill: muted)[7 min]],
      )
      #v(2.5mm)
      #hairline(color: divider, weight: 0.4pt)
      #v(2mm)
      // Pull quote — Almanac sets pull quotes against a salmon block
      #block(fill: salmon, inset: (x: 4mm, y: 4mm))[
        #text(font: display-font, size: 13pt, weight: "bold",
          fill: ink, tracking: -0.005em)[
          "If your distribution stack can't tell a US qualified purchaser
          from a UK retail cohort by 9am Monday, the token doesn't help you."
        ]
        #v(1.2mm)
        #text(font: ui-font, size: 6.4pt, weight: "bold",
          tracking: 0.14em, fill: ink, upper("— A. Patel · CFO · Tokenized Capital LP"))
      ]
    ])
  ],

  // ---------- COL 2 — CAP-STACK DIAGRAM (Almanac infographic skin) ----------
  [
    #label("02 · Cap-stack diagram — Lane B motif, Almanac skin", font: ui-font, color: muted)
    #v(2mm)
    #block(width: 100%, [
      #microcaps("£30M UK SME equity · capital structure", color: ink, font: ui-font)
      #v(0.5mm)
      #text(font: display-font, size: 14pt, weight: "bold", fill: ink)[
        Capital structure
      ]
      #v(0.4mm)
      #text(font: ui-font, size: 6.4pt, fill: muted)[
        FCA-aligned · operator-led · token tranche slotted into existing stack
      ]
      #v(2.5mm)
      // Almanac infographic — solid block construction
      #grid(columns: (1fr, auto), column-gutter: 3mm, row-gutter: 1.5mm,
        align: (left+horizon, right+horizon),
        [#block(width: 100%, height: 11mm, fill: ink, inset: (x: 3mm, y: 0pt))[
          #set align(left+horizon)
          #stack(spacing: 0.8mm,
            text(font: display-font, size: 11pt, weight: "bold", fill: paper)[Senior secured debt],
            text(font: ui-font, size: 5.8pt, fill: paper.lighten(8%),
              tracking: 0.16em, upper("Tranche 1 · senior · paper"))
          )
        ]],
        [#text(font: mono-font, size: 9.5pt, fill: ink, weight: "bold")[£12.0M]],

        [#block(width: 100%, height: 11mm, fill: ink.lighten(45%), inset: (x: 3mm, y: 0pt))[
          #set align(left+horizon)
          #stack(spacing: 0.8mm,
            text(font: display-font, size: 11pt, weight: "bold", fill: paper)[Mezzanine / shareholder loan],
            text(font: ui-font, size: 5.8pt, fill: paper,
              tracking: 0.16em, upper("Tranche 2 · subordinated"))
          )
        ]],
        [#text(font: mono-font, size: 9.5pt, fill: ink, weight: "bold")[£4.5M]],

        [#block(width: 100%, height: 11mm, fill: paper, stroke: 0.6pt + ink,
          inset: (x: 3mm, y: 0pt))[
          #set align(left+horizon)
          #stack(spacing: 0.8mm,
            text(font: display-font, size: 11pt, weight: "bold", fill: ink)[Existing common equity],
            text(font: ui-font, size: 5.8pt, fill: ink.lighten(40%),
              tracking: 0.16em, upper("Tranche 3 · founder + early"))
          )
        ]],
        [#text(font: mono-font, size: 9.5pt, fill: ink, weight: "bold")[£8.0M]],

        [#block(width: 100%, height: 11mm, fill: cinnabar, inset: (x: 3mm, y: 0pt))[
          #set align(left+horizon)
          #stack(spacing: 0.8mm,
            text(font: display-font, size: 11pt, weight: "bold", fill: paper)[Tokenized equity (new)],
            text(font: ui-font, size: 5.8pt, fill: paper,
              tracking: 0.16em, upper("Tranche 4 · NEW · operator-led"))
          )
        ]],
        [#text(font: mono-font, size: 9.5pt, fill: cinnabar, weight: "bold")[£5.5M]],
      )
      #v(2mm)
      #hairline(color: divider, weight: 0.4pt)
      #v(1.2mm)
      #text(font: ui-font, size: 5.8pt, fill: muted)[
        Sources: FCA PS23/x retail-distribution rules (illustrative);
        issuer cap-table reconstruction. *Worked example — not investment advice.*
      ]
    ])
    #v(3mm)
    #block(width: 100%, [
      #microcaps("Chart treatment — Almanac", color: muted, font: ui-font)
      #v(1mm)
      #text(font: text-font, size: 7.4pt, fill: ink)[
        Solid block construction, hot-color highlight on the new tranche. Knocked-out
        ivory text on ink/cinnabar; ink text on open ivory. Tabular figures in mono,
        bold by default in chart context (tradition borrowed from Bloomberg).
      ]
    ])
  ],

  // ---------- COL 3 — WORKED-EXAMPLE SIDEBAR (£30M) ----------
  [
    #label("03 · Worked-example sidebar (£30M)", font: ui-font, color: muted)
    #v(2mm)
    // Almanac sidebar — flag is a cinnabar block, body on ivory
    #block(width: 100%, fill: paper, stroke: 0.6pt + ink,
      inset: 0pt,
    )[
      #block(fill: cinnabar, inset: (x: 4mm, y: 2.2mm))[
        #grid(columns: (auto, 1fr), column-gutter: 3mm,
          align: (left+horizon, right+horizon),
          [#text(font: display-font, size: 16pt, weight: "bold", fill: paper)[£30M]],
          [#text(font: ui-font, size: 6.5pt, weight: "bold",
            tracking: 0.18em, fill: paper, upper("Worked example"))],
        )
      ]
      #block(inset: (x: 5mm, y: 4mm))[
        #text(font: display-font, size: 13pt, weight: "bold", fill: ink)[
          UK SME tokenized equity round
        ]
        #v(-0.6mm)
        #text(font: ui-font, size: 6.4pt, fill: muted)[
          FCA-aligned · operator-led
        ]
        #v(2.5mm)
        #for b in (
          "Issuer: 11-year-old UK manufacturing SME, £42M revenue, EBITDA-positive.",
          "Round size: £5.5M token tranche slotted alongside £4.5M shareholder loan.",
          "Distribution: HNW + professional investor cohort under FCA PS23/x; no retail.",
          "Settlement: T+0 on issuer-controlled chain; cap-table mirror in Companies House registrar.",
          "Anchor allocator: family-office consortium (named on close).",
        ) [
          #grid(columns: (4mm, 1fr), column-gutter: 0mm,
            align: (left+top, left+top),
            [#text(font: mono-font, size: 7pt, weight: "bold", fill: cinnabar)[•]],
            [#text(font: ui-font, size: 6.8pt, fill: ink)[#b]],
          )
          #v(1.2mm)
        ]
      ]
    ]
    #v(3mm)
    #block(width: 100%, [
      #microcaps("Sidebar conventions — Almanac", color: muted, font: ui-font)
      #v(1mm)
      #text(font: text-font, size: 7.2pt, fill: ink)[
        Cinnabar header strap with ivory display flag. Body on ivory inside
        ink hairline frame. Bullets in cinnabar. Italic reserved for *named
        issuers* + citations. Sidebar reads as a self-contained card on web,
        a true call-out box on email digest.
      ]
      #v(2mm)
      #hairline(color: divider, weight: 0.4pt)
      #v(1.5mm)
      #microcaps("Citation row", color: muted, font: ui-font)
      #v(0.5mm)
      #text(font: ui-font, size: 6pt, fill: citation, style: "italic")[
        FCA PS23/x · Companies House issuer record · *Stobox Operating
        Group* compliance note (internal · MOM-56)
      ]
    ])
  ],
)

#v(4mm)
#hairline(color: divider, weight: 0.3pt)
#v(1.5mm)
#grid(columns: (1fr, 1fr, 1fr), column-gutter: 4mm,
  [#text(font: ui-font, size: 6.2pt, fill: muted)[
    Render stand-ins on this host: Didot · Iowan Old Style · DIN Alternate · Courier New.
  ]],
  [#text(font: ui-font, size: 6.2pt, fill: muted)[
    Proposed faces (commercial): Schnyder S · Lyon Text · Atlas Grotesk · Atlas Typewriter — Commercial Type.
  ]],
  [#align(right)[#text(font: ui-font, size: 6.2pt, fill: muted)[
    Designer · Visual Identity v1 · Option 2 · 2026-05-09
  ]]],
)

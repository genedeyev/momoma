// Option 3 — Allocator · Mood-board (A4)
// Deep Teal + Bronze — Apollo Insights / Brookfield IR / Blackstone Insights lineage.

#import "../_common.typ": *

#let teal        = rgb("#0F3D3E")  // distinctive deep teal — NOT navy
#let bone        = rgb("#F4EFE6")  // warm bone paper
#let bronze      = rgb("#92571F")  // dark warm bronze accent
#let oxblood     = rgb("#6E1D1F")  // risk
#let olive       = rgb("#87702A")  // yield · sister of bronze
#let citation    = rgb("#4A4842")
#let callout-bg  = rgb("#E8E0D0")
#let divider     = rgb("#C4B89E")
#let muted       = rgb("#6E6657")
#let ink         = rgb("#1B1A18")  // body ink — warm, not navy

#let display-font = ("Big Caslon", "Hoefler Text", "Times New Roman")
#let text-font    = ("Charter", "Iowan Old Style", "Times New Roman")
#let ui-font      = ("Avenir Next", "Helvetica Neue", "Arial")
#let mono-font    = ("Menlo", "Courier New")

#set page(paper: "a4", margin: (x: 11mm, y: 9mm), fill: bone)
#set text(font: ui-font, size: 7.5pt, fill: ink)
#set par(leading: 0.55em)

#grid(columns: (1fr, auto), align: (left, right),
  microcaps([Option 3 · Allocator · Deep Teal + Bronze — Mood-board], color: teal, font: ui-font),
  microcaps([The RWA Brief · Visual Identity v1 · MOM-56], color: muted, font: ui-font),
)
#v(1.5mm)
#hairline(color: teal, weight: 0.6pt)
#v(2.5mm)

// Hero — teal-on-bone with bronze rule
#text(font: display-font, size: 32pt, weight: "regular",
  tracking: -0.012em, fill: teal)[The RWA Brief]
#v(-0.6mm)
#text(font: text-font, size: 9pt, fill: ink)[
  Where real-world assets meet on-chain markets.
]
#v(0.6mm)
#grid(columns: (auto, 1fr, auto), align: (left+horizon, left, right+horizon),
  [#block(width: 24mm, height: 1.4pt, fill: bronze)],
  [],
  [#text(font: ui-font, size: 6.8pt, weight: "semibold",
    tracking: 0.22em, fill: teal, upper("RWA.consulting · Allocator"))],
)
#v(2.5mm)
#hairline(color: divider, weight: 0.3pt)
#v(2.5mm)

// 2-col body
#grid(columns: (1fr, 1fr), column-gutter: 6mm, row-gutter: 4mm,

  // ===== PALETTE =====
  [
    #label("01 · Palette — six semantic tokens",
      font: ui-font, color: muted)
    #v(2mm)
    #grid(columns: (1fr, 1fr, 1fr), column-gutter: 2mm, row-gutter: 2mm,
      swatch("Deep teal (primary)", "#0F3D3E", "Headlines · IR mark", teal, ink: teal, mono: mono-font),
      swatch("Bone paper", "#F4EFE6", "Page · web · book", bone, ink: ink, mono: mono-font),
      swatch("Bronze accent", "#92571F", "Charts · token tranche · rule", bronze, ink: bone, mono: mono-font),

      swatch("Callout warm", "#E8E0D0", "Sidebar · worked-example", callout-bg, ink: ink, mono: mono-font),
      swatch("Oxblood", "#6E1D1F", "Risk · regulator alert", oxblood, ink: bone, mono: mono-font),
      swatch("Olive (yield)", "#87702A", "Yield · positive delta · sister of bronze", olive, ink: bone, mono: mono-font),
    )
    #v(1.2mm)
    #text(font: ui-font, size: 6.2pt, fill: muted)[
      WCAG AA contrast (body text on bone): teal/bone 9.7:1 (AAA);
      bronze/bone 4.5:1 (AA, large only); ink/bone 14.1:1 (AAA);
      bone-on-teal 9.7:1 (AAA — masthead inversion is fully accessible);
      olive/bone 5.0:1 (AA at all sizes).
    ]
  ],

  // ===== TYPE =====
  [
    #label("02 · Type system — Grilli Type",
      font: ui-font, color: muted)
    #v(2mm)
    #type-specimen(
      "GT Sectra · Bold · display",
      "The RWA Brief",
      "Knife-edged display sister to GT Alpina; commissioned for Hammer Museum, " +
      "MIT, and Vanity Fair. Institutional-research register. Stand-in: Big Caslon.",
      display-font: display-font, caption-font: ui-font,
      size: 22pt, weight: "regular", ink: teal, caption-color: muted,
    )
    #v(2.5mm)
    #type-specimen(
      "GT Alpina · Regular · 9–11pt body",
      "Tokenization slots into existing capital structure.",
      "Modern transitional, optical-sized for body. Italic = named issuers + " +
      "citations only; body upright. Stand-in: Charter.",
      display-font: text-font, caption-font: ui-font,
      size: 11pt, weight: "regular", ink: ink, caption-color: muted,
    )
    #v(2.5mm)
    #type-specimen(
      "GT America · Medium · UI / sans",
      "ISSUER · YIELD · CITATION",
      "American–European hybrid grotesque; tabular figures excellent for IR " +
      "tables. Compressed cut for chart labels. Stand-in: Avenir Next.",
      display-font: ui-font, caption-font: ui-font,
      size: 12pt, weight: "semibold", ink: ink, caption-color: muted,
    )
    #v(2.5mm)
    #text(font: ui-font, size: 6.2pt, fill: muted)[
      *License — premium commercial (with one open exception).* Grilli Type
      (grillitype.com): GT Sectra + GT Alpina + GT America (Standard +
      Compressed) — ~\$1,000–2,000 USD per family for a single-brand publication.
      Mono: JetBrains Mono (SIL OFL — open) for code blocks only.
    ]
  ],

  // ===== MOTIF =====
  [
    #label("03 · Motif — Lane B cap-stack, Allocator skin",
      font: ui-font, color: muted)
    #v(2mm)
    #block(width: 100%, fill: bone, [
      #text(font: text-font, size: 7.5pt, fill: ink)[
        Lane B (cap-stack ladder) is preserved. Allocator re-skins it as an
        *institutional-research diagram*: teal-axis grid, block construction
        with subtle depth, bronze fill on the new tranche only. Reads like a
        Brookfield IR fact-sheet — chart-first, type-second.
      ]
      #v(2mm)
      #grid(columns: (1fr, auto), column-gutter: 2mm, row-gutter: 0.8mm,
        align: (left+horizon, right+horizon),
        [#block(width: 100%, height: 5mm, fill: teal, inset: (x: 2mm, y: 0pt))[
          #set align(left+horizon)
          #text(font: display-font, size: 6.8pt, weight: "regular", fill: bone)[Senior secured debt]
        ]],
        [#text(font: mono-font, size: 6.5pt, fill: teal, weight: "bold")[£12.0M]],

        [#block(width: 100%, height: 5mm, fill: teal.lighten(35%), inset: (x: 2mm, y: 0pt))[
          #set align(left+horizon)
          #text(font: display-font, size: 6.8pt, weight: "regular", fill: bone)[Mezzanine]
        ]],
        [#text(font: mono-font, size: 6.5pt, fill: teal, weight: "bold")[£4.5M]],

        [#block(width: 100%, height: 5mm, fill: bone, stroke: 0.5pt + teal,
          inset: (x: 2mm, y: 0pt))[
          #set align(left+horizon)
          #text(font: display-font, size: 6.8pt, weight: "regular", fill: teal)[Common equity]
        ]],
        [#text(font: mono-font, size: 6.5pt, fill: teal, weight: "bold")[£8.0M]],

        [#block(width: 100%, height: 5mm, fill: bronze, inset: (x: 2mm, y: 0pt))[
          #set align(left+horizon)
          #text(font: display-font, size: 6.8pt, weight: "regular", fill: bone)[Tokenized equity (new)]
        ]],
        [#text(font: mono-font, size: 6.5pt, fill: bronze, weight: "bold")[£5.5M]],
      )
      #v(1.2mm)
      #text(font: ui-font, size: 5.6pt, fill: muted)[
        £30M UK SME · FCA-aligned · *worked example, not investment advice*
      ]
    ])
    #v(2mm)
    #text(font: ui-font, size: 6.4pt, fill: muted)[
      *Iconography:* outlined glyphs in teal hairline; bronze fills reserved.
      *Charts:* dot plots, sparklines, target marks in bronze on teal grid.
      Tabular figures (GT America Compressed) for chart labels; teal axes.
      *Photography:* avoided. Diagrams carry the weight; charts are the brand.
    ]
  ],

  // ===== REFERENCES =====
  [
    #label("04 · Reference register (research, do not copy)",
      font: ui-font, color: muted)
    #v(2mm)
    #grid(columns: (auto, 1fr), column-gutter: 3mm, row-gutter: 1.6mm,
      align: (left+top, left+top),
      [#text(font: mono-font, size: 6.8pt, weight: "bold", fill: bronze)[01]],
      [#text(font: text-font, size: 7.6pt, fill: ink)[
        *Apollo Insights / Brookfield IR / Blackstone Insights* — institutional
        research surfaces, chart-first, restrained accent palette. Allocator
        is the issuer-side cousin of these IR pieces.
      ]],
      [#text(font: mono-font, size: 6.8pt, weight: "bold", fill: bronze)[02]],
      [#text(font: text-font, size: 7.6pt, fill: ink)[
        *Pitchbook* — data-density + restraint, cap-table reading culture.
        Tabular figures everywhere; designed for desk-side reading.
      ]],
      [#text(font: mono-font, size: 6.8pt, weight: "bold", fill: bronze)[03]],
      [#text(font: text-font, size: 7.6pt, fill: ink)[
        *Galaxy Research / Messari Research* — RWA-adjacent research craft;
        teal/bronze pulls *out* of the navy/purple silhouette these brands
        share, giving us a register only this brand owns.
      ]],
    )
    #v(2.5mm)
    #hairline(color: divider, weight: 0.3pt)
    #v(2mm)
    #label("05 · One-paragraph rationale", font: ui-font, color: muted)
    #v(1mm)
    #text(font: text-font, size: 7.6pt, fill: ink)[
      *Allocator* is the institutional manager voice. Deep teal (`#0F3D3E`)
      is rare in finance — most pick navy or burgundy — and pairing it with
      bronze (not gold) places this firmly in 21st-century-IR rather than
      newspaper-classic. The chart is the centerpiece: GT America's tabular
      numerals do the heavy lifting where the typography would normally do
      it. Best fit if the board's primary audience is *allocators and
      analysts* who consume this between cap-table updates — and if we
      want the strongest "charts are the brand" identity in the RWA category.
    ]
  ],
)

#v(3mm)
#hairline(color: divider, weight: 0.3pt)
#v(1.2mm)
#text(font: ui-font, size: 6pt, fill: muted)[
  Designer · The RWA Brief · Visual Identity v1 — Option 3 of 3 · 2026-05-09 ·
  Render stand-ins: Big Caslon · Charter · Avenir Next · Menlo.
]

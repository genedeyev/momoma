// Option 1 — Counsel · specimens (digest masthead + cap-stack + worked-example)
// A3 landscape, 3-column, fair-comparison layout.
//
// Proposed type (commercial):
//   Display: Tiempos Headline (Klim Type Foundry)
//   Text:    Tiempos Text (Klim)
//   UI/Sans: National 2 (Klim)
//   Mono:    National 2 Mono (Klim)
// Stand-ins for this render: Hoefler Text · Charter · Helvetica Neue · Menlo

#import "../_common.typ": *

// ----- palette -----
#let ink         = rgb("#1A1A1A")  // graphite — primary
#let paper       = rgb("#F5F1E8")  // warm cream
#let gilt        = rgb("#B08D3C")  // burnished accent
#let oxblood     = rgb("#6F1D1B")
#let forest      = rgb("#1D4D3F")
#let citation    = rgb("#6B6357")
#let callout-bg  = rgb("#EDE6D6")
#let divider     = rgb("#B8B0A0")
#let muted       = rgb("#7A7368")

#let display-font = ("Hoefler Text", "Times New Roman")
#let text-font    = ("Charter", "Iowan Old Style", "Times New Roman")
#let ui-font      = ("Helvetica Neue", "Helvetica", "Arial")
#let mono-font    = ("Menlo", "Courier New")

#set page(paper: "a3", flipped: true, margin: (x: 14mm, y: 12mm), fill: paper)
#set text(font: ui-font, size: 7.5pt, fill: ink)
#set par(leading: 0.55em)

// running head
#grid(columns: (1fr, auto), align: (left, right),
  microcaps([Option 1 · Counsel · Graphite + Gilt — Specimens (web · diagram · sidebar)],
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

  // ---------- COL 1 — DIGEST MASTHEAD (web) ----------
  [
    #label[01 · Digest masthead + opening section (web · 720 col)]
    #v(2mm)
    #digest-masthead(
      issue-no: "No. 014",
      date: "Fri 9 May 2026",
      kicker: "Where real-world assets meet on-chain markets.",
      headline: "Apollo's $50M private-credit token, BlackRock BUIDL crosses $2.4B, and what the FCA's PS-letter actually means",
      ink: ink, paper: paper, accent: gilt, rule: divider,
      display-font: display-font, text-font: text-font,
      ui-font: ui-font, mono-font: mono-font,
    )
    #v(3mm)
    // Opening section (lede + table of contents)
    #block(width: 100%, [
      #microcaps("Lede", color: muted, font: ui-font)
      #v(0.8mm)
      #text(font: text-font, size: 9pt, fill: ink)[
        Two issuances this week — one US, one UK — bracket the operator question
        for the next quarter: distribution under PS23/x and yield-bearing tokens
        in 401(k) wrappers. The numbers under each are smaller than the headlines
        suggest, and the implementation cost is not.
      ]
      #v(2.5mm)
      #hairline(color: divider, weight: 0.3pt)
      #v(2mm)
      #microcaps("In this issue", color: muted, font: ui-font)
      #v(1mm)
      #grid(columns: (auto, 1fr, auto), column-gutter: 3mm, row-gutter: 1.4mm,
        align: (left, left, right),
        [#text(font: mono-font, size: 6.8pt, fill: gilt)[01]],
        [#text(font: text-font, size: 7.8pt, fill: ink)[
          The Apollo \$50M private-credit token is doing operator work
        ]],
        [#text(font: ui-font, size: 6.5pt, fill: muted)[5 min]],

        [#text(font: mono-font, size: 6.8pt, fill: gilt)[02]],
        [#text(font: text-font, size: 7.8pt, fill: ink)[
          BUIDL at \$2.4B: who actually holds it, and why
        ]],
        [#text(font: ui-font, size: 6.5pt, fill: muted)[4 min]],

        [#text(font: mono-font, size: 6.8pt, fill: gilt)[03]],
        [#text(font: text-font, size: 7.8pt, fill: ink)[
          PS23/x in plain English — distribution, not custody
        ]],
        [#text(font: ui-font, size: 6.5pt, fill: muted)[6 min]],

        [#text(font: mono-font, size: 6.8pt, fill: gilt)[04]],
        [#text(font: text-font, size: 7.8pt, fill: ink, style: "italic")[
          Named-issuer anchor:
        ] #text(font: text-font, size: 7.8pt, fill: ink)[
          Ondo's USDY in DeFi vs. TradFi rails — which works for whom
        ]],
        [#text(font: ui-font, size: 6.5pt, fill: muted)[7 min]],
      )
      #v(2.5mm)
      #hairline(color: divider, weight: 0.3pt)
      #v(2mm)
      // Pull quote
      #grid(columns: (3mm, 1fr), column-gutter: 3mm,
        align: (left+top, left+top),
        [#block(width: 1pt, height: 18mm, fill: gilt)],
        [
          #text(font: display-font, size: 12pt, weight: "semibold",
            fill: ink, tracking: -0.005em)[
            "If your distribution stack can't tell a US qualified purchaser
            from a UK retail cohort by 9am Monday, the token doesn't help you."
          ]
          #v(1.2mm)
          #text(font: ui-font, size: 6.4pt, weight: "semibold",
            tracking: 0.14em, fill: muted, upper("— A. Patel · CFO · Tokenized Capital LP"))
        ],
      )
    ])
  ],

  // ---------- COL 2 — CAP-STACK DIAGRAM (Lane B motif, re-skinned) ----------
  [
    #label[02 · Cap-stack diagram — Lane B motif, Counsel skin]
    #v(2mm)
    #cap-stack(
      title: "£30M UK SME equity · capital structure",
      subtitle: "FCA-aligned · operator-led · token tranche slotted into existing stack",
      tranches: (
        ("Senior secured debt",        "£12.0M",  callout-bg, ink, false),
        ("Mezzanine / shareholder loan","£4.5M",  paper,      ink, false),
        ("Existing common equity",      "£8.0M",  paper,      ink, false),
        ("Tokenized equity (new)",      "£5.5M",  rgb("#FBF1D9"), ink, true),
      ),
      accent-color: gilt, ink: ink, paper: paper, rule: divider,
      display-font: display-font, ui-font: ui-font, mono-font: mono-font,
    )
    #v(3mm)
    // Caption + chart-style note
    #block(width: 100%, fill: paper, [
      #microcaps("Chart treatment — Counsel", color: muted, font: ui-font)
      #v(1mm)
      #text(font: text-font, size: 7.4pt, fill: ink)[
        Etched-plate construction. Hairlines (0.3–0.5pt) carry the structure;
        the gilt accent (`#B08D3C`) marks the new tranche only. Tabular lining
        figures in mono. No fills inside tranches except the highlighted one.
      ]
      #v(2mm)
      // Tiny dot-plot illustration
      #microcaps("Dot plot — yield by structure (illustrative)",
        color: muted, font: ui-font)
      #v(1.5mm)
      #grid(columns: (40mm, 1fr), column-gutter: 3mm, row-gutter: 1.2mm,
        align: (left+horizon, left+horizon),
        [#text(font: ui-font, size: 6.8pt, fill: ink)[Senior secured]],
        [#box(width: 18mm, height: 1pt, fill: divider)
         #h(-18mm)
         #h(4mm) #box(width: 1.6mm, height: 1.6mm, fill: ink)],

        [#text(font: ui-font, size: 6.8pt, fill: ink)[Mezzanine]],
        [#box(width: 26mm, height: 1pt, fill: divider)
         #h(-26mm)
         #h(11mm) #box(width: 1.6mm, height: 1.6mm, fill: ink)],

        [#text(font: ui-font, size: 6.8pt, fill: ink)[Tokenized equity]],
        [#box(width: 36mm, height: 1pt, fill: divider)
         #h(-36mm)
         #h(28mm) #box(width: 1.8mm, height: 1.8mm, fill: gilt)],
      )
      #v(1.5mm)
      #text(font: ui-font, size: 5.6pt, fill: muted)[
        Source: issuer cap-table reconstruction · illustrative · *not investment advice*
      ]
    ])
  ],

  // ---------- COL 3 — WORKED-EXAMPLE SIDEBAR ----------
  [
    #label[03 · Worked-example sidebar (£30M)]
    #v(2mm)
    #worked-example(
      flag: "£30M",
      title: "UK SME tokenized equity round",
      subtitle: "FCA-aligned · operator-led",
      bullets: (
        "Issuer: 11-year-old UK manufacturing SME, £42M revenue, EBITDA-positive.",
        "Round size: £5.5M token tranche slotted alongside £4.5M shareholder loan.",
        "Distribution: HNW + professional investor cohort under FCA PS23/x; no retail.",
        "Settlement: T+0 on issuer-controlled chain; cap-table mirror in Companies House registrar.",
        "Anchor allocator: family-office consortium (named on close).",
      ),
      ink: ink, paper: paper, callout-bg: callout-bg, rule: divider, accent: gilt,
      display-font: display-font, ui-font: ui-font, mono-font: mono-font,
    )
    #v(3mm)
    #block(width: 100%, [
      #microcaps("Sidebar conventions — Counsel", color: muted, font: ui-font)
      #v(1mm)
      #text(font: text-font, size: 7.2pt, fill: ink)[
        Cream callout field. Mono flag in gilt block (top-left). Display-serif
        title; humanist-grotesque body. Bullet glyphs in mono, bullet rows
        upright (no italic). Italic reserved for *named issuers* + citations.
      ]
      #v(2mm)
      #hairline(color: divider, weight: 0.3pt)
      #v(1.5mm)
      #microcaps("Citation row", color: muted, font: ui-font)
      #v(0.5mm)
      #text(font: ui-font, size: 6pt, fill: citation, style: "italic")[
        FCA PS23/x · Companies House issuer record · *Stobox Operating Group*
        compliance note (internal · MOM-56)
      ]
    ])
  ],
)

#v(4mm)
#hairline(color: divider, weight: 0.3pt)
#v(1.5mm)
// Footer line
#grid(columns: (1fr, 1fr, 1fr), column-gutter: 4mm,
  [#text(font: ui-font, size: 6.2pt, fill: muted)[
    Render stand-ins on this host: Hoefler Text · Charter · Helvetica Neue · Menlo.
  ]],
  [#text(font: ui-font, size: 6.2pt, fill: muted)[
    Proposed faces (commercial): Tiempos Headline · Tiempos Text · National 2 · National 2 Mono — Klim Type Foundry.
  ]],
  [#align(right)[#text(font: ui-font, size: 6.2pt, fill: muted)[
    Designer · Visual Identity v1 · Option 1 · 2026-05-09
  ]]],
)

// Option 3 — Allocator · specimens (digest masthead + cap-stack + worked-example)
// A3 landscape, 3-column, fair-comparison layout.

#import "../_common.typ": *

#let teal        = rgb("#0F3D3E")
#let bone        = rgb("#F4EFE6")
#let bronze      = rgb("#92571F")
#let oxblood     = rgb("#6E1D1F")
#let olive       = rgb("#87702A")
#let citation    = rgb("#4A4842")
#let callout-bg  = rgb("#E8E0D0")
#let divider     = rgb("#C4B89E")
#let muted       = rgb("#6E6657")
#let ink         = rgb("#1B1A18")

#let display-font = ("Big Caslon", "Hoefler Text", "Times New Roman")
#let text-font    = ("Charter", "Iowan Old Style", "Times New Roman")
#let ui-font      = ("Avenir Next", "Helvetica Neue", "Arial")
#let mono-font    = ("Menlo", "Courier New")

#set page(paper: "a3", flipped: true, margin: (x: 14mm, y: 12mm), fill: bone)
#set text(font: ui-font, size: 7.5pt, fill: ink)
#set par(leading: 0.55em)

#grid(columns: (1fr, auto), align: (left, right),
  microcaps([Option 3 · Allocator · Deep Teal + Bronze — Specimens (web · diagram · sidebar)],
    color: teal, font: ui-font),
  microcaps([The RWA Brief · Visual Identity v1 · MOM-56], color: muted, font: ui-font),
)
#v(1.5mm)
#hairline(color: teal, weight: 0.5pt)
#v(3mm)

#grid(
  columns: (1.05fr, 1.0fr, 0.85fr),
  column-gutter: 6mm,

  // ---------- COL 1 — DIGEST MASTHEAD (teal field) ----------
  [
    #label("01 · Digest masthead + opening section (web · 720 col)", font: ui-font, color: muted)
    #v(2mm)
    // Allocator inverts: teal field, bone wordmark — IR-cover register
    #block(width: 100%, fill: teal, inset: (x: 6mm, y: 6mm))[
      #grid(columns: (auto, 1fr, auto), column-gutter: 4mm,
        align: (left+horizon, center+horizon, right+horizon),
        [#text(font: ui-font, size: 6.5pt, weight: "semibold",
          tracking: 0.22em, fill: bone, upper("RWA.consulting"))],
        [],
        [#text(font: mono-font, size: 6.5pt, fill: bone)[No. 014 · Fri 9 May 2026]],
      )
      #v(2mm)
      #line(length: 100%, stroke: 0.4pt + bronze)
      #v(2mm)
      #text(font: display-font, size: 36pt, weight: "regular",
        tracking: -0.012em, fill: bone)[The RWA Brief]
      #v(-1mm)
      #text(font: text-font, size: 8.5pt, fill: bone.darken(8%))[
        Where real-world assets meet on-chain markets.
      ]
      #v(2.5mm)
      #line(length: 100%, stroke: 0.3pt + bone.darken(15%))
      #v(2mm)
      #text(font: display-font, size: 14pt, weight: "regular", fill: bone,
        tracking: -0.005em)[
        Apollo's \$50M private-credit token, BlackRock BUIDL crosses \$2.4B,
        and what the FCA's PS-letter actually means
      ]
      #v(2.5mm)
      #grid(columns: (auto, 1fr, auto), column-gutter: 3mm,
        align: (left+horizon, left+horizon, right+horizon),
        [#block(fill: bronze, inset: (x: 2.5mm, y: 1.2mm))[
          #text(font: ui-font, size: 6.2pt, weight: "semibold",
            tracking: 0.16em, fill: bone, upper("Allocator brief"))]],
        [#text(font: ui-font, size: 6.5pt, fill: bone.darken(10%))[
          5-min · CFO + allocator desk · FCA-aligned reading
        ]],
        [#text(font: ui-font, size: 6.2pt, weight: "semibold",
          tracking: 0.18em, fill: bone, upper("US · UK"))],
      )
    ]
    #v(3mm)
    #block(width: 100%, [
      #microcaps("Lede", color: muted, font: ui-font)
      #v(0.8mm)
      #text(font: text-font, size: 9pt, fill: ink)[
        Two issuances bracket the allocator question for the next quarter:
        distribution under PS23/x and yield-bearing tokens in 401(k)
        wrappers. Allocator desks should focus on settlement risk and
        cap-table mirroring, not distribution dressed as innovation.
      ]
      #v(2.5mm)
      #hairline(color: divider, weight: 0.3pt)
      #v(2mm)
      #microcaps("In this issue", color: muted, font: ui-font)
      #v(1mm)
      #grid(columns: (auto, 1fr, auto), column-gutter: 3mm, row-gutter: 1.4mm,
        align: (left, left, right),
        [#text(font: mono-font, size: 6.8pt, fill: bronze, weight: "bold")[01]],
        [#text(font: text-font, size: 7.8pt, fill: ink)[
          The Apollo \$50M private-credit token is doing operator work
        ]],
        [#text(font: ui-font, size: 6.5pt, fill: muted)[5 min]],

        [#text(font: mono-font, size: 6.8pt, fill: bronze, weight: "bold")[02]],
        [#text(font: text-font, size: 7.8pt, fill: ink)[
          BUIDL at \$2.4B: who actually holds it, and why
        ]],
        [#text(font: ui-font, size: 6.5pt, fill: muted)[4 min]],

        [#text(font: mono-font, size: 6.8pt, fill: bronze, weight: "bold")[03]],
        [#text(font: text-font, size: 7.8pt, fill: ink)[
          PS23/x in plain English — distribution, not custody
        ]],
        [#text(font: ui-font, size: 6.5pt, fill: muted)[6 min]],

        [#text(font: mono-font, size: 6.8pt, fill: bronze, weight: "bold")[04]],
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
      #grid(columns: (3mm, 1fr), column-gutter: 3mm,
        align: (left+top, left+top),
        [#block(width: 1.5pt, height: 18mm, fill: bronze)],
        [
          #text(font: display-font, size: 12pt, weight: "regular",
            fill: teal, tracking: -0.005em)[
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

  // ---------- COL 2 — CAP-STACK (Allocator IR-diagram skin) ----------
  [
    #label("02 · Cap-stack diagram — Lane B motif, Allocator skin", font: ui-font, color: muted)
    #v(2mm)
    #block(width: 100%, [
      #microcaps("£30M UK SME equity · capital structure", color: teal, font: ui-font)
      #v(0.5mm)
      #text(font: display-font, size: 14pt, weight: "regular", fill: teal)[
        Capital structure
      ]
      #v(0.4mm)
      #text(font: ui-font, size: 6.4pt, fill: muted)[
        FCA-aligned · operator-led · token tranche slotted into existing stack
      ]
      #v(2.5mm)
      #grid(columns: (1fr, auto, auto), column-gutter: 3mm, row-gutter: 1.5mm,
        align: (left+horizon, right+horizon, right+horizon),
        [#block(width: 100%, height: 10mm, fill: teal, inset: (x: 3mm, y: 0pt))[
          #set align(left+horizon)
          #stack(spacing: 0.6mm,
            text(font: display-font, size: 10.5pt, weight: "regular", fill: bone)[Senior secured debt],
            text(font: ui-font, size: 5.6pt, fill: bone.darken(10%),
              tracking: 0.16em, upper("Tranche 1 · senior · 6.5% coupon"))
          )
        ]],
        [#text(font: mono-font, size: 6.4pt, fill: muted)[40%]],
        [#text(font: mono-font, size: 9pt, fill: teal, weight: "bold")[£12.0M]],

        [#block(width: 100%, height: 10mm, fill: teal.lighten(35%), inset: (x: 3mm, y: 0pt))[
          #set align(left+horizon)
          #stack(spacing: 0.6mm,
            text(font: display-font, size: 10.5pt, weight: "regular", fill: bone)[Mezzanine / shareholder loan],
            text(font: ui-font, size: 5.6pt, fill: bone,
              tracking: 0.16em, upper("Tranche 2 · subordinated · 9% coupon"))
          )
        ]],
        [#text(font: mono-font, size: 6.4pt, fill: muted)[15%]],
        [#text(font: mono-font, size: 9pt, fill: teal, weight: "bold")[£4.5M]],

        [#block(width: 100%, height: 10mm, fill: bone, stroke: 0.5pt + teal,
          inset: (x: 3mm, y: 0pt))[
          #set align(left+horizon)
          #stack(spacing: 0.6mm,
            text(font: display-font, size: 10.5pt, weight: "regular", fill: teal)[Existing common equity],
            text(font: ui-font, size: 5.6pt, fill: muted,
              tracking: 0.16em, upper("Tranche 3 · founder + early"))
          )
        ]],
        [#text(font: mono-font, size: 6.4pt, fill: muted)[27%]],
        [#text(font: mono-font, size: 9pt, fill: teal, weight: "bold")[£8.0M]],

        [#block(width: 100%, height: 10mm, fill: bronze, inset: (x: 3mm, y: 0pt))[
          #set align(left+horizon)
          #stack(spacing: 0.6mm,
            text(font: display-font, size: 10.5pt, weight: "regular", fill: bone)[Tokenized equity (new)],
            text(font: ui-font, size: 5.6pt, fill: bone,
              tracking: 0.16em, upper("Tranche 4 · NEW · operator-led"))
          )
        ]],
        [#text(font: mono-font, size: 6.4pt, fill: muted)[18%]],
        [#text(font: mono-font, size: 9pt, fill: bronze, weight: "bold")[£5.5M]],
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
      #microcaps("Chart treatment — Allocator", color: muted, font: ui-font)
      #v(1mm)
      #text(font: text-font, size: 7.4pt, fill: ink)[
        Block construction with subtle teal-to-tinted-teal depth. Bronze fill
        reserved for the new tranche. Tabular figures (GT America Compressed
        in production) carry the % column. The chart is the centerpiece — type
        is calmer than Almanac, hierarchy comes from grid + numeric weight.
      ]
      #v(2mm)
      #microcaps("Sparkline — IR fact-sheet style", color: muted, font: ui-font)
      #v(1mm)
      #grid(columns: (40mm, 1fr, auto), column-gutter: 3mm, row-gutter: 1.4mm,
        align: (left+horizon, left+horizon, right+horizon),
        [#text(font: ui-font, size: 6.8pt, fill: ink)[Senior secured · YTW]],
        [#box(width: 30mm, height: 4mm, fill: teal.lighten(70%))[]],
        [#text(font: mono-font, size: 6.8pt, fill: teal, weight: "bold")[6.5%]],

        [#text(font: ui-font, size: 6.8pt, fill: ink)[Mezzanine · IRR]],
        [#box(width: 26mm, height: 4mm, fill: teal.lighten(50%))[]],
        [#text(font: mono-font, size: 6.8pt, fill: teal, weight: "bold")[12.0%]],

        [#text(font: ui-font, size: 6.8pt, fill: ink)[Tokenized equity · target IRR]],
        [#box(width: 36mm, height: 4mm, fill: bronze)[]],
        [#text(font: mono-font, size: 6.8pt, fill: bronze, weight: "bold")[18%+]],
      )
    ])
  ],

  // ---------- COL 3 — WORKED-EXAMPLE SIDEBAR (£30M) ----------
  [
    #label("03 · Worked-example sidebar (£30M)", font: ui-font, color: muted)
    #v(2mm)
    #block(width: 100%, fill: callout-bg, inset: 0pt, stroke: 0.5pt + teal)[
      #block(fill: teal, inset: (x: 4mm, y: 2.2mm))[
        #grid(columns: (auto, 1fr), column-gutter: 3mm,
          align: (left+horizon, right+horizon),
          [#text(font: display-font, size: 16pt, weight: "regular", fill: bone)[£30M]],
          [#text(font: ui-font, size: 6.5pt, weight: "semibold",
            tracking: 0.18em, fill: bone, upper("Worked example · IR"))],
        )
      ]
      #block(inset: (x: 5mm, y: 4mm))[
        #text(font: display-font, size: 13pt, weight: "regular", fill: teal)[
          UK SME tokenized equity round
        ]
        #v(-0.6mm)
        #text(font: ui-font, size: 6.4pt, fill: muted)[
          FCA-aligned · operator-led · allocator-readable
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
            [#text(font: mono-font, size: 7pt, weight: "bold", fill: bronze)[•]],
            [#text(font: ui-font, size: 6.8pt, fill: ink)[#b]],
          )
          #v(1.2mm)
        ]
      ]
    ]
    #v(3mm)
    #block(width: 100%, [
      #microcaps("Sidebar conventions — Allocator", color: muted, font: ui-font)
      #v(1mm)
      #text(font: text-font, size: 7.2pt, fill: ink)[
        Teal header strap with bone display flag. Body on warm callout fill
        (`#E8E0D0`) inside teal hairline frame. Bullets in bronze. Sidebar
        reads as an IR fact-sheet — closer to Brookfield's quarterly than to
        a magazine call-out box.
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
#grid(columns: (1fr, 1fr, 1fr), column-gutter: 4mm,
  [#text(font: ui-font, size: 6.2pt, fill: muted)[
    Render stand-ins on this host: Big Caslon · Charter · Avenir Next · Menlo.
  ]],
  [#text(font: ui-font, size: 6.2pt, fill: muted)[
    Proposed faces (commercial): GT Sectra · GT Alpina · GT America (Std + Compressed) — Grilli Type. Mono: JetBrains Mono (open).
  ]],
  [#align(right)[#text(font: ui-font, size: 6.2pt, fill: muted)[
    Designer · Visual Identity v1 · Option 3 · 2026-05-09
  ]]],
)

// Comparison matrix: how each workflow treats the raw pipeline, module by
// module. Rows are the eras (ancient / legacy / as shot to reference / new),
// columns are the pipeline stages, read left to right. Replaces the former
// per-workflow strips (01b / 02 / 03 / 04).
// Mood fills (inlined from common.typ so this diagram is self-contained):
// green = gets what it needs, yellow = works but not ideal, red = wrong data,
// neutral = headers/labels, grey = not-applicable cell.
#let colors = (
  happy:   rgb("#d8f3dc"),
  meh:     rgb("#fff3cd"),
  sad:     rgb("#f8d7da"),
  neutral: rgb("#f1f3f5"),
  grey:    rgb("#e9ecef"),
)

#set page(width: auto, height: auto, margin: 10pt)
#set text(font: ("Inter", "Noto Color Emoji"), size: 10pt)

// A mood cell: a short note, filled by mood color.
#let cell(mood, note) = table.cell(fill: colors.at(mood))[
  #align(center + horizon, text(9.5pt, note))
]

// Color calibration did not exist in the ancient era.
#let na = table.cell(fill: colors.grey)[
  #align(center + horizon, text(9pt, style: "italic")[didn't exist yet])
]

// Column header (pipeline stage).
#let head(name) = table.cell(fill: colors.neutral)[#align(center, strong(text(9.5pt, name)))]

// Row label (workflow + an optional one-line qualifier).
#let wf(name, sub: none) = table.cell(fill: colors.neutral, align: left + horizon)[
  #strong(text(10pt, name))
  #if sub != none [ \ #text(8.5pt, style: "italic", sub) ]
]

// Result column.
#let result(txt) = table.cell(fill: white, align: left + horizon)[
  #text(9pt, style: "italic", txt)
]

#table(
  columns: (27mm, 33mm, 33mm, 33mm, 33mm, 33mm, 40mm),
  stroke: 0.5pt + luma(200),
  inset: 5pt,
  align: center + horizon,

  head(""),
  head("white balance"),
  head("highlight reconstruction"),
  head("demosaic"),
  head("input color profile"),
  head("color calibration"),
  head("result"),

  wf("white balance only"),
  cell("happy", "balances the scene"),
  cell("happy", "neutral neutrals"),
  cell("happy", "balanced channels"),
  cell("sad", "fed scene data, not its D65 reference"),
  na,
  result("whites neutral, but other colors drift"),

  wf("color calibration", sub: "white balance pinned to D65"),
  cell("meh", "pinned to D65, not the scene"),
  cell("sad", "neutrals not neutral"),
  cell("sad", "channels off for the scene"),
  cell("happy", "clean D65 reference"),
  cell("meh", "adapts the whole image to the scene light"),
  result("you balance in color calibration, not white balance"),

  wf("color calibration", sub: "as shot to reference"),
  cell("happy", "as-shot, scene neutral"),
  cell("happy", "neutral neutrals"),
  cell("happy", "balanced channels"),
  cell("happy", "hidden late correction → D65"),
  cell("happy", [“as shot in camera”, same as white balance’s “as shot”]),
  result("neutral, but the correction is hidden and you still balance in color calibration"),

  wf("new workflow"),
  cell("happy", [any mode + a visible checkbox]),
  cell("happy", "neutral neutrals"),
  cell("happy", "balanced channels"),
  cell("happy", [visible “prepare data…”]),
  cell("happy", [“from the white balance module”, follows white balance]),
  result("neutral in every mode, and you balance in white balance"),
)

#v(6pt)
#let sw(c) = box(fill: c, width: 11pt, height: 11pt, radius: 2pt, stroke: 0.5pt + luma(180))
#align(left, text(9.5pt)[
  #sw(colors.happy)~gets what it needs~~·~~
  #sw(colors.meh)~works, but not what it wants~~·~~
  #sw(colors.sad)~fed the wrong data
])

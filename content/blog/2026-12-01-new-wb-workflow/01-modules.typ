// (1) What each module wants: the reference. No smileys, just what each
// module likes, the standard the matrix is judged against.
// Self-contained: the shared helpers (formerly in common.typ) are inlined below.
#import "@preview/fletcher:0.5.8" as fletcher: diagram, node, edge

#set page(width: auto, height: auto, margin: 10pt)
#set text(font: ("Inter", "Noto Color Emoji"), size: 10pt)

// --- helpers (inlined from the former common.typ) ---------------------------

// Mood fills for module boxes + neutral/grey for endpoints.
#let colors = (
  happy:   rgb("#d8f3dc"),
  meh:     rgb("#fff3cd"),
  sad:     rgb("#f8d7da"),
  neutral: rgb("#f1f3f5"),
  grey:    rgb("#e9ecef"),
)

// Mood smileys (only used when a module is given a mood).
#let smiley = (happy: "😀", meh: "😐", sad: "🙁")

// "likes" label color (green).
#let like-color = rgb("#2d6a4f")

// Note body: only what a module likes.
#let likes(txt) = align(left, text(9pt)[
  #text(fill: like-color)[likes:]~#txt
])

// A pipeline module: box (+ optional mood smiley) with a dashed note below it.
// Returns a (box, note, connector) tuple to be spread with `..` into #diagram.
#let item(x, name, note, mood: none, note-h: auto) = {
  let m = label("m" + str(x))
  let n = label("n" + str(x))
  (
    node((x, 0),
      if mood != none [ *#name* \ #text(16pt, smiley.at(mood)) ] else [ *#name* ],
      fill: if mood != none { colors.at(mood) } else { colors.neutral },
      corner-radius: 4pt, inset: 7pt, width: 30mm, name: m),
    node((x, 1),
      box(width: 100%, height: note-h, align(top + left, note)),
      stroke: (dash: "dashed", paint: gray), corner-radius: 3pt,
      inset: 5pt, width: 30mm, name: n),
    edge(m, n, "-", stroke: gray),
  )
}

// A grey, non-module endpoint (raw sensor data / rest of pipeline).
#let endpoint(x, name, desc) = node((x, 0),
  [*#name* \ #emph(text(8pt, desc))],
  fill: colors.grey, corner-radius: 4pt, inset: 7pt, width: 28mm,
  name: label("m" + str(x)))

// Continuous arrows joining boxes m0..mn along the pipeline.
#let arrows(n) = range(n).map(i =>
  edge(label("m" + str(i)), label("m" + str(i + 1)), "-|>"))

// Assemble a full pipeline: grey left endpoint, module boxes with notes, grey
// right endpoint, arrows. All note boxes share a measured height so they line
// up at their top edges.
#let pipeline(left-end, modules, right-end) = context {
  let inner = 30mm - 10pt
  let note-h = calc.max(..modules.map(m => measure(box(width: inner, m.note)).height))
  let body = modules.enumerate().map(((i, m)) =>
    item(i + 1, m.name, m.note, mood: m.at("mood", default: none), note-h: note-h))
  diagram(
    spacing: (6mm, 8mm),
    endpoint(0, left-end.name, left-end.desc),
    ..body.flatten(),
    endpoint(modules.len() + 1, right-end.name, right-end.desc),
    ..arrows(modules.len() + 1),
  )
}

// --- diagram ----------------------------------------------------------------

#pipeline(
  (name: "raw sensor data", desc: "mosaiced, unbalanced"),
  (
    (name: "white balance",
     note: likes([multipliers for the scene's light])),
    (name: "highlight reconstruction",
     note: likes([neutral neutrals])),
    (name: "demosaic",
     note: likes([neutral neutrals])),
    (name: "input color profile",
     note: likes([camera-reference (D65) multipliers])),
    (name: "color calibration",
     note: likes([well-defined data + the true scene light])),
  ),
  (name: "rest of pipeline", desc: "after color calibration"),
)

// https://typst.app/universe/package/fletcher

#import "@preview/fletcher:0.6.0" as fletcher: cetz, diagram, edge, node
#import fletcher.shapes: hexagon, house

#let blob(pos, label, tint: white, ..args) = node(
  pos,
  align(center, label),
  width: 28mm,
  fill: tint.lighten(60%),
  stroke: 1pt + tint.darken(20%),
  corner-radius: 5pt,
  ..args,
)

#let solid-marks-as-default = cetz.draw.set-style(fletcher-marks: (
  ">": (inherit: "solid", rev: false),
  "<": (inherit: "solid", rev: true),
))

#diagram(
  spacing: 15pt,
  edge-stroke: 1pt,
  edge-corner-radius: 5pt,
  mark-scale: 70%,
  solid-marks-as-default,

  blob((0, 1), [Add & Norm], tint: yellow, shape: "hexagon"),
  edge(),
  blob((0, 2), [Multi-Head\ Attention], <mha>, tint: orange),
  blob((0, 4), [Input], <in>, shape: "house", angle: 30deg, width: auto, tint: red),

  edge(<in>, <mha>, "->"),
  edge(<in>, "->", (to: <mha>, rel: (+15pt, 0)), corner: "|-|"),
  edge(<in>, "->", (to: <mha>, rel: (-15pt, 0)), corner: "|-|"),

  edge((0, 4), "l,uuu,r", "-->"),
  edge((0, 1), (0, 0.35), "r", (1, 3), "r,u", "->"),
  edge((1, 2), "d,rr,uu,l", "-->"),

  blob((2, 0), [Softmax], tint: green),
  edge("<-"),
  blob((2, 1), [Add & Norm], tint: yellow, shape: "hexagon"),
  edge(),
  blob((2, 2), [Feed\ Forward], tint: blue),
)

#diagram(
  node-fill: teal.lighten(40%),
  node-stroke: 0.7pt + black,
  node((0, 1), [0], name: "0", extrude: (0, 3), outset: 3 * .7pt),
  node((0, 0), [1], name: "1"),
  node((1, 1), [2], name: "2"),
  node((2, 1), [3], name: "3"),
  node((1, 0), [4], name: "4"),
  node((2, 0), [5], name: "5"),

  edge(<0>, <1>, $b$, "->"),
  edge(<0>, <2>, $a$, "->"),
  edge(<1>, $a$, "->", loop: top),
  edge(<1>, <4>, $a$, "->"),
  edge(<2>, <3>, label: ($a$, (body: $b$, side: bottom)), "harpoon=harpoon'"),
  edge(<2>, <4>, $b$, "->"),
  edge(<3>, $a$, "->", loop: right),
  edge(<4>, <0>, $a$, "->"),
  edge(<4>, <5>, label: ($a$, (body: $b$, side: bottom)), "harpoon=harpoon'"),
  edge(<5>, $b$, "->", loop: right),
)

#let bent-edge(from, to, ..args) = {
  let midpoint = (from, 50%, to)
  let vertices = (
    from,
    (from, "|-", midpoint),
    (midpoint, "-|", to),
    to,
  )
  edge(..vertices, "-|>", ..args)
}

#diagram(
  node-stroke: luma(80%),
  edge-corner-radius: none,
  spacing: (10pt, 20pt),

  // Nodes
  node((1.5, 0), [*Entrate\ pubblicitarie*], name: <a>),
  node((0.5, 1), [*Numero di\ impression*], name: <b>),
  node((2.5, 1), [*Guadagno medio\ per impression*], name: <c>),

  node((0, 2), [*Traffico\ sul sito*], name: <d>),
  node((1, 2), [*Impression/\ visitatori*], name: <e>),

  node((2, 2), [*Modalità\ di vendita*], name: <f>),
  node((3, 2), [*Tipo di\ posizionamento*], name: <g>),

  // Edges
  bent-edge(<a>, <b>),
  bent-edge(<a>, <c>),
  bent-edge(<b>, <d>),
  bent-edge(<b>, <e>),
  bent-edge(<c>, <f>),
  bent-edge(<c>, <g>),
)

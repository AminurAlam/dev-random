#set page(margin: 0.2cm)
#show figure: set block(breakable: true)

#let title-case(string) = {
  if type(string) == str {
    string.replace(regex("[A-Za-z]+('[A-Za-z]+)?"), word => (
      upper(word.text.first()) + lower(word.text.slice(1))
    ))
  } else { string }
}

#let img(path, width, caption) = {
  box()[
    #image("assets/" + path, width: width)
    #v(-9pt)
    #align(center, title-case(caption))
  ]
}

#set align(left)

#table(
  inset: 2pt,
  columns: 4,
  stroke: 0pt,
  img("7.1.png", 100%, "Original"),
  img("7.2.png", 100%, "Point Detection"),
  img("7.3.png", 100%, "Horizontal Line Detection"),
  img("7.4.png", 100%, "Vertical Line Detection"),
)
#table(
  inset: 2pt,
  columns: 4,
  stroke: 0pt,
  img("8.1.png", 100%, "Original"),
  img("8.2.png", 100%, $|G_x|$),
  img("8.3.png", 100%, $|G_y|$),
  img("8.4.png", 100%, $|G_x|+|G_y|$),
)
#table(
  inset: 2pt,
  columns: 4,
  stroke: 0pt,
  img("9.1.png", 100%, "Laplacian operator"),
  img("9.2.png", 100%, "Sobel edge detector"),
  img("9.3.png", 100%, "Mar-Hildreth edge detector"),
  img("9.4.png", 100%, "Canny edge detector"),
)

#table(
  inset: 4pt,
  columns: 3,
  stroke: 0pt,
  img("6.1a.png", 100%, "Original"),
  img("6.2a.png", 100%, [ILPF]),
  img("6.3a.png", 100%, [GHPF]),

  img("6.1b.png", 100%, "Original spectrum"),
  img("6.2b.png", 100%, [ILPF Spectrum]),
  img("6.3b.png", 100%, [GHPF Spectrum]),
)


#table(
  columns: (60%, 35%),
  column-gutter: 10pt,
  align: center + horizon,
  stroke: 0pt,
  img("4.1.svg", 100%, ""), img("5.png", 100%, ""),
  img("4.2.svg", 100%, ""), img("mia.png", 90%, ""),
  rotate(img("10.png", 100%, "")), img("ykk.jpg", 80%, ""),
  img("wha.png", 100%, ""),
)


// #pagebreak()

// #set align(center + horizon)

// #table(
//   columns: 3,
//   stroke: 0pt,
//   img("hana.jpg", 6cm, "original image"),
//   img("1.b.Gra.png", 6cm, "gray image"),
//   img("3.ori.png", 6cm, "original"),

//   img("1.a.Blu.png", 6cm, "blue channel"),
//   img("1.a.Grn.png", 6cm, "green channel"),
//   img("1.a.Red.png", 6cm, "red channel"),

//   img("2.0.gray.png", 6cm, "original"),
//   img("2.a.neg.png", 6cm, "negative"),
//   img("2.b.log.png", 6cm, "log transformation"),

//   [],
//   img("2.c.bin.png", 6cm, "binirization"),
//   img("2.d.hist.png", 6cm, "histogram equalization"),

//   img("3.a.med.png", 6cm, "median filter"),

//   img("3.b.max.png", 6cm, "max filter"),
//   img("3.b.min.png", 6cm, "min filter"),
//   img("3.c.smo.png", 6cm, "image smoothening"),

//   img("3.d.lap.png", 6cm, "laplacian operator"),
//   img("3.e.sharp.png", 6cm, "sharpening"),
// )

// #grid(
//   columns: 2,
//   gutter: 0pt,
//   rotate(270deg, image("assets/bit.svg", width: 200%)),
//   rotate(270deg, image("assets/plot.svg", width: 200%)),
// )

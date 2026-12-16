#let max-outline-width = 14.0cm

#show outline.entry: it => if measure(it.body()).width > max-outline-width {
  link(
    it.element.location(),
    it.indented(it.prefix(), {
      box(
        width: max-outline-width,
        clip: true,
        block(width: 1000cm, it.body()),
      )
      box(width: 1fr, it.fill)
      it.page()
    }),
  )
} else {
  it
}

#outline()

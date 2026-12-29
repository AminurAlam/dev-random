// #import "/typst/snippets/note.typ": *
// #show: template.with("Title")

#let template(title, depth: 2, body) = {
  let to-string(it) = {
    if type(it) == str {
      it
    } else if type(it) != content {
      str(it)
    } else if it.has("text") {
      it.text
    } else if it.has("children") {
      it.children.map(to-string).join()
    } else if it.has("body") {
      to-string(it.body)
    } else if it == [ ] {
      " "
    }
  }

  set page(height: auto)
  // not needed since we dont break on pages
  // show table: set block(breakable: false)
  // show raw: set block(breakable: false)
  // show par: it => block(breakable: false, it)
  set page(margin: 25pt)
  set par(justify: false)
  set text(1.35em)
  set math.mat(delim: "[")

  show link: it => text(fill: blue, underline(it))

  show heading.where(level: 1): it => if (
    to-string(it.body).match(regex("[a-z]")) != none
  ) {
    it
  } else {
    pagebreak()
    it
  }

  show raw: it => {
    if it.block {
      block(
        fill: rgb("#f4f4f5"),
        inset: 8pt,
        radius: 4pt,
        width: 100%,
        it,
      )
    } else {
      highlight(
        fill: rgb("#f4f4f5"),
        stroke: rgb("#f4f4f5").darken(10%),
        top-edge: 1em,
        bottom-edge: -0.3em,
        extent: 2pt,
        radius: 5pt,
        it,
      )
    }
  }

  v(20pt)
  align(center, text(2em, strong(title)))

  show outline.entry: it => if (repr(it.element.body).match("[GROUP ") != none) {
    v(15pt)
    text(1.4em, strong(it))
  } else {
    it
  }

  outline(depth: depth)

  body
}

#let horizontalrule = line(start: (25%, 0%), end: (75%, 0%))

#let st = $sin theta$
#let ct = $cos theta$
#let dx = $Delta x$
#let dy = $Delta y$

#let sumin = $sum_(i=1)^n$
#let max = $"max" thick thick$
#let argmax = $"argmax" thick thick$
#let argmin = $"argmin" thick thick$

// https://sitandr.github.io/typst-examples-book/book/typstonomicon/try_catch.html
// https://github.com/typst/typst/issues/7599#issuecomment-3670866651
// https://github.com/typst/typst/pull/7556
// TODO: fix always showing 404
#let img(path, width: auto, caption: [], numbering: none) = context {
  let path-label = label(path)
  let first-time = query((context {}).func()).len() == 0
  if first-time or query(path-label).len() > 0 {
    align(center, figure(
      [#image("../" + path, width: width)#path-label],
      numbering: numbering,
      caption: caption,
    ))
  } else {
    align(center, rect(
      stroke: 1pt,
      align(center + horizon, "404 not found"),
    ))
  }
}




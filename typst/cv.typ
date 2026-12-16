// https://blog.lvmbdv.dev/posts/tests-for-a-pdf/

#set page(margin: (x: 50pt, y: 40pt))
#set text(ligatures: false, font: "Noto Sans")
#set columns(gutter: 50pt)
#set table(stroke: 0pt)
#set table.hline(stroke: 1pt)
#show link: it => text(fill: blue, underline(it))

#let data = toml("assets/details.toml")
#let logo(path, height: 1.5em) = box(image(
  "assets/" + path + ".svg",
  height: height,
))

#align(center)[
  #text(2.1em)[Aminur Alam]
  #v(-10pt)
  #table(
    columns: (auto, 40%, auto, 40%),
    align: (center, left + horizon, center, left + horizon),
    inset: 4pt,

    logo("mail", height: 2.5em),
    link("mailto:aminuralam32@gmail.com"),
    logo("web", height: 2em),
    link("https://aminuralam.github.io/")[aminuralam.github.io],

    logo("cb", height: 2em),
    link("https://codeberg.org/AminurAlam")[codeberg.org/AminurAlam],
    logo("gh", height: 2em),
    link("https://github.com/AminurAlam")[github.com/AminurAlam],
  )
  #line(length: 110%)
]

#v(15pt)

#grid(
  columns: (55%, auto),
  gutter: 10pt,
  [
    = Projects
    #let gh = "https://github.com/"
    #let cb = "https://codeberg.org/"

    #table(
      columns: 2,
      align: (right, left + horizon),
      logo("lua", height: 1.4em),
      link(gh + "AminurAlam/yazi-plugins")[Plugins for file manager],

      logo("py", height: 1.2em),
      link(gh + "AminurAlam/musicbrainzpy")[Image downloader for music],

      [], link(gh + "AminurAlam/dev-random")[programming language guide and notes],

      logo("kotlin", height: 1.0em),
      link(gh + "AminurAlam/date")[Android calendar application],

      [#logo("js", height: 1.2em) #logo("c", height: 1.2em)],
      link(cb + "AminurAlam/tree-sitter-kanata")[tree-sitter-kanata],

      [#logo("js", height: 1.2em) #logo("c", height: 1.2em)],
      link(cb + "AminurAlam/tree-sitter-newsraft")[tree-sitter-newsraft],

      [#logo("js", height: 1.2em) #logo("c", height: 1.2em)],
      link(cb + "AminurAlam/tree-sitter-zathurarc")[tree-sitter-zathurarc],
    )

    = Programming Languages

    #grid(
      columns: 2,
      gutter: 0pt,
      table(
        columns: 2,
        align: (right, left + horizon),
        logo("py"), [Python],
        logo("lua"), [Lua],
        logo("cpp"), [C/C++],
        logo("html-css"), [HTML/CSS],
      ),
      table(
        columns: 2,
        align: (right, left + horizon),
        logo("ferris"), [Rust],
        logo("bash"), [Shell/Bash],
        logo("typst"), [Typst/LaTeX],
        logo("js"), [JavaScript],
      ),
    )
  ],
  [
    = Interests
    - Free and Open Source Software
    - Linux
    - UI/UX designing
    - CLI Tools
    - Decentralization
    - Package management

    = Tools
    - vim (text editor)
    - git (version control system)
    - ssh (remote access)

    = Human Languages
    - English (Fluent)
    - Hindi (Native)
    - Bengali (Fluent)
    - Japanese (Reading)
  ],
)

#v(15pt)

= Education

#table(
  columns: 3,
  table.hline(),
  [*Years*], [*Course*], [*Score*],
  table.hline(),
  ..data.edu.flatten().map(x => eval(x, mode: "markup")),
  table.hline(),
)

#v(15pt)

= Certifications and Workshops attended

#list(..data.cert.map(x => eval(x, mode: "markup")))

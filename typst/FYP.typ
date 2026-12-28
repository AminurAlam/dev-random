#import "snippets/slides.typ": *

#show: touying-au-community.with(
  config-info(
    title: [Medicine Pricing Platform],
    subtitle: [Final Year Project],
    author: [
      BCA233009 #h(4pt) Shahid Salim \
      BCA233010 #h(4pt) Aminur Alam \
      BCA233015 #h(4pt) Md Asraf \

      Supervisor: Assistant Prof. MD Azharuddin
    ],
    date: none, // datetime.today(),
    institution: [Aliah University],
    department: [Department of Engineering],
  ),
)

#import "@preview/fletcher:0.5.8" as fletcher: diagram, edge, node
#import fletcher.shapes: hexagon, house

#let blob(pos, label, tint: white, ..args) = node(
  pos,
  align(center, label),
  width: 25mm,
  fill: tint.lighten(60%),
  stroke: 1pt + tint.darken(20%),
  corner-radius: 5pt,
  ..args,
)

#set text(1.3em)
#let pause = none

#title-slide()

= introduction

== problems faced

- Widespread price variation
- Comparison of prices if time consuming
- Confusing pack sizes
- Overlooked affordable options

== solutions

- A database of medicine prices
- Brings together various platforms
- Makes it easy to compare prices

// == why it is a good idea

// - Clear, relatable, real-world impact
// - Strong core software engineering concepts
// - Actionable data modeling challenge

== project objectives

- Centralized price database
- Unit-price normalization
- Regular updates & historical prices
- Scalable architecture
  - Add new websites easily
  - Let new retailers upload data easily

== challenges

- Data-sourcing
  #pause
  - Using a simulated/curated dataset
  - Scraping and caching websites
  - Crowd-sourcing/official datasets

#pause
- Regulatory and medical sensitivity
  #pause
  - We don't store any personal data, we only provide listings

#pagebreak()

#pause
- Historical price trend tracking
  #pause
  - Will take few months of data scraping

#pause
- Scraping/bot protection
  #pause
  - Rate limit scraping
  - Simulate real browser using #link("https://pptr.dev/")[Puppeteer]

= implementation

== data sources

- Manual entry
  - By users/retailers

[TODO: image of form]

- Web scraping
  - Dedicated scrapers for popular websites
  - Automated scraping for new websites

[TODO: image of website and data]

== data storage and query

All the data is stored in a database that is accessible through an API

available operations are:
- / query: find medicines
- / list sources: gives list of pharmacies
- / add data: add prices
- / update: update prices

= description

== data addition

#figure(diagram(
  spacing: 60pt,
  cell-size: (8mm, 10mm),
  edge-stroke: 3pt,
  edge-corner-radius: 5pt,
  mark-scale: 70%,
  blob((0, 1), image("assets/shop.svg")),
  edge((0, 1), (1, 0.5), "->", label: []),
  blob((0, 0), image("assets/users.svg")),
  edge((0, 0), (1, 0.5), "->", label: []),
  blob((1, 0.5), image("assets/webpage.svg")),
  edge((1, 0.5), (2, 0.5), "->", label: []),
  blob((2, 0.5), image("assets/db.svg")),
  edge((2, 0.5), (3, 0.5), "<-", label: []),
  blob((3, 0.5), image("assets/website.svg")),
  // edge((0, 1), (1, 1)),
  // edge((0, 2), (1, 1)),
))

== search flow

#v(25%)
#figure(diagram(
  spacing: 100pt,
  cell-size: (8mm, 10mm),
  edge-stroke: 3pt,
  edge-corner-radius: 5pt,
  mark-scale: 70%,

  blob((0, 0), image("assets/users.svg")),
  edge((0, 0), (1, 0), "->", label: [query]),
  blob((1, 0), image("assets/webpage.svg")),
  edge((1, 0), (2, 0), "<->", label: []),
  blob((2, 0), image("assets/db.svg")),
  edge((2, 0), (3.7, 0), "<->", label: [if not cached]),
  blob((3.7, 0), image("assets/website.svg")),
  // blob((0, 1), image("assets/shop.svg")),
  // edge((0, 1), (1, 1)),
  // edge((0, 2), (1, 1)),
))


== user interface

The website will allow users to
- search by name
- sort by price/quantity
- filter by retailers

= epilogue

== learning outcomes

- DB management
  - Python + sqlite DB
- API implementation
  - Python
- UI Design
  - NextJS

== future work

- reminders when price lowers
- bookmark search results that you frequently buy
- read prescription and fetch prices
- historical price tracking

== sources

#end-slide()






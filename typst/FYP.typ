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

// https://raw.githubusercontent.com/typst/packages/main/packages/preview/fletcher/0.5.8/docs/manual.pdf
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

== dfd

#let entity(pos, body, name: none) = node(
  pos,
  align(center, strong(body)),
  name: name,
  shape: rect,
  width: 5.4cm,
  height: 2.3cm,
  fill: rgb("#e2f1f3"),
  stroke: 1.2pt + rgb("#3b7c87"),
  inset: 6pt,
)

#let process(pos, num, title, name: none) = node(
  pos,
  align(center, text(0.8em, title)),
  name: name,
  shape: rect,
  corner-radius: 6pt,
  width: 4.8cm,
  height: 3.5cm,
  fill: rgb("#fce6c9"),
  stroke: 1.2pt + rgb("#c4812f"),
  inset: 6pt,
)

#let store(pos, id, title, name: none) = node(
  pos,
  align(left)[#strong[#id:] #title],
  name: name,
  shape: rect,
  width: 3.8cm,
  height: 0.95cm,
  fill: rgb("#e5edd9"),
  stroke: (
    top: 1.1pt + rgb("#5e803f"),
    bottom: 1.1pt + rgb("#5e803f"),
    left: 2.5pt + rgb("#5e803f"),
    right: 0pt,
  ),
  inset: (x: 8pt, y: 5pt),
)

#let lbl(body) = text(size: 9.2pt, fill: rgb("#0f172a"), body)

#diagram(
  spacing: (5.7cm, 1.8cm),
  node-stroke: 1pt,
  mark-scale: 80%,

  // Nodes
  entity((0, 0), [Consumer], name: <con>),
  entity((0, 1.5), [External Mapping API], name: <map>),
  process(
    (1, 0.75),
    [0.0],
    [MediCompare System],
    name: <sys>,
  ),
  entity((2, 0), [Pharmacy User/Merchant], name: <mer>),
  entity((2, 1.5), [Administrator], name: <adm>),

  // Consumer <-> System
  edge(
    <con>,
    <sys>,
    "->",
    bend: -3deg,
    label: lbl[Search Medicine],
    label-side: right,
  ),
  edge(
    <sys>,
    <con>,
    "->",
    bend: -3deg,
    label: lbl[Matched Offers],
    label-side: right,
  ),

  // Map API <-> System
  edge(
    <sys>,
    <map>,
    "->",
    bend: 3deg,
    label: lbl[Location],
    label-side: left,
  ),
  edge(
    <map>,
    <sys>,
    "->",
    bend: 3deg,
    label: lbl[Tile Data],
    label-side: left,
  ),

  // Merchant <-> System
  edge(
    <mer>,
    <sys>,
    "->",
    bend: 3deg,
    label: lbl[CSV Catalogue\ & Stock],
    label-side: left,
  ),
  edge(
    <sys>,
    <mer>,
    "->",
    bend: 3deg,
    label: lbl[Store Profile],
    label-side: left,
  ),

  // Admin <-> System
  edge(
    <adm>,
    <sys>,
    "->",
    bend: -3deg,
    label: lbl[Moderation],
    label-side: right,
  ),
  edge(
    <sys>,
    <adm>,
    "->",
    bend: -3deg,
    label: lbl[Reports, Audit Logs],
    label-side: right,
  ),
)

// =====================================================================
// LEVEL 1: DETAILED DATA FLOW DIAGRAM
// =====================================================================
// #diagram(
//   spacing: (2.6cm, 1.55cm),
//   edge-stroke: 0.75pt + rgb("#334155"),
//   mark-scale: 75%,

//   // External Entities
//   entity((0, 0), [Consumer], name: <l1_con>),
//   entity((0, 3), [External\ Map API], name: <l1_map>),
//   entity((4.2, 0), [Pharmacy User\ (Merchant)], name: <l1_mer>),
//   entity((4.2, 3), [Administrator], name: <l1_adm>),

//   // Processes
//   process((1.1, 0), [1.0], [Search Medicines\ & Attributes], name: <p1>),
//   process((1.1, 1.15), [2.0], [Compare Prices &\ Calculate Savings], name: <p2>),
//   process(
//     (1.1, 2.3),
//     [3.0],
//     [Locate Pharmacies &\ Calculate Distance],
//     name: <p3>,
//   ),
//   process(
//     (3.2, 1.0),
//     [4.0],
//     [Manage Catalogue,\ Prices & Inventory],
//     name: <p4>,
//   ),
//   process(
//     (3.2, 2.2),
//     [5.0],
//     [Moderate Matches &\ Administer System],
//     name: <p5>,
//   ),
//   process((2.15, 3.15), [6.0], [Process Discrepancy\ Reports], name: <p6>),

//   // Data Stores
//   store((2.15, 0), [D1], [Medicines & Ingredients], name: <d1>),
//   store((2.15, 0.75), [D3], [Offers & Price Obs.], name: <d3>),
//   store((2.15, 1.45), [D4], [Inventory Observations], name: <d4>),
//   store((2.15, 2.25), [D2], [Pharmacies & Membership], name: <d2>),
//   store((3.2, 3.15), [D5], [Discrepancy Reports], name: <d5>),
//   store((4.2, 1.6), [D6], [Audit Logs & History], name: <d6>),

//   // --- Consumer flows ---
//   edge(<l1_con>, <p1>, "->", label: lbl[Search Query]),
//   edge(<p1>, <d1>, "<->", label: lbl[Query / Matches]),
//   edge(
//     <l1_con>,
//     <p2>,
//     "->",
//     bend: -3deg,
//     label: lbl[Medicine ID,\ Distance Pref.],
//     label-side: right,
//   ),
//   edge(
//     <p2>,
//     <l1_con>,
//     "->",
//     bend: --3deg,
//     label: lbl[Comparison\ Results],
//     label-side: left,
//   ),
//   edge(
//     <l1_con>,
//     <p3>,
//     "->",
//     bend: 3deg,
//     label: lbl[Locality / Coords],
//     label-side: right,
//   ),
//   edge(
//     <l1_con>,
//     <p6>,
//     "->",
//     bend: 20deg,
//     label: lbl[Inaccurate Price /\ Stock Report],
//     label-side: right,
//   ),

//   // --- Geospatial flows ---
//   edge(<l1_map>, <p3>, "->", label: lbl[Geocoding /\ Tile Data]),
//   edge(<p3>, <d2>, "<->", label: lbl[Read Pharmacies]),
//   edge(
//     <p3>,
//     <p2>,
//     "->",
//     label: lbl[Distances &\ Verified Stores],
//     label-side: left,
//   ),

//   // --- Comparison flows ---
//   edge(<d3>, <p2>, "->", label: lbl[Eligible Offers]),
//   edge(<d4>, <p2>, "->", label: lbl[Stock Status]),

//   // --- Merchant flows ---
//   edge(<l1_mer>, <p4>, "->", label: lbl[CSV Upload,\ Price & Stock]),
//   edge(<p4>, <d3>, "->", label: lbl[Validate & Write]),
//   edge(<p4>, <d4>, "->", label: lbl[Update Stock]),
//   edge(<p4>, <d6>, "->", label: lbl[Provenance Log]),
//   edge(<p4>, <p5>, "->", label: lbl[Ambiguous Matches]),

//   // --- Admin flows ---
//   edge(<l1_adm>, <p5>, "->", label: lbl[Verify Pharmacy,\ Resolve Matches]),
//   edge(<p5>, <d1>, "->", bend: -14deg, label: lbl[Canonical Edits]),
//   edge(<p5>, <d2>, "->", label: lbl[Verification Status]),
//   edge(<p5>, <d6>, "->", label: lbl[Admin Audit Log]),
//   edge(<p5>, <d5>, "->", label: lbl[Moderation Status]),

//   // --- Discrepancy Report flows ---
//   edge(<p6>, <d5>, "->", label: lbl[Store Report]),
//   edge(<p6>, <p5>, "->", label: lbl[Route for Review]),
// )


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






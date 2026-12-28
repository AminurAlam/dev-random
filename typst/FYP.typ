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

#set text(1.3em)
// #let pause = none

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

all the data is stored in a database that is accessabel through an API

available operations are:
- / query: find medicines
- / list sources: gives list of pharmacies
- / add data: add prices
- / update: update prices

== learning outcomes

- API implementation
- DB management
- UI Design

== technology used

- Python
- NextJS

== future work

- actual store and delivery

- read prescription and fetch prices

== sources

#end-slide()






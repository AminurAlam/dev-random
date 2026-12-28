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

#title-slide()

== Problem Statement

- Widespread price variation
- Comparison of prices if time consuming
- Confusing pack sizes
- Overlooked affordable options
- Proposed solution
- Core system value

== Why It Is a Good Idea (Strengths)

- Clear, relatable real-world impact
- Strong core software engineering concepts
- Actionable data modeling challenge

== Project Objectives

- Centralized price database
- Unit-price normalization
- Prices directly from retailers and websites
- Reliable updates & history
- Scalable architecture

== Challenges

- data-sourcing
  - using a simulated/curated dataset
  - crowd-sourcing/official datasets
  - live scraping and caching

- Regulatory and medical sensitivity
  - we don't store any personal data, we only provide listings

#pagebreak()

- historical price trend tracking
  - will take few months of data scraping

- price-per-unit normalization

- location-aware cost comparison
  - scoped to city

== Data Sources

- manual entry

- web scraping
  - dedicated scrapers for popular websites
  - automated scraping for new websites

== Learning Outcomes

- API implementation
- DB management
- UI Design

== Technology used

- Python
- NextJS

== Future Work

- actual store and delivery

- read prescription and fetch prices

== Sources

#end-slide()






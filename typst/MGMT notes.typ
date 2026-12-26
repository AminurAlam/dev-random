#import "snippets/note.typ": *

#show outline.entry: it => if (repr(it.element.body).match("[GROUP ") != none) {
  v(15pt)
  text(1.4em, strong(it))
} else {
  it
}

#show: template.with("MGMT", depth: 1)

#pagebreak()

= GROUP PRE

= QUE

== 5 Marks Questions

+ Demand & Supply Forecasting & their factors.
+ Dimensions of Quality for goods & services.
+ Economic Order Quantity (EOQ): Explain purpose & meaning.
+ Purpose & Meaning of ABC & VED Inventory Analysis (From Operations & Supply Chain):
  - Explain meaning & 2 purposes.
  - ABC Analysis:
    - Class A: High value, low share of items.
    - Class B: Moderate value & share.
    - Class C: Low value, high share.
  - VED Analysis (Vital, Essential, Desirable):
    - V (Vital): Items whose absence immediately halts production, breaks equipment,
      & cannot be substituted. They require high safety stock, continuous monitoring,
      & backup suppliers.
    - E (Essential): Items whose absence causes noticeable inefficiency, temporary
      slowdown, or higher repair cost, though operations can keep running for a short
      time. They require moderate safety stock & regular review.
    - D (Desirable): Items whose absence causes little to no immediate disruption;
      operations continue normally while waiting for replenishments. They need
      minimal safety stock & can be ordered as needed.
+ Factors of Production (Explain the factors if it is of 5 marks).
+ Break-even Point.
+ Quantity demanded to a change
+ Recruitment & Selection: Differences.
+ Steps of the Selection Process.
+ Maslow's Theory.
+ Difference between Mass, Batch & Project Production: Definition, examples, & 4
  differences.
+ Selling & Marketing: Differences.
+ 4 Elements of the Marketing Mix.

== 10 Marks Questions (Around 3 pages)

+ Nature & Significance of Economics in Engineering & Technology.
+ Explain Demand Elasticity, Cost-Benefit Analysis, Present Worth Analysis,
  Break-Even Analysis, & Budgetary Control.
+ Major Functions of Management.
+ Importance of Organizational Behaviour (All theories).
+ Motivation (All theories).
  - Tip: Make a comparison chart if asked for all Motivation Theories.
+ Functions of HRM.
+ Process & Importance of: Performance Appraisal, Training, Industrial Relations, and
  Collective Bargaining.
  - Note: Write 2 points of importance & don't explain the process if asked alongside
    HRM.
+ TQM (Total Quality Management): Principles, benefits, & criticism (5 marks).
  - Explain how Control Charts, Acceptance Sampling, & Quality Circles contribute to
    quality improvement (5 marks).
+ Production Management (All theories).
+ Marketing Mix & its approaches.
+ SWOT Analysis, BCG Matrix, & McKinsey Matrix: Include diagrams & matrices.
+ Explain the purpose of EOQ (transcribed from "80" / inventory context) & Selective
  Inventory Control Techniques.

#pagebreak()

#let True = sym.ballot.check.heavy
#let False = sym.ballot

= GROUPED QUE


== Organizational Behavior (OB)

/ main:
  - #False Major Functions of Management (10 marks)
  - #True Importance of Organizational Behaviour (all theory) (10 marks)
  - #True Functions of HRM (10 marks)
/ Human Resource Management (HRM):
  - #True Performance Appraisal, Training, Industrial Relations & Collective
    Bargaining process & importance \
    (write 2 importance points and don't over-explain if asked alongside HRM) (10
    marks)
  - #True Maslow's Hierarchy/Theory (4/5 marks)
  - #True Motivation (all theory) make a comparison chart if asked for all motivation
    theories (10 marks)
  - #True Recruitment & Selection differences (4/5 marks)
  - #True Steps of the Selection Process (4/5 marks)

== Economics

/ main:
  - #True Demand & Supply Forecasting and their factors (4/5 marks)
  - #True Factors of Production explain the factors if the question is for 5 marks
    (4/5 marks)
  - #False Quantity Demanded vs. Change in Demand (OCR reads "Quantitip denianded to
    a chiarige") (4/5 marks)
  - #False Nature & Significance of Economics in Engineering & Technology (10 marks)
/ Financial Management & Cost Analysis:
  - #True Break-Even Point (4/5 marks)
  - #True Demand Elasticity, Cost-Benefit Analysis, Present Worth Analysis,
    Break-Even Analysis & Budgetary Control (10 marks)
/ Materials & Inventory Management:
  - #True Economic Order Quantity (EOQ) explain purpose & meaning (4/5 marks)
  - #False ABC & VED Inventory Analysis explain meaning & 2 purposes (from Operations
    & Supply Chain) (4/5 marks)
  - #False Purpose of EOQ / Selective Inventory Control Techniques (OCR reads "280 &
    Selective Inventory Control Techniques") (10 marks)
/ Production & Operations Management:
  - #False Mass, Batch & Project Production differences (definition, examples, 4
    differences) (4/5 marks)
  - #False Production Management (all theory) (10 marks)
/ Quality Management:
  - #False Dimensions of Quality for goods & services (4/5 marks)
  - #False Total Quality Management (TQM) principles, benefits & criticism (5
    marks)\; explain how continuous quality improvement works (5 marks OCR partially
    unclear: "contienbart to quality impling improvemes")

== Marketing
- #False Selling & Marketing differences (4/5 marks)
- #False 4 Elements of the Marketing Mix (4/5 marks)
- #False Marketing Mix & its Approaches (10 marks)
- #False SWOT Analysis, BCG Matrix & McKinsey Matrix diagrams and matrices (10 marks)

#pagebreak()

= GROUP OB
#include "MGMT OB notes.typ"

= GROUP ECO
#include "MGMT ECONOMICS notes.typ"

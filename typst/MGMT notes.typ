// #import "@preview/catppuccin:1.0.1": catppuccin, flavors
// #show: catppuccin.with(flavors.macchiato)
#import "@preview/lilaq:0.7.0" as lq
#import "snippets/note.typ": *
#show: template.with("MGMT", depth: 1)

// #show strong: it => text(flavors.macchiato.colors.mauve.rgb, it)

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
+ Explain the purpose of EOQ and Selective Inventory Control Techniques.

#{
  show heading: none
  heading[GROUP OB]
}

= MAJOR FUNCTIONS OF MANAGEMENT [10]

1. / Introduction (What Management Does ):
    Management is the process of getting work done efficiently and effectively
    through and with other people to achieve organizational goals. Across classic
    management frameworks (such as Henri Fayol's administrative functions and Koontz
    & O'Donnell's managerial functions), managers carry out five core functions
    (Planning, Organizing, Staffing, Directing (Leading), and Controlling) while
    Coordinating runs through all of them to keep efforts aligned. \
    Rather than happening in rigid isolation, these functions form a continuous
    cycle: plans guide structure and hiring, leadership mobilizes teams, and controls
    feed back lessons into future plans.
+ / Planning:
    Planning is deciding in advance what is to be done, why it is needed, when and
    how it will be executed, and who is responsible. It bridges the gap between where
    an organization currently stands and where it wants to go.
    / Key Activities: Setting objectives and targets, forecasting demand or market
      shifts, evaluating alternative courses of action, preparing budgets and
      schedules, and identifying risks or contingencies.
    / Importance: Gives clear direction, reduces guesswork and wasted effort, sets
      benchmarks for control, and forces managers to look ahead rather than merely
      reacting to crises.
    / Example: Before a festive retail season, an operations and sales team sets
      target unit volumes, allocates promotional spend, plans warehouse stock builds,
      and establishes contingency suppliers in case a shipping route is delayed.
+ / Organizing:
    Organizing involves establishing the structure of roles, responsibilities,
    authority relationships, and resource allocations needed to carry out the plan
    smoothly.
    / Key Activities: Grouping tasks into jobs and departments (functional, product,
      geographic, or matrix structures), defining reporting lines and span of
      control, delegating authority alongside accountability, and allocating budgets,
      equipment, and workspace.
    / Importance: Prevents overlap and confusion over "who owns what," clarifies
      decision-making authority, and enables specialist coordination across teams.
    / Example: A growing SaaS company splits its single engineering team into
      dedicated squads for Core Platform, Integrations, and Customer Onboarding,
      assigning clear product and technical leads to each squad.
+ / Staffing:
    Staffing focuses on acquiring, deploying, training, appraising, and retaining the
    right human talent to fill roles across the organization.
    / Key Activities: Human resource planning, recruitment and selection, onboarding
      and orientation, training and skill development, performance appraisal,
      compensation/benefits administration, and career progression or succession
      planning.
    / Importance: Even the best strategy and org chart fail without capable, well-
      matched people; strong staffing improves productivity, morale, and retention
      while lowering turnover costs.
    / Example: When opening a new regional distribution center, management forecasts
      headcount needs, recruits warehouse supervisors and forklift operators, runs
      safety and WMS (warehouse management system) training, and sets clear shift
      performance metrics before launch.
+ / Directing (Leading):
    Directing (often termed Leading) is the interpersonal function of guiding,
    influencing, motivating, and communicating with employees so they willingly put
    forth high effort toward organizational goals.
    / Key Activities: Leadership and setting direction, motivating staff through
      financial and non-financial incentives, maintaining clear two-way
      communication, resolving conflicts, and coaching teams through change.
    / Importance: Plans and structures remain on paper until people act on them;
      effective directing turns policies into daily execution, builds trust, and
      sustains engagement during tough deadlines.
    / Example: During a tight ERP software rollout, a project manager holds short
      daily stand-ups to unblock issues quickly, explains why new workflows matter,
      recognizes overtime problem-solvers, and calms friction between IT and
      accounting teams.
+ / Controlling:
    Controlling is the systematic process of measuring actual performance against
    planned standards, spotting significant deviations, and taking corrective action.
    / Key Activities: Establishing performance standards (cost, quality, output,
      schedule, or financial KPIs), tracking actual results, comparing actuals with
      targets to spot variances, diagnosing root causes, and correcting operations or
      revising unrealistic standards.
    / Importance: Keeps execution on track, protects margins and quality, catches
      problems early before small defects become major losses, and informs better
      future planning.
    / Example: A manufacturing plant tracks daily scrap rates against a $2%$ target.
      When a shift's scrap jumps to $5%$, the supervisor traces it to a worn die on
      Press #3, schedules recalibration, and retrains operators on setup checks.
+ / Coordinating (The Integrating Thread):
    While often treated alongside or across the core functions, coordinating is the
    ongoing synchronization of people, departments, and timelines so different parts
    of the business move in harmony rather than working at cross-purposes.
    / Example: In launching a new consumer product, R&D finalizes specs, Procurement
      orders packaging, Production schedules runs, Logistics books freight, and
      Marketing times ad campaigns, coordination ensures ads do not go live when
      shelves are still empty.
+ / Summary & Conclusion:
    Together, Planning charts the course, Organizing builds the structure, Staffing
    puts the right people in place, Directing energizes and guides them, and
    Controlling verifies results and corrects course. Mastery of these interconnected
    functions allows managers to turn strategic intent into consistent, measurable
    performance.

= OB AND ITS IMPORTANCE [10]

Organizational Behaviour (OB) is the systematic study and careful application of
knowledge about how individuals and groups act within organizations. In the context
of Industrial Management which traditionally focuses on optimizing production
processes, machinery, supply chains, and operational efficiency OB serves as the
critical human-centric bridge.

While classical industrial engineering maximizes the efficiency of machines and
layouts, Organizational Behaviour maximizes the efficiency of the workforce operating
them. Without understanding human motivation, group dynamics, and leadership, even
the most technologically advanced manufacturing plant will suffer from high
absenteeism, labor unrest, quality defects, and operational bottlenecks.

== Importance of OB

/ Enhances Productivity and Efficiency: Applies motivational theories to design
  incentives and better working conditions, boosting output per labor hour and
  reducing waste.
/ Improves Skill Development and Retention: Analyzes job satisfaction and employee
  perception to lower turnover and absenteeism, keeping a stable, skilled workforce
  on the floor.
/ Maintains Industrial Relations: Equips managers with negotiation and
  conflict-resolution skills to minimize friction with unions, helping prevent
  strikes and slowdowns.
/ Enables Smooth Change Management: Uses frameworks like Lewin's and Kotter's models
  to reduce worker resistance and secure buy-in during automation, ERP, or process
  upgrades.
/ Strengthens Teamwork: Applies group dynamics to build cohesive cross-functional
  teams, improve coordination across departments, and break down operational silos.
/ Develops Adaptive Leadership: Helps supervisors shift from rigid, autocratic styles
  to situational or transformational leadership suited to modern shop-floor teams.
/ Promotes Safety and Reduces Stress: Cultivates a strong safety culture where
  workers feel comfortable reporting hazards, lowering fatigue, accident rates, and
  downtime.
/ Improves Communication and Decision-Making: Identifies barriers (like filtering or
  groupthink) so operational data flows accurately between the shop floor and
  management, reducing rework.
/ Drives a Quality Culture: Fosters ownership and accountability among frontline
  workers, making initiatives like TQM and Kaizen work effectively in practice.

= FUNCTIONS OF HRM [10]

The functions of Human Resource Management (HRM) are broadly divided into two main
categories: Managerial Functions (how HR managers run the department and lead people)
and Operative Functions (the day-to-day activities directly related to managing the
workforce).

== Managerial Functions

/ Planning: Forecasting manpower needs, identifying skill gaps, and aligning HR goals
  with business strategy.
/ Organizing: Structuring the HR department, defining roles, allocating budgets, and
  setting reporting lines.
/ Directing: Guiding, motivating, and leading employees through effective
  communication and supervision.
/ Controlling: Tracking HR metrics (like turnover and absenteeism) against targets
  and taking corrective action.

== Operative Functions

/ Hiring: Acquiring talent through job analysis, HR planning, recruitment, selection,
  placement, and onboarding.
/ Development: Building capabilities via training, executive development,
  career/succession planning, and performance appraisals.
/ Compensation/Reward: Ensuring fair, competitive pay through job evaluation,
  wage/salary administration, incentives, and benefits.
/ Protecting & Retaining: Supporting employees via health and safety standards,
  welfare facilities, and statutory social security.
/ Integration/Aligning: Building harmony through employee/union relations, grievance
  redressal, discipline, and engagement.
/ Separation/Managing Exits: Handling retirements, resignations, layoffs, and
  terminations smoothly with exit interviews and legal compliance.

= PERFORMANCE APPRAISAL, TRAINING, INDUSTRIAL RELATIONS, AND COLLECTIVE BARGAINING. [10]

Here is a detailed, exam-oriented breakdown of the Process and Importance of each of
the four core HRM & Industrial Management concepts, structured clearly for easy
revision and scoring high marks in an MBA examination.

== Performance Appraisal

Performance Appraisal is the systematic evaluation of an employee's current and
potential performance against pre-determined job standards.
#grid(
  gutter: 1fr,
  columns: 2,
  [
    === Process
    - Establish Performance Standards
    - Communicate Standards
    - Measure Actual Performance
    - Compare Actual vs.~Standards
    - Discuss the Appraisal (Feedback)
    - Initiate Corrective Action
  ],
  [
    === Importance
    - Compensation & Rewards
    - Training Needs Identification
    - Career & Succession Planning
    - Feedback & Motivation
    - Legal & Administrative Documentation
  ],
)

== Training (Training & Development)

Training is a structured, short-term educational process through which employees
acquire specific technical or behavioral skills to perform their current jobs
effectively.
#grid(
  gutter: 1fr,
  columns: 2,
  [
    === Process
    - Training Needs Analysis (TNA)
    - Set Training Objectives
    - Design the Program
    - Implement the Training
    - Evaluate Effectiveness
  ],
  [
    === Importance
    - Higher Productivity & Quality
    - Adaptability to Technology
    - Reduced Supervision & Accidents
    - Employee Retention
  ],
)

== Industrial Relations (IR)

Industrial Relations refers to the complex network of relationships among employers,
employees, trade unions, and the government within an industrial setting.
#grid(
  gutter: 1fr,
  columns: 2,
  [
    === Process
    - Establishing Policies & Frameworks
    - Ensuring Open Communication
    - Worker Participation & Union Recognition
    - Grievance Handling
    - Dispute Resolution & Monitoring
  ],
  [
    === Importance
    - Industrial Peace & Continuity
    - Economic Growth & Profitability
    - Employee Welfare & Fair Treatment
    - Smooth Change Implementation
  ],
)

== Collective Bargaining

Collective Bargaining is a formal negotiation process between management and union
representatives to reach a mutually binding written agreement on wages, working
hours, benefits, and working conditions.
#grid(
  gutter: 1fr,
  columns: 2,
  [
    === Process
    - Preparation
    - Submission of Demands (Charter of Demands)
    - Negotiation
    - Agreement (Settlement)
    - Administration & Enforcement
  ],
  [
    === Importance
    - Balances Power Dynamics
    - Reduces Conflict & Turnover
    - Promotes Workplace Democracy
    - Predictability & Stability
  ],
)

= RECRUITMENT VS. SELECTION [5]

Recruitment and Selection are two of the most important terms used in the hiring
process. Recruitment is the process of searching for appropriate employees and
encouraging them to apply for jobs whereas the process of identifying and choosing
the best person out of a number of prospective candidates is called Selection.
/ Recruitment: The process of searching for appropriate employees and encouraging
  them to apply for jobs is known as Recruitment. The main objective of recruitment
  is to attract personnel with the required qualifications for the jobs. It is a
  positive process as it attracts people to apply for jobs. It is an important part
  of staffing, and it is also an ongoing process. Its main aim is to attract a large
  number of qualified candidates to apply for the job. For this purpose, an
  organization communicates the vacant position through different sources of
  recruitment.
  - Systematic Process
  - Attracting Talent
  - Employment Branding
  - Cost-Effective
  - Internal Recruitment
/ Selection: The process of identifying and choosing the best person out of a number
  of prospective candidates for a job is known as Selection. Here, various steps are
  performed to eliminate the unsuitable candidates and to select the most suitable
  candidate out of the pool created by the recruitment process. Selection includes
  various steps, and at every step, candidates are eliminated until the right
  candidate is found. It is called a negative process because more candidates are
  eliminated than employed.
  - Systematic Process
  - Objective Criteria
  - Job Relevance
  - Cost-effectiveness
  - Strategic Alignment

#table(
  columns: (16%, auto, auto),
  [BASIS], [RECRUITMENT], [SELECTION],

  [Meaning],
  [The process of searching for appropriate employees and encouraging them to apply
    for jobs is known as Recruitment],
  [The process of identifying and choosing the best person out of a number of
    prospective candidates for a job is known as Selection],

  [Nature],
  [It is a positive process as it stimulates people to apply for a job],
  [It is a negative process as it eliminates more people than selecting them],

  [Purpose],
  [It aims to create a pool of applicants],
  [It aims to ensure that competent candidate is selected for a job],

  [Process],
  [It is a simple process as there are not many steps or hurdles],
  [It is a complex process as there are many steps or hurdles],

  [Step],
  [It is the first step towards the hiring process],
  [It is the second step towards the hiring process and comes after recruitment],

  [Economical/ Expensive],
  [It is an economical process],
  [It is an expensive process],

  [Contractual Relation],
  [Does not create any binding contract between the employer and candidate],
  [Results in a formal job offer and employment contract],

  [Key Activities],
  [Job postings, campus drives, employee referrals, recruitment agencies, job fairs],
  [Resume screening, aptitude/skill tests, interviews, background checks, medical
    exams],
)

= STEPS OF SELECTION [5]

+ / Preliminary Screening: Check basic eligibility; Filters out clearly unqualified
    resumes
+ / Selection Test: Measure skills & aptitude; validate practical and cognitive
    ability
+ / Employment Interview: Assess fit & communication; Evaluates interpersonal and
    technical depth
+ / Reference and Background Checks: Verify claims & integrity; Reduces risk of
    negligent or dishonest hires
+ / Selection Decision: the manager makes the decision as to who will be selected
    among candidates qualifying for that particular job.
+ / Medical Examination: Confirm physical fitness; Ensures workplace safety
    compliance
+ / Job Offer: Formalize employment; Converts finalist into an incoming employee
+ / Contract of Employment: both the employer and the candidate are required to put
    into effect certain documents, like an attestation form. Such a form contains
    certain details that are verified and attested by the candidate. It is a document
    that may be beneficial in the future. It is also important to prepare a contract
    of employment.

= MOTIVATION [10]

Motivation is the set of internal and external forces that energize, direct and
sustain behaviour toward a goal. In organizations, motivation helps explain
intensity, direction, and persistence. Motivation is not identical to satisfaction: a
satisfied employee may not always be highly motivated, and motivation can vary
according to the task and circumstances.

*Intrinsic* motivation arises from the activity itself: interest, mastery,
achievement, autonomy or meaningfulness. *Extrinsic* motivation comes from external
consequences such as salary, bonuses, promotion, recognition or avoidance of
punishment. Effective managers generally use a combination of appropriate extrinsic
rewards and opportunities for intrinsic motivation.

== Maslow's Hierarchy of Needs [5]

#img("assets/maslow.png")

Maslow's Hierarchy of Needs is a foundational motivation theory proposed by
psychologist Abraham Maslow in 1943. It states that human behavior is driven by five
distinct levels of needs, typically arranged in a pyramid from the most basic
survival requirements at the bottom to personal fulfillment at the top.

The core premise is progressive satisfaction: individuals generally seek to fulfill
lower-level needs before higher-level needs become primary motivators.

/ Physiological Needs (Basic Survival): Adequate base wages/salary (to afford basic
  living), reasonable working hours, clean drinking water, canteen facilities, and
  proper ventilation or rest breaks on the shop floor.
/ Safety Needs (Security & Protection): Job security (permanent contracts), safe
  working conditions and protective equipment (PPE), health insurance,
  pension/provident funds, and transparent grievance policies that protect workers
  from arbitrary termination.
/ Love and Belonging Needs (Social Needs): Supportive teamwork, friendly peer
  relationships, approachable supervisors, collaborative work cultures, employee
  clubs, and informal social gatherings or team lunches.
/ Esteem Needs (Recognition & Status): Job titles, promotions, public recognition
  ("Employee of the Month"), performance-based awards, autonomy over work, and
  challenging assignments that validate an employee's expertise.
/ Self-Actualization (Personal Fulfillment): Opportunities for innovation, leadership
  of strategic projects, continuous learning and upskilling, mentorship roles, and
  alignment between personal values and organizational mission.

== Key Limitations / Criticisms of Maslow's Hierarchy

/ Lack of Rigid Progression: In reality, needs do not always follow a strict
  bottom-to-top sequence; some individuals pursue esteem or creative passion even
  while sacrificing basic comfort.
/ Cultural Bias: The theory largely reflects individualistic Western values; in
  collectivist cultures, social belonging often ranks higher than individual
  self-actualization.
/ Individual Differences: Different employees prioritize different needs depending on
  their career stage, age, and personal circumstances.

== Alderfer's ERG Theory [5]

#img("assets/erg.svg", width: 70%)

ERG Theory is a motivation theory developed in 1969 as a direct refinement of
Maslow's Hierarchy of Needs to make it more practical for workplace environments.
Alderfer condensed the five levels of needs into three core categories. Unlike
Maslow's pyramid, ERG Theory recognizes that human needs are fluid multiple needs can
motivate an employee at the same time, and people can move both up and down the
hierarchy depending on their circumstances.
/ Existence Needs (E): Base salary, bonuses, job security, safe working conditions,
  health insurance, rest breaks, and adequate physical resources to do the job.
/ Relatedness Needs (R): Healthy relationships with peers and supervisors,
  collaborative teamwork, open communication, social recognition, and feeling valued
  within a department or union.
/ Growth Needs (G): Challenging assignments, skill development, leadership
  opportunities, autonomy over decision-making, and involvement in process
  improvements (like Kaizen or innovation projects).

== ERG's Key Mechanisms

A major difference from Maslow is that ERG does not require strict progression
through levels. Several needs can operate simultaneously. Alderfer also proposed the
frustration-regression principle: if a higher-level need is repeatedly blocked, an
individual may increase attention to lower-level needs. For example, when career
development is unavailable, an employee may place greater value on salary, security
or social relationships.

/ Simultaneous Activation (No Rigid Hierarchy): In Maslow's model, lower needs must
  be satisfied before higher needs motivate behavior. In ERG Theory, more than one
  need can operate at the same time. For example, an engineer can simultaneously be
  motivated by a fair salary (Existence), strong team camaraderie (Relatedness), and
  a challenging new project (Growth).
/ Satisfaction-Progression: Similar to Maslow, satisfying a lower-level need
  generally encourages an individual to move up and focus on a higher-level need (eg:
  once pay and safety are secure, an employee focuses more on teamwork or career
  growth).
/ Frustration-Regression Principle (Unique to ERG): If a person is continuously
  blocked or frustrated in trying to satisfy a higher-level need, they typically
  regress to a lower-level need that is easier to fulfill.

== Herzberg's Two-Factor Theory

#img("assets/herzberg.png", width: 80%)

Herzberg's Two-Factor Theory (also known as the Motivation-Hygiene Theory) was
developed by psychologist Frederick Herzberg in 1959 based on interviews with \~200
engineers and accountants about what made them feel exceptionally good or bad about
their jobs.

Its core insight challenged traditional management thinking: job satisfaction and job
dissatisfaction are not opposites of a single scale. Instead, they are driven by two
completely separate sets of factors:

- Hygiene Factors prevent dissatisfaction, but rarely create lasting motivation.
- Motivators actively create satisfaction and drive higher performance.

/ Hygiene Factors (Extrinsic / Maintenance Factors): These relate to the job context
  (the surrounding environment in which work happens). When they are missing or poor,
  employees become dissatisfied. However, simply fixing them only brings workers to a
  neutral state ("no dissatisfaction") it typically does not inspire extra effort. \
  Salary and wages, company policies and administration, quality of supervision,
  working conditions, job security, interpersonal relationships with peers/managers,
  and fringe benefits.
/ Motivators (Intrinsic / Growth Factors): These relate to the job content (the
  actual nature of the work itself). They tap into an employee's intrinsic desire for
  growth and fulfillment. Their absence does not necessarily cause severe
  dissatisfaction, but their presence strongly drives motivation and commitment. \
  Sense of achievement, recognition for good work, interesting/challenging tasks,
  increased responsibility, career advancement, and opportunities for personal
  growth.

#{
  show heading: none
  heading[GROUP ECONOMICS]
}

= DEMAND & SUPPLY FORECASTING [5]

#img("assets/supply-demand.svg")

Demand is the quantity of a good or service consumers are willing and able to
purchase at different prices during a period, other things remaining constant. The
law of demand generally states that quantity demanded varies inversely with price.

Demand forecasts form the basis of all supply chain planning.. All push processes in
the supply chain are performed in anticipation of customer demand, whereas all pull
processes are per formed in response to customer demand. For push processes, a
manager must plan the level of activity, be it production, transportation, or any
other planned activity. For pull processes, a manager must plan the level of
available capacity and inventory but not the actual amount to be executed. In both
instances, the first step a manager must take is to forecast what customer demand
will be.

Demand forecasting is the systematic estimation of future demand. It supports
production, inventory, staffing, capacity, budgeting and investment. Methods include
surveys, expert opinion, sales-force opinion, market experiments, time-series
analysis, moving averages, trends and econometric models.

#grid(
  columns: 2,
  gutter: 1fr,
  [
    == Factors of Demand Forecasting
    - Historical Sales Data
    - Seasonality and Cyclicality
    - Pricing and Promotions
    - Competitor Actions
    - Macroeconomic Conditions
    - Consumer Trends and Preferences
    - Market Scope and Product Lifecycle
  ],
  [
    == Factors of Supply Forecasting
    - Supplier Capacity and Lead Times
    - Internal Production Capacity
    - Inventory Levels and Shelf Life
    - Supply Chain Disruptions
    - Raw Material Costs and Availability
    - Logistics and Distribution
    - Regulatory and Compliance Requirements
  ],
)

= FACTORS OF PRODUCTION [5]

Factors of production are resources used to produce goods and services. Land includes
natural resources; reward is traditionally rent. Labour is human effort; reward is
wages. Capital includes produced means of production; reward is interest.
Entrepreneurship organizes resources, makes decisions, bears risk and innovates;
reward is profit.

/ Land (Natural Resources): All naturally occurring resources used in production not
  just physical land, but also water, minerals, forests, oil, and agricultural soil.
  The income earned from land is called rent.
/ Labor (Human Effort): The physical and mental work contributed by people to produce
  goods and services. This depends on both the size of the workforce and its skills,
  education, and health (often called human capital). The income earned from labor is
  wages.
/ Capital (Man-Made Tools): The physical assets created by humans to produce other
  goods and services such as machinery, factories, computers, tools, and vehicles. In
  economics, "capital" refers to these productive goods rather than just money. The
  income earned from capital is interest.
/ Entrepreneurship (Enterprise): The initiative, innovation, and risk-taking needed
  to combine land, labor, and capital into a viable business. Entrepreneurs identify
  market opportunities, organize resources, and bear the financial risk of failure.
  The income earned from entrepreneurship is profit.

/ Technology and Innovation: The systems, software, automation, AI, and production
  methods that make the other factors more efficient. Rather than just a tool
  (capital), technology changes how output is created, allowing businesses to produce
  more with the same amount of labor and raw materials.
/ Data and Information: In modern industries, datasets, customer insights,
  algorithms, and intellectual property act as primary inputs. Companies rely on data
  to optimize supply chains, personalize products, and train automated systems.
/ Knowledge and Human Capital: While labor counts the number of workers and hours,
  human capital specifically accounts for the quality of that effort specialized
  skills, education, institutional knowledge, and problem-solving ability.
/ Energy: Although traditionally folded under "land" (as a natural resource), energy
  (electricity, fuel, and renewables) is often treated separately because nearly all
  modern manufacturing, computing, and logistics depend directly on reliable,
  affordable power.
/ Infrastructure (Social Overhead Capital): Public and shared systems such as roads,
  ports, telecommunications networks, power grids, and stable legal/financial
  institutions. Individual businesses don't own these, yet their productivity heavily
  depends on them.
/ Time: Production takes time from sourcing raw materials and R&D to manufacturing
  and shipping. Managing cycle time and lead time directly affects costs, inventory,
  and a firm's ability to meet market demand.

= QUANTITY DEMANDED TO A CHANGE [5]

Change in Quantity Demanded vs. Change in Demand

In economics, a change in quantity demanded refers to a change in the specific amount
of a product buyers are willing and able to purchase solely because of a change in
that product's own price, holding all other determinants constant. Managers and exam
answers distinguish this carefully from a change in demand, which occurs when
non-price factors alter buying behavior at every price level.

1. Change in Quantity Demanded (Movement Along the Curve)
  / Meaning: Occurs when the price of the product rises or falls while income,
    tastes, prices of related goods, and expectations remain unchanged (ceteris
    paribus). It appears as a movement from one point to another along a single
    demand curve, an extension (expansion) of quantity demanded when price drops, or
    a contraction of quantity demanded when price rises.
  / Example: If a bakery lowers the price of a croissant from $\$4$ to $\$3$ and
    daily sales at that same price point rise from $120$ to $160$ units with no other
    market changes, that is an extension in quantity demanded (a downward movement
    along the existing demand curve).
2. Change in Demand (Shift of the Curve)
  / Meaning: Occurs when a factor other than the product's own price changes (such as
    consumer income, tastes and preferences, prices of substitutes or complements,
    population, or expectations) shifting the entire demand curve outward (increase
    in demand) or inward (decrease in demand).
  / Example: If consumer income rises or a viral health trend boosts interest in
    plant-based snacks so buyers purchase more at every price level, the entire
    demand curve shifts rightward (increase in demand).

== Two Purposes of Making This Distinction

1. Separates Price Effects from Market Shifts: Helps managers tell whether a sales
  jump came from a temporary price cut/discount or from a lasting rise in underlying
  customer demand.
2. Guides Pricing and Capacity Decisions: Prevents misreading a price-driven volume
  spike as permanent market expansion when planning inventory, promotions, or
  production capacity.

= NATURE & SIGNIFICANCE OF ECONOMICS IN ENGINEERING & TECHNOLOGY [10]

In engineering and technology, economics provides the practical framework for turning
technically feasible ideas into financially viable, sustainable, and impactful
solutions. While engineering focuses on what is physically possible, economics
answers what is worth building given limited resources, budgets, and time.

Every technical project operates under limits money, time, materials, labour, energy,
and capacity. Economics helps engineers allocate these scarce resources efficiently.

== Significance in Engineering & Technology

/ Cost estimation: Sets project budgets and control baselines.
/ Cost-benefit analysis: Weighs total financial and non-monetary gains against
  life-cycle costs.
/ Project appraisal: Evaluates overall viability and return (NPV, IRR) before
  funding.
/ Replacement decisions: Identifies the optimal time to upgrade aging assets.
/ Depreciation: Allocates an asset's purchase cost across its useful life.
/ Demand forecasting: Predicts future requirements to size systems and capacity
  accurately.
/ Pricing: Balances design and production costs against market value to ensure
  margins.
/ Resource allocation: Distributes finite capital, labor, and materials for maximum
  output.
/ Inventory: Minimizes holding and storage costs without risking operational
  stockouts.
/ Productivity: Measures how efficiently inputs convert into useful technical output.
/ Energy economics: Balances energy capital costs against efficiency, reliability,
  and sustainability.
/ Technology investment: Evaluates the risk, scalability, and long-term return of new
  innovations.

= DEMAND ELASTICITY [5/10]

The degree of change (or the degree of extension or contraction in the demand curve)
in response to a change in any economic factor related to the demand of a product is
called Elasticity of Demand. The elasticity of demand is a measurement of the degree
of change in demand in response to a given change in any factor which affects demand.

The Price Elasticity of Demand for any goods measures the willingness of the
consumers to buy less of the goods when the price rises and more of the goods when
the price falls. Price Elasticity of Demand is one of the three types of elasticity
of demand. The other two types of elasticity of demand are Income Elasticity of
Demand and Cross Elasticity of Demand.

A good's price elasticity of demand is a measure of how sensitive the quantity
demanded is to its price. When the price rises, quantity demanded falls for almost
any good (law of demand), but it falls more for some than for others. The price
elasticity gives the percentage change in quantity demanded when there is a one
percent increase in price, holding everything else constant.

For example, if the price elasticity of the demand of a good is −2, then a 10%
increase in price will cause the quantity demanded to fall by 20%.

$
  "Elasticity of Demand" (epsilon) = "% change in quantity Q" / "% change in price P"
$

/ Perfectly Elastic Demand: situation where the demand is infinite at the prevailing
  price. It is a situation where the slightest rise in price causes the quantity
  demanded of the commodity to fall to zero.
/ Perfectly Inelastic Demand: change in price causes no change in the quantity
  demanded. Even a great change in price does not impact the quantity demanded.
/ Unitary Elastic Demand: change in quantity demanded in response to a change in own
  price of the commodity is such that total expenditure on the commodity remains
  constant.
/ Greater than Unitary Elastic Demand: Elasticity of Demand is greater than unitary
  elastic when a change in quantity demanded in response to a change in the price of
  the commodity is such that total expenditure on the commodity increases when the
  price decreases and total expenditure decreases when the price increases.
/ Less than Unitary Elastic Demand: Elasticity of Demand is less than unitary elastic
  when a change in quantity demanded in response to a change in the price of the
  commodity is such that the total expenditure on the commodity increases when the
  price rises and decreases when the price falls.

#grid(
  columns: 2,
  align: center + horizon,
  img("assets/elasticity.svg", width: 53%),
  table(
    columns: 2,
    [Perfectly Elastic], [Ed=∞],
    [Greater than Unitary Elastic], [Ed\>1],
    [Unitary Elastic], [Ed=1],
    [Less than Unitary Elastic], [Ed\<1],
    [Perfectly Inelastic], [Ed=0],
  ),
)

= COST-BENEFIT ANALYSIS (CBA) [5/10]

Cost-Benefit Analysis (CBA) is a systematic process used to evaluate the strengths
and weaknesses of a decision, project, or policy by comparing its total expected
benefits against its total expected costs typically translated into a common monetary
unit. If the benefits outweigh the costs, the decision is generally considered
worthwhile.

This is dependent on correct assesment of the costs like:
- Direct Costs
- Indirect Costs
- Intangible
- Opportunity Costs
- Direct
- Indirect Benefits

1. Net Present Value (NPV) / Net Benefit:
  $ "Net Benefit" = "Total Benefits" - "Total Costs" $
2. Benefit-Cost Ratio (BCR):
  $ "BCR" = "Total Benefits" / "Total Costs" $

== Purpose

/ Objective Decision-Making: Replaces gut feelings with structured, data-backed
  comparisons especially useful when choosing between competing projects.
/ Resource Allocation: Helps businesses and governments prioritize initiatives that
  deliver the highest return per dollar spent.
/ Early Risk Visibility: Forces decision-makers to identify hidden, indirect, or
  long-term costs before committing funds.

= PRESENT WORTH ANALYSIS [5/10]

Present Worth Analysis (PW) (also known as Net Present Value (NPV) analysis) is a
method used in engineering economics and finance to evaluate and compare projects by
converting all future cash flows (both costs and revenues) into their equivalent
value today.

Because money available today can be invested to earn interest, a dollar (or rupee)
received in the future is generally worth less than one received today. Present Worth
Analysis accounts for this time value of money using a discount rate, usually the
company's Minimum Attractive Rate of Return (MARR).

== The Present Worth Formula

To calculate the present worth of a project, you discount every future cash flow back
to Year 0 (today) and subtract the initial investment:

$ P W = - C_0 + sum_(t = 1)^n frac(C F_t, (1 + i)^t) $

- $C_0$ = Initial investment at Year 0
- $C F_t$ = Net cash flow (inflows minus outflows) at the end of period $t$
- $i$ = Discount rate or MARR (per period)
- $n$ = Project lifespan (number of periods, typically years)

== Decision Rules

/ Single Project:
  / If $P W > 0$: The project earns more than the required rate of return accept it.
  / If $P W = 0$: The project earns exactly the required rate of return.
  / If $P W < 0$: The project falls short of the required return reject it.
/ Multiple Mutually Exclusive Projects (equal lifespans): Choose the alternative with
  the highest positive PW.

= BREAK EVEN POINT [REPEAT][5/10]

#img("assets/bep.svg")

The Break-Even Point (BEP) is the level of sales (measured in either units sold or
total revenue) at which a business's total revenue equals its total costs. At this
exact point, the business makes zero profit and zero loss, every dollar/rupee earned
beyond the break-even point begins generating profit.

== Key Components

To find the break-even point, costs are divided into two types:

/ Fixed Costs: Expenses that stay the same regardless of how much you sell (eg: rent,
  salaried wages, insurance, software subscriptions).
/ Variable Costs: Expenses that change directly with each unit produced or sold (eg:
  raw materials, packaging, direct labor, shipping fees, sales commissions).
/ Selling Price per Unit: The amount charged to customers for one unit of the product
  or service.

The difference between the selling price per unit and the variable cost per unit is
called the contribution margin the amount each sale contributes toward paying off
fixed costs.

$
  "BEP (Units)" & = frac("Total Fixed Costs", "Selling Price per Unit" - "Variable Cost per Unit") \
  "BEP (Revenue)" & = "Total Fixed Costs" / "Contribution Margin Ratio"
$

== Use

/ Pricing Decisions: Shows whether a price is too low to cover costs at realistic
  sales volumes.
/ Risk Assessment: Helps businesses and investors evaluate how much cushion exists
  before losing money (known as the margin of safety).
/ Goal Setting: Gives sales teams a concrete minimum target required to keep
  operations sustainable.

= BUDGETING CONTROL [5/10]

Budgetary control refers to the process of planning, controlling, and monitoring the
organization's revenue and expenses to ensure that they align with the budget. It
involves creating budgets for various business activities, monitoring actual
performance against the budget, identifying variations, and taking corrective actions
to bring the budget back on track. It turns a static financial plan into an ongoing
management tool to keep a business on track.

The main aim of budgetary control is to ensure the efficient use of resources and
achieve the organization's objectives. It is the setting and adjusting of the
financial plans for a business, organization, or individual to check whether they are
utilizing their resources productively and systematically. Budgetary control aims to
help organizations achieve their financial goals and objectives by ensuring that they
are not overspending or underutilizing their resources. It is an essential tool for
planning and managing financial resources and can help organizations to make informed
financial decisions. It is important for the financial management of the company.

The process usually follows four repeating steps:
+ Setting Budgets
+ Measuring Actual Performance
+ Variance Analysis (Comparing Actual vs. Budget)
  - Favorable Variance
  - Unfavorable Variance
+ Corrective Action & Revision

#grid(
  columns: 2,
  gutter: 40pt,
  [== Key Objectives & Benefits
    - Early stop on expenditure
    - Cost Control
    - Accountability
    - Better Decision-Making
  ],
  [== Common Limitations
    - Rigidity
    - Time-Consuming
    - Estimates Can Be Wrong
  ],
)

= INVENTORY ANALYSIS [10]

// https://egyankosh.ac.in/bitstream/123456789/80818/3/Unit-5.pdf

The primary objectives of the management and control of inventory are as given below.
- To limit the likelihood of disturbance in the production schedule for need of crude
  materials, consumables, extras and different stores things.
- To keep down the capital investment in inventories.
- To guarantee adequate load of semi completed items so that there is no disruption
  in the production schedule.
- To guarantee satisfactory supply of completed item to meet the conveyance
  prerequisite of the client.

== EOQ

Economic Order Quantity, also known as EOQ, is a widely used inventory management
technique that helps organizations determine the optimal level of order quantity for
a particular item, which minimizes the total inventory costs. The primary goal of EOQ
is to provide a balance between the costs associated with ordering and holding
inventory efficiently. EOQ is useful for businesses in order to reduce costs and keep
adequate stock levels in order to meet customer demand while minimizing all the
related costs associated with holding excess inventory. EOQ is a valuable tool for
optimizing inventory management, but it is based on simplifying assumptions that may
only hold in some situations.

/ Ordering cost: refers to all buying costs associated with the purchasing of
  material. Usual costs that are included here are:
  1. Purchase order is processed with the help of staff services and then the order
    is placed with the suppliers. The cost of staff used forms a part of the ordering
    cost.
  2. Transport cost incurred in bringing the materials from the place of the supplier
    to the organization.
  3. Inspection cost of the material received.
  4. Expenses incurred for stationery, typing, postage, telephone charges, etc.

/ Carrying cost: The expense incurred to hold the inventories is known as carrying
  cost. Usual costs include:
  1. The interest paid for capital invested in inventories.
  2. The cost of inventory storage, like rent for warehouse, pests, and preservatives
    cost, etc.
  3. Loss on account of obsolescence, damages, deterioration due to passage of time.
  4. Insurance cost. Ordering and carrying costs are inversely related. Ordering cost
    increases with the increase in the number of orders placed while the carrying
    cost per unit reduces as the number of materials purchased increases.

#align(center, grid(
  columns: 2,
  align: (horizon),
  gutter: 60pt,
  $ "EOQ" = sqrt((2 D S)/H) $,
  [
    #set align(left)
    - $D$ = Annual demand (in units)
    - $S$ = Fixed cost per order
    - $H$ = Annual holding/carrying cost per unit
  ],
))

#let plot = (x, y, c, l) => lq.plot(x, y, label: l, stroke: c + 1.5pt, mark: none)
#let plotd = (x, y, c: gray) => lq.plot(
  x,
  y,
  stroke: (paint: c, dash: "dashed", thickness: 1pt),
  mark: none,
)
#let ploto = (x, y, c, l) => lq.plot(
  x,
  y,
  label: l,
  color: c,
  stroke: none,
  mark: "o",
  mark-size: 5pt,
)

#show: lq.set-diagram(
  xaxis: (format-ticks: none),
  yaxis: (format-ticks: none),
)

#{
  let D = 1000 // Annual demand (units)
  let S = 50 // Fixed cost per order ($)
  let H = 4 // Annual holding cost per unit ($)
  let eoq = calc.sqrt(2 * D * S / H)
  let min-cost = (D / eoq) * S + (eoq / 2) * H
  let holding-cost(q) = (q / 2) * H
  let ordering-cost(q) = (D / q) * S
  let total-cost(q) = holding-cost(q) + ordering-cost(q)
  let qs = lq.linspace(30, 400, num: 200)

  align(center, lq.diagram(
    width: 12cm,
    height: 8cm,
    xlabel: [Order Quantity ($Q$)],
    ylabel: [Annual Cost (\$)],
    xlim: (30, 400),
    ylim: (0, 1400),
    legend: (position: top + right),

    plot(qs, holding-cost, blue, [Holding Cost]),
    plot(qs, ordering-cost, orange, [Ordering Cost]),
    plot(qs, total-cost, green, [Total Cost]),
    ploto((eoq,), (holding-cost(eoq),), red, none),
    ploto((eoq,), (min-cost,), green.darken(20%), [EOQ (158 units)]),
    plotd((eoq, eoq), (0, min-cost)),
  ))
}

/ Purpose:
  - minimize total annual inventory costs by balancing order and holding cost
  - Preventing Both Overstocking and Stockouts
  - Optimizing Warehouse Space and Operations
  - Replacing Guesswork with Objective Benchmarks

== ABC

ABC analysis stands for Always Better Control Analysis. It is an inventory management
technique where inventory items are classified into three categories namely: A, B,
and C.

/ A Items: High value, low volume (e.g., microprocessors or main chassis parts in an
  electronics plant).
/ B Items: Moderate value, moderate volume (e.g., standard cables or secondary
  sub-assemblies).
/ C Items: Low value, high volume (e.g., packaging tape, washers, or routine
  fasteners).

/ Purposes:
  1. Focuses Managerial Control on High-Value Stock: Concentrates close tracking,
    accurate forecasting, and tight cost monitoring on A items where financial impact
    is greatest.
  2. Simplifies Routine Inventory Handling: Allows low-cost C items to be managed
    with simpler rules so time and administrative effort match their monetary
    importance.

#{
  let items-pct = (0, 5, 10, 15, 20, 30, 40, 50, 65, 80, 100)
  let value-pct = (0, 38, 60, 72, 80, 88, 92, 95, 97.5, 99, 100)

  align(center, lq.diagram(
    width: 12cm,
    height: 8cm,
    xlabel: [Cumulative % of Inventory Items],
    ylabel: [Cumulative % of Annual Value],
    xlim: (0, 100),
    ylim: (0, 100),

    plot(items-pct, value-pct, blue, none),
    plotd((20, 20), (0, 80), c: orange),
    plotd((0, 20), (80, 80), c: orange),
    plotd((50, 50), (0, 95), c: orange),
    plotd((0, 50), (95, 95), c: orange),
    ploto((20,), (80,), red, none),
    ploto((50,), (95,), red, none),
    lq.place(11, 13, align: center)[*Class A*],
    lq.place(35, 13, align: center)[*Class B*],
    lq.place(75, 13, align: center)[*Class C*],
  ))
}

== VED

VED Analysis attempts to classify the items used into three broad categories, namely
Vital, Essential, and Desirable. The investigation characterizes things on the
premise of their criticality for the business or organization.
/ Vital: item whose absence immediately halts production, breaks equipment. They cant
  be substituted and require high safety , stock, continuous monitoring and backup
  supplies.
/ Essential: item whose absence causes noticable inefficiency, temporary slowdowns or
  higher repair cost, although operations can keep running for a short time. they
  require moderate safety stock and regular review.
/ Desirable: items whose absence causes little to no immediate disruption, operations
  continnue normallu while waiting for replenishment, they need minimal safety stock
  and can be ordered as needed.

/ Purposes:
  1. Protects Critical Operations from Downtime: Ensures Vital items receive priority
    availability and safety stock even if their unit cost is low.
  2. Guides Risk-Based Stock Allocation: Helps managers weigh operational disruption
    risk alongside cost so critical items are not under-stocked.

== FSN

The FSN Analysis depends on the rate of issue or rate of utilization of extra parts
and the alphabets F S and N stands for Fast Moving, Slow Moving and Non-Moving items.
The FSN classification framework orders the things in light of how every now and
again the parts are issued and how much of the time they are utilized. Usual
classification of Items at Inventory can be classified based on the following
criteria:
/ Fast Moving: Items which are frequently issued from inventory more than once for a
  particular day and time period
/ Slow Moving: Things which are less frequently issued which may be once in a
  specific day and time period.
/ Non-Moving: Items which are not issued from the inventory at all in a specific time
  period.
The FSN classification system is to a great degree supportive in conveying save parts
which are kept close to the apportioning are having things which have a place with
the quick moving class. The things which fall into the non- moving class can be
stopped if assist extent of utilization isn't normal. As organizations underway for
longer period have a particular level of non- moving extra parts which are normally
arranged at standard interims. Offering the extra parts or reusing the same can be a
pickup in capital which can be utilized for different employments.

= PRODUCTION MANAGEMENT [10]

== What is Production?

Production is the process of creating goods or services by utilizing resources such
as labor, machinery, tools, and raw materials. It is a fundamental economic activity
in various industries, including manufacturing, agriculture, and the service sector.
Production aims to convert inputs into outputs in an efficient way, maximizing
quality and minimizing waste. This process is crucial for generating value, meeting
consumer demand, and driving economic growth. Whether it involves assembling cars,
harvesting crops, or providing digital services, production is at the heart of
business operations and economic systems.

== What is Production Management?

Production management is the administrative process that oversees and controls the
production of commodities or services. It involves a wide variety of operations
including as planning, organizing, directing, and controlling all parts of the
manufacturing process to guarantee that goods are produced efficiently, on schedule,
and within budget. The purpose of production management is to make the best use of
resources, increase output, reduce expenses, and maintain the required quality level.
It incorporates a variety of processes, including scheduling, inventory management,
quality control, and maintenance, to ensure smooth and efficient operations.
Effective production management enables firms to satisfy consumer demand, increase
productivity, and remain competitive in their respective marketplaces.

== Function of Production Management

The functions of production management are essential for coordinating various
production activities efficiently. These functions ensure that manufacturing
processes run smoothly, products meet quality standards, and resources are used
effectively. Here are the key functions of production management:
/ Planning: This includes choosing the objectives of the production, the strategies
  to reach these objectives, the necessary resources, and the production schedule.
  Demand forecasting, estimating production capacity, and schedule-setting are other
  aspects of planning.
/ Organizing: Creating the organizational and physical framework required for
  production. This includes how physical facilitiesincluding machinery and
  equipmentare arranged as well as the organizational structure that controls the
  authority and information flow.
/ Staffing: It include recruiting and educating the labor force required for
  manufacturing tasks. It guarantees that the manufacturing division is staffed with
  qualified workers to manage a variety of dutiesfrom quality control to machine
  operation.
/ Directing: Leading the workers and assisting them in performing effectively through
  communication and encouragement are part of this role. By providing direction,
  managers may make sure that staff members understand their roles and duties and are
  productively achieving their goals.
/ Controlling: Makesure that the manufacturing process is meeting performance goals
  and standards by keeping an eye on it. This involves managing inventory levels,
  controlling costsand ensuring quality. Adjustments are done when actual results
  differ from projected results.
/ Coordinating: Ensuring that many sectors and departments collaborate to achieve the
  shared production objectives. To keep things running smoothlythis involves
  coordinating the efforts of other departmentsincluding sales, production, and
  procurement.
/ Decision Making: Making decisions to increase production efficiency based on
  analytics and data. This includes strategic decisionsforwhich product lines to
  provide, using new technologies, and simplifying procedures.
/ Budgeting: Allocating funds to different production tasks while making sure that
  expenses stay under budget and that the manufacturing process is costefficient.

== Importance of Production Management

Production management plays a crucial role in the success of manufacturing and
service delivery by ensuring that goods and services are produced efficiently,
cost-effectively, and to high-quality standards. Here are importance of production
management:

/ Resource Optimization: The goal of production management is to make the best use of
  available resources, such as personnel, supplies, and machinery. In doing so, the
  production process becomes more efficient overall by decreasing waste and cutting
  expenses while optimizing output.
/ Quality Assurance: When production management is done well, the goods are
  guaranteed to fulfill pre-established standards of quality. Maintaining customer
  satisfaction and loyalty as well as adhering to legal requirements dependson this.
/ Cost Control: Production management may drastically save expenses by using
  resources more wisely, reducing waste, and streamlining procedures while planning
  and controlling the production process.
/ Meeting Customer Demand: Production schedules can be planned and adjusted with the
  help of production management in accordance with customer requirements. Maintaining
  a competitive edge and market share in quickly evolving marketplaces requires this
  kind of flexibility.
/ Innovation and Improvement: Continuous process analysis and implementation of
  innovations and improvements are part of production management. To increase
  productivity and reduce expensesthis could involve implementing lean manufacturing
  concepts, enhancing production procedures, or embracing new technology.
/ Inventory Management: Effective production management ensures that inventory levels
  are optimized to meet production needs without excess, which ties up capital and
  incurs storage costs. This involves careful planning and forecasting.
/ Supply Chain Coordination: Effective supply chain coordination is required for
  production management. It guarantees that products are supplied to customers on
  time, manufacturing plans align with delivery dates, and raw resources are
  accessible when needed.
/ Workforce Motivation and Satisfaction: Good production management strategies can
  result in a more motivated and efficiently employed staff. Production management
  helps to increase employee satisfaction and retention by giving clear instructions
  and resources while also establishing a safe and enjoyable work environment.
/ Environmental Compliance: Production management also include ensuring compliance
  with environmental rules and identifying strategies that reduce the environmental
  effect of production processes. This is becoming more crucial in a socially
  conscious commercial environment.

== Production Process Improvement

Production process improvement is an ongoing effort to enhance the efficiency,
quality, and effectiveness of manufacturing operations. These improvements aim to
optimize the production line, reduce waste, and increase output while maintaining or
improving quality. Here are key strategies commonly used for production process
improvement:
/ Lean Manufacturing: This strategy focuses on reducing waste in production processes
  while increasing productivity. Excess inventory, waiting time, unproductive
  transportation, and other factors all contribute to waste. Lean technologies such
  as 5S (Sort, Set in Order, Shine, Standardize, and Sustain) help organize the
  workplace and increase productivity.
/ Six Sigma: Six Sigma is a data-driven technique for improving quality by
  identifying and removing the root causes of faults and variability in manufacturing
  and business operations.It uses statistical approaches to strengthen process
  controls and minimize the possibility of mistakes.
/ Total Quality Management (TQM): TQM is a thorough and organized method to
  organizational management that aims to enhance product and service quality via
  constant improvements in response to feedback.TQM includes all members of a company
  working together to improve processes, products, services, and the culture in which
  they operate.
/ Kaizen (Continuous Improvement): Kaizen is a strategy where employees at all levels
  of a company work together proactively to achieve regular, incremental improvements
  to the manufacturing process. This can involve small suggestions applied
  consistently over a long period to effect significant improvements.
/ Just-In-Time (JIT) Production: JIT is an inventory management system aimed at
  having materials arrive only as they are needed in the production process, thereby
  reducing inventory costs. This system requires precise scheduling and flow of
  resources through the production process, enhancing efficiency and reducing waste.
/ Automation and Technology Integration: Implementing advanced technology, such as
  robotics, artificial intelligence (AI), and the Internet of Things (IoT), can
  significantly enhance production efficiency. These technologies can improve
  precision, reduce human error, and lower costs.
/ Process Reengineering: This involves rethinking and radical redesign of core
  business processes to achieve dramatic improvements in productivity, cycle times,
  and quality. The key is to start afresh, which sometimes means setting aside
  existing structures and procedures.
/ Employee Training and Involvement: Improving production processes isn\'t only about
  technologies and systems but also about the people who use them. Regular training
  and involving employees in problem-solving can lead to innovative ideas and
  improvements from those who know the systems best.
/ Supply Chain Optimization: Enhancing the coordination with suppliers and improving
  logistics can reduce lead times and costs, ensuring that the components and
  materials are of high quality and are delivered on time. 1
/ Performance Metrics and Feedback Systems: Implementing performance metrics and
  regular monitoring can help identify inefficiencies and areas for improvement.
  Feedback systems ensure that these metrics lead to actionable insights.

== Examples of Production Management

/ Automobile Assembly Line: In an automobile manufacturing company, production
  management involves coordinating various processes such as parts sourcing,
  assembly, painting, and quality testing to ensure efficient and timely production
  of vehicles. This might include implementing robotics to automate assembly tasks
  and applying lean manufacturing principles to minimize waste and reduce production
  time.
/ Pharmaceutical Manufacturing: In this industry, production management must ensure
  that drug manufacturing processes comply with strict regulatory standards for
  quality and safety. This could involve managing cleanroom environments, precise
  mixing of ingredients, and rigorous testing processes to ensure that every batch of
  medication is consistent and effective.
/ Food Production: In a food processing plant, production management is responsible
  for overseeing the transformation of raw ingredients into finished products. This
  includes managing the supply chain for fresh ingredients, maintaining health and
  safety standards, and optimizing food processing lines to maximize shelf life and
  minimize product waste.
/ Electronics Manufacturing: Production management in an electronics firm involves
  coordinating the assembly of complex components like circuit boards, managing
  inventory of delicate parts, and ensuring that the final products meet functional
  specifications. Advanced techniques such as automated testing and modular assembly
  might be used to enhance efficiency.
/ Clothing and Apparel: In textile manufacturing, production management focuses on
  design, fabric cutting, sewing, and quality control. Implementing just-in-time
  production can help manage inventory effectively, reducing costs and allowing for
  quick adaptation to fashion industry trends.

== Conclusion

Production management is essential for the success of any manufacturing or service
provision operation. It ensures that resources are used efficiently, products meet
quality standards, and production aligns with demand. By integrating principles such
as Lean Manufacturing, Six Sigma, and Just-In-Time inventory, companies can enhance
productivity, reduce waste, and maintain competitiveness. As technology evolves, the
role of production management also adapts, incorporating advancements like automation
and AI to further optimize production processes. Ultimately, effective production
management drives business profitability, ensures customer satisfaction, and supports
sustainable practices within industries, making it a cornerstone of operational
success.

= MASS, BATCH & PROJECT PRODUCTION [5]

The primary difference between Mass, Batch, and Project production lies in the volume
of output and the variety of products being made. Think of them as a spectrum:
Project production focuses on a single, custom item; Batch production handles medium
groups of similar items; and Mass production creates an endless stream of identical
items.

#table(
  columns: (14%, auto, auto, auto),
  [FEATURE], [PROJECT PRODUCTION], [BATCH PRODUCTION], [MASS PRODUCTION],

  [Output Volume],
  [Very low (usually just one unit)],
  [Medium (specific lots or groups)],
  [Very high (continuous or near-continuous)],

  [Product Variety],
  [Extremely high (fully customized)],
  [Moderate (variations of a core product)],
  [Very low (standardized, identical items)],

  [Flexibility],
  [Very high (adapts to unique specs)],
  [Moderate (equipment is reset between batches)],
  [Low (rigid assembly lines; hard to change)],

  [Labor & Equipment],
  [Highly skilled workers, general-purpose tools],
  [Semi-skilled to skilled workers, flexible machinery],
  [Low-skilled operators, specialized/automated machines],

  [Unit Cost], [Very high], [Moderate], [Very low (economies of scale)],
  [Lead Time],
  [Long (months to years)],
  [Moderate (days to weeks)],
  [Short (seconds to minutes per unit)],

  [Typical Examples],
  [Bridges, custom ships, skyscrapers, feature films],
  [Bakeries, pharmaceuticals, clothing lines, craft beer],
  [Automobiles, smartphones, bottled soda, electronics],
)

= DIMENSIONS OF QUALITY FOR GOODS [5]

In operations management, quality is measured differently depending on whether you
are producing a physical product or delivering an experience.

== For Goods

/ Performance: Primary operating characteristics
/ Features: Secondary "bells and whistles" that supplement the core function
/ Reliability: The probability of a product failing within a specific timeframe
/ Conformance: How closely the product meets design and engineering standards
/ Durability: The total useful life of a product before it wears out or needs
  replacing
/ Serviceability: Speed, ease, and cost of repair
/ Aesthetics: How the product looks, feels, sounds, tastes, or smells
/ Perceived Quality: Subjective reputation, brand image, or indirect clues

== For Services

/ Reliability: The ability to perform the promised service accurately and dependably
/ Responsiveness: Willingness to help customers and provide prompt service
/ Assurance: Employees' knowledge, courtesy, and ability to inspire trust and
  confidence
/ Empathy: Providing caring, individualized attention to customers
/ Tangibles: The physical appearance of facilities, equipment, staff, and materials

= TQM [5]

Total Quality Management (TQM) is an organization-wide management philosophy focused
on embedding awareness of quality into every process, from product design to customer
service. Rather than treating quality as a final inspection step handled by one
department, TQM makes it everyone's responsibility.

== Principles

/ Customer Focus: Quality is ultimately defined by the customer. Every process and
  improvement effort aims to meet or exceed customer expectations.
/ Total Employee Involvement: Everyone (from the CEO to the factory floor) is
  empowered to identify problems, suggest improvements, and take ownership of their
  work.
/ Process-Centered Approach: Organizations view work as a series of interconnected
  steps (processes). By monitoring and improving these processes, the final output
  improves naturally.
/ Integrated System: Different departments shouldn't operate in silos. TQM connects
  all functions horizontally so the entire company works toward the same quality
  goals.
/ Strategic and Systematic Approach: Quality isn't a temporary campaign; it is woven
  directly into the company's long-term vision and strategic planning.
/ Continuous Improvement (Kaizen): Even well-functioning processes can be better.
  Organizations continuously look for small, incremental ways to reduce waste,
  errors, and inefficiencies.
/ Fact-Based Decision Making: Decisions rely on hard data and performance metrics
  (such as defect rates and customer feedback) rather than gut feelings or
  assumptions.
/ Communications: Transparent, two-way communication keeps employees informed,
  aligned on quality standards, and motivated during organizational changes.

== Benefits

/ Lower Costs: Focusing on "doing it right the first time" drastically reduces the
  hidden costs of poor quality such as scrap material, rework, warranty claims, and
  returns.
/ Higher Customer Satisfaction & Loyalty: Consistently meeting expectations builds
  trust, drives repeat business, and generates positive word-of-mouth.
/ Improved Productivity & Morale: When employees are trained, empowered to solve
  problems, and not constantly firefighting avoidable defects, engagement and output
  usually rise.
/ Competitive Advantage: Delivering higher quality at a lower operational cost allows
  a business to either undercut competitors on price or command a premium for
  reliability.

== Criticisms

/ High Time and Resource Investment: Training staff, upgrading systems, and
  collecting data require substantial upfront cost. Returns often take years to
  materialize, which can frustrate leadership focused on short-term quarterly
  profits.
/ Resistance to Culture Change: TQM requires shifting away from traditional top-down
  authority toward employee empowerment. Managers who refuse to give up control (or
  employees who view TQM as just "more unpaid work") frequently stall its progress.
/ Bureaucracy and "Documentation Overload": Poorly executed TQM initiatives can drown
  teams in excessive paperwork, endless meetings, and rigid metrics that actually
  slow down innovation and responsiveness.
/ Difficulty Measuring Intangibles: While tracking defect rates on a factory line is
  straightforward, measuring "quality" in creative work, R&D, or nuanced customer
  service is much harder leading some teams to optimize for easy-to-measure metrics
  rather than actual value.
/ Lack of Radical Innovation: Because TQM emphasizes incremental continuous
  improvement and strict process stability, critics argue it can occasionally stifle
  disruptive, "out-of-the-box" breakthroughs.

#{
  show heading: none
  heading[GROUP MARKETING]
}

= SELLING & MARKETING DIFFERENCES [TODO][5]

The core difference between selling and marketing comes down to their starting point
and objective: selling starts with an existing product and focuses on persuading a
customer to buy it, while marketing starts with the customer's needs and focuses on
creating, communicating, and delivering value that makes the product appealing in the
first place.

#table(
  columns: (20%, auto, auto),
  [FEATURE], [SELLING], [MARKETING],

  [Core Focus],
  [Product-oriented (what the company wants to move)],
  [Customer-oriented (what the customer needs or wants)],

  [Starting Point],
  [The factory or existing inventory],
  [The market and customer research],

  [Primary Goal],
  [Close transactions and maximize short-term sales volume],
  [Build long-term relationships, brand loyalty, and sustained demand],

  [Time Horizon],
  [Short-term (today's quota or quarter)],
  [Long-term (brand reputation and future growth)],

  [Main Activities],
  [Pitching, negotiating, handling objections, discounting],
  [Market research, product design, pricing, branding, promotion, distribution],

  [Motto / Mindset], ["Make people want what you make."], ["Make what people want."],
  [Success Metric],
  [Revenue, conversion rate, units sold],
  [Customer satisfaction, lifetime value, brand equity, retention],
)

= MARKETING MIX [10]

The marketing mix (popularized as the 4 Ps) is the set of controllable tactical tools
a firm uses to elicit the desired response from its target market. Effective
marketing aligns all four elements with customer needs and positioning.
/ Product: Refers to the goods, services, or combined offerings a firm provides to
  satisfy customer needs including quality, features, design, packaging, branding,
  warranty, and support.
  / Example: A smartphone's camera system, battery life, build material, operating
    software, and warranty service.
/ Price: Refers to the amount customers pay for the product, along with pricing
  strategy, discounts, payment terms, and financing options. Price shapes perceived
  value, demand volume, and profit margins.
  / Example: Offering a lower introductory price or trade-in discount to encourage
    switching to a new product line.
/ Place: (Distribution) Refers to how and where the product is made available to
  target customers including distribution channels (direct or through
  wholesalers/retailers), store locations, warehousing, logistics, and e-commerce
  availability.
  / Example: Selling a consumer beverage through neighborhood grocery stores,
    supermarkets, and quick-commerce delivery apps.
/ Promotion: Refers to activities that inform, persuade, and remind target buyers
  about the product and its value such as advertising, sales promotions, public
  relations, personal selling, digital campaigns, and influencer partnerships.
  / Example: R10nning targeted social media ads, in-store sampling, and launch offers
    for a new fitness wearable.

= STP [TODO]

= SWOT Analysis [5/10]

SWOT analysis is a strategic planning framework used to evaluate the Strengths,
Weaknesses, Opportunities, and Threats facing a business, project, or even an
individual career move.

By organizing these factors into a simple 2×2 grid, it helps decision-makers see
where they stand today and identify realistic paths forward separating factors they
can control (internal) from forces happening in the wider market (external).

/ Strengths (Internal, Helpful): Distinctive capabilities, strong brand equity, low-
  cost operations, proprietary technology, or skilled talent that give an advantage.
/ Weaknesses (Internal, Harmful): Resource gaps, high production costs, capacity
  bottlenecks, legacy systems, or skill shortages that limit performance.
/ Opportunities (External, Helpful): Favorable market trends, unmet customer needs,
  regulatory shifts, digital adoption, or competitor missteps that can be captured.
/ Threats (External, Harmful): Intense competition, raw material inflation, shifting
  customer preferences, disruptive substitutes, or adverse regulations that put
  margins or share at risk.

/ Strategic Application: Effective SWOT analysis moves beyond a simple list to TOWS
  matching using strengths to capture opportunities, using strengths to counter
  threats, fixing weaknesses to seize opportunities, and building defenses where
  weaknesses meet threats.

/ Example: a coffe shop
  / Strength: Prime foot-traffic location and locally roasted beans.
  / Weakness: Very limited seating and no mobile ordering app.
  / Opportunity: Remote workers looking for daytime workspaces; rising interest in
    iced/cold brew drinks.
  / Threat: A major chain planning to open two blocks away; rising coffee bean
    prices.

= BCG MATRIX [5/10]

The BCG (Boston Consulting Group) Matrix evaluates business units or product lines
along two dimensions:
1. Market Growth Rate (Vertical Axis): The annual growth rate of the industry or
  market segment, serving as a proxy for cash usage and expansion attractiveness.
2. Relative Market Share (Horizontal Axis): The business unit's market share relative
  to its largest competitor (often shown on a logarithmic scale), serving as a proxy
  for cost leadership, economies of scale, and cash generation.

#align(center, table(
  columns: 4,
  align: center + horizon,
  stroke: (x, y) => if not (x < 1 or y < 1 or (x, y) == (1, 1)) { 1pt + black },
  fill: (x, y) => if (x, y) in ((2, 2), (2, 3)) {
    green.lighten(35%)
  } else if (x, y) == (3, 2) {
    yellow.lighten(35%)
  } else if (x, y) == (3, 3) {
    red.lighten(35%)
  },
  inset: (x, y) => if x > 1 and y > 1 { 30pt } else if x == 1 and y == 1 {
    20pt
  } else { 6pt },

  [], [], table.cell(colspan: 2, [MARKET SHARE]),
  [], [], [High], [Low],
  table.cell(rowspan: 2, rotate(270deg)[GROWTH]),

  align(center + horizon, rotate(270deg, [High])),
  text(2em, font: "Twemoji", emoji.star),
  text(2em, font: "Twemoji", emoji.quest),

  rotate(270deg, [Low]),
  text(2em, font: "Twemoji", emoji.cow),
  text(2em, font: "Twemoji", emoji.dog),
))

/ Stars (High Growth, High Share): Market leaders in booming industries. They
  generate a lot of cash, but they also consume a lot of cash to fight off
  competitors and keep up with rapid growth. Ideally, when the market eventually
  matures and slows down, Stars turn into Cash Cows.
/ Cash Cows (Low Growth, High Share): Dominant products in mature, slow-growing
  markets. Because growth has slowed, they don't require heavy reinvestment, meaning
  they generate far more cash than they consume. Companies use the surplus cash from
  Cash Cows to fund Stars and Question Marks.
/ Question Marks (High Growth, Low Share): Products in exciting, fast-growing markets
  that haven't captured a strong foothold yet. They soak up a lot of cash trying to
  grow, with no guaranteed payoff. Management has to decide: pour money in to turn
  them into Stars, or cut losses before they drain the budget.
/ Dogs (Low Growth, Low Share): Products with weak market share in stagnant
  industries. They typically break even at best or drain resources that could be
  better spent elsewhere. Usually, companies sell them off, shut them down, or run
  them strictly for minimal profit without new investment.

= GE-MCKINSEY MATRIX [5/10]

The GE-McKinsey Matrix (also called the Nine-Box Matrix) is a strategic portfolio
planning tool developed in the 1970s by McKinsey & Company for General Electric. It
helps companies with multiple business units or product lines decide where to invest
resources, which units to maintain, and which to phase out.

It was specifically designed as a more detailed upgrade to the BCG Matrix. Instead of
relying on just two single metrics (market growth and market share), the GE-McKinsey
Matrix scores each business unit across a range of weighted factors on two broad
axes, placing them onto a 3×3 grid.

== The Two Axes (Composite Scores)

Before plotting anything, a company evaluates each business unit on a scale
(typically 1 to 5, or Low / Medium / High) using multiple factors:

/ Industry Attractiveness (Vertical Axis): Measures how profitable and promising the
  market is to operate in. Common factors include:
  - Market size and growth rate
  - Industry profitability and profit margins
  - Intensity of competition (eg: Porter's Five Forces)
  - Barriers to entry and regulatory environment
  - Technological shifts and macro-economic stability

/ Competitive Strength of the Business Unit (Horizontal Axis): Measures how
  well-positioned the company is to win inside that market. Common factors include:
  - Relative market share and growth rate
  - Brand equity and customer loyalty
  - Cost advantages, margins, and distribution networks
  - Production capacity and technological edge
  - Strength of management and talent

== The 9-Box Matrix & Strategic Zones

Once scored, units are plotted into one of nine cells grouped into three strategic
zones:

#table(
  columns: (6%, 5%, auto, auto, auto),
  align: (x, y) => if x < 2 or y < 2 { center + horizon } else { left },
  stroke: (x, y) => if not (x < 1 or y < 1 or (x, y) == (1, 1)) { 1pt + black },
  fill: (x, y) => if (x, y) in ((2, 2), (2, 3), (3, 2)) {
    green.lighten(35%)
  } else if (x, y) in ((4, 2), (3, 3), (2, 4)) {
    yellow.lighten(35%)
  } else if (x, y) in ((4, 3), (3, 4), (4, 4)) {
    red.lighten(35%)
  },

  [], [], table.cell(colspan: 3, [COMPETITIVE STRENGTH]),
  [], [], [High], [Medium], [Low],
  table.cell(rowspan: 3, rotate(270deg)[ATTRACTIVENESS]),

  align(center + horizon, rotate(270deg, [High])),
  [1. *Invest/Grow* \ Protect position and invest heavily to stay ahead.],
  [2. *Invest/Grow* \ Invest to build strengths and capture market share.],
  [3. *Selectivity/Earnings* \ Invest selectively to build share, or exit if weak.],

  rotate(270deg, [Medium]),
  [4. *Invest/Grow* \ Build selectively where segments are most profitable.],
  [5. *Selectivity/Earnings* \ Protect existing earnings; invest carefully.],
  [6. *Harvest/Divest* \ Minimize new investment; plan gradual exit.],

  rotate(270deg, [Low]),
  [7. *Selectivity/Earnings* \ Defend cash flow and milk profits; limit expansion.],
  [8. *Harvest/Divest* \ Cut costs and minimize reinvestment.],
  [9. *Harvest/Divest* \ Sell off or shut down to free up capital.],
)

/ Green Zone Invest / Grow (Cells 1, 2, 4): Your highest-priority units. These
  operate in attractive markets where you already have (or can realistically build) a
  strong edge. Allocate major budgets, R&D, and talent here.
/ Yellow Zone Selectivity / Earnings (Cells 3, 5, 7): The middle ground. Resources
  are tighter here, so decisions depend on the specific scenario either invest
  cautiously in high-potential niches, defend existing profits without over-spending,
  or divest if the unit stalls.
/ Red Zone Harvest / Divest (Cells 6, 8, 9): Weak units in unappealing markets. Stop
  pouring growth capital into them. Either extract whatever remaining cash flow you
  can while cutting costs (harvest), or sell/liquidate the unit (divest) and redirect
  that money into the Green Zone.

== How to Build One in 4 Steps

/ Pick the criteria: Select 4--6 relevant factors for Industry Attractiveness and
  4--6 for Competitive Strength.
/ Assign weights: Give each factor a weight based on importance so that each axis
  adds up to 1.0 (100%).
/ Score each unit: Rate every business unit from 1 to 5 on each factor, multiply by
  the weight, and sum the totals to get an (X, Y) coordinate.
/ Plot & map: Draw each unit as a circle on the 3×3 grid. Optionally, size the circle
  by total market size and draw a pie slice inside it representing the unit's current
  market share for extra visual context.

== Key Advantages vs. Limitations

/ Advantages: Much more realistic and nuanced than the BCG Matrix because it accounts
  for factors like margins, brand strength, and regulation not just raw growth and
  share. It also allows for a "medium" middle ground rather than forcing binary
  High/Low labels.
/ Limitations:
/ Subjectivity: Assigning factor weights and 1--5 scores relies heavily on management
  judgment, meaning two teams can score the same unit differently.
/ Time-consuming: Gathering reliable data across multiple criteria for every business
  unit requires significant effort.
/ Ignores synergies: Like the BCG Matrix, it evaluates units independently and can
  overlook how a weak unit might actually support a stronger one (eg: bringing foot
  traffic or keeping customers in an ecosystem).

= NUMERICAL

1. A manufacturing firm requires 2000 units of a raw material per month. The purchase
  price is ₹40 per unit, the ordering cost is ₹300 per order, and the annual carrying
  (holding) cost is 20% of the unit purchase price.
  - Calculate the Economic Order Quantity (EOQ).
  - Determine the number of orders per year and the time between two consecutive
    orders (assume a 360 day year).
  - Calculate the total annual inventory cost (including purchase cost, ordering
    cost, and holding cost) at EOQ.
2. When the price of a commodity falls from ₹24 to ₹20 per unit, its quantity
  demanded rises from 500 units to 650 units, calculate the price elasticity of
  demand using the percentage method.

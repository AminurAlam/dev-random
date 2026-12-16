#import "/typst/snippets/frontpage.typ": index, starter
#starter([internet of things \ assignment])

#show table: set block(breakable: false)

#show outline.entry: it => if (repr(it.element.body).match("[GROUP ") != none) {
  v(15pt)
  text(1.4em, strong(it))
} else {
  it
}

#show heading: it => if (repr(it.body).match("[GROUP ") != none) {
  align(center, text(size: 1.5em, underline(it)))
} else {
  it
}

#outline(depth: 1, title: none)

#pagebreak()

= GROUP A

+ / Internet of Things (IoT): \
    The Internet of Things is a network of physical objects embedded with sensors,
    software, and connectivity that allows them to collect and exchange data over the
    internet.
+ / Sensor in IoT: \
    A sensor is a hardware device that detects changes in its physical environment
    (such as temperature, light, or motion) and converts those inputs into measurable
    electrical signals.
+ / Actuator: \
    An actuator is a component that receives an electrical control signal and
    converts it into physical action or movement, such as a servo motor, solenoid
    valve, or smart relay switch.
+ / Sensor network: \
    A sensor network is a group of spatially distributed, interconnected sensors that
    monitor environmental or physical conditions and cooperatively transmit the
    collected data to a central location.
+ / Machine-to-Machine (M2M) communication: \
    Machine-to-Machine communication is the direct, automated exchange of data
    between two or more networked devices without human intervention.
+ / Interoperability in IoT: \
    Interoperability is the ability of diverse IoT devices, platforms, and systems
    from different manufacturers to seamlessly connect, communicate, and share data
    using common standards.
+ / Function of an Arduino board: \
    An Arduino board acts as a microcontroller that reads incoming analog or digital
    data from sensors and executes programmed logic to control output devices like
    actuators.
+ / Raspberry Pi: \
    Raspberry Pi is a low-cost, credit-card-sized single-board computer capable of
    running a full operating system and functioning as an edge gateway or central
    controller in IoT applications.
+ / Fog computing: \
    Fog computing is a decentralized computing architecture that brings data storage,
    processing, and analytics closer to the IoT edge devices rather than relying
    solely on a distant central cloud.
+ / Application of IoT (Healthcare/Agriculture): \
    In healthcare, wearable IoT devices continuously monitor a patient's vital signs
    like heart rate and blood glucose levels to alert doctors of anomalies in real
    time.

#pagebreak()

= GROUP B

#set heading(numbering: (..nums) => if nums.len() == 1 {
  "Q" + str(nums.at(0))
} else {
  numbering("1")
})

= Explain the basic components of an IoT system and show their relationship with a simple block diagram.

An Internet of Things (IoT) system transforms physical environments into digital data
streams and converts digital decisions back into physical actions. While deployments
vary across consumer, commercial, and industrial domains, a standard IoT architecture
relies on five core functional stages working in a continuous, bidirectional loop.

== Components of IoT

#align(center, image("../assets/iot ecosystem.webp", width: 70%))

/ IoT Devices (Things): Physical objects such as appliances, machines, vehicles, or
  wearables that sense data from the environment or perform actions.
/ Sensors and Actuators: Sensors detect environmental changes like temperature,
  motion, or pressure and convert them into electrical signals. Actuators work in
  reverse, converting electrical commands back into physical actions like turning a
  valve or switching a relay.
/ Embedded Processing Units: Microcontrollers or microprocessors that process sensor
  data, execute control logic, and manage device operations.
/ Connectivity Modules: Enable devices to communicate over networks using
  technologies such as Wi-Fi, Bluetooth, cellular networks, or LPWAN.
/ IoT Gateways: Aggregate data from multiple devices, perform protocol translation,
  and securely transmit data to cloud or edge platforms.
/ Cloud / Edge Computing: Cloud platforms provide storage and computing resources for
  large volumes of IoT data, while edge computing processes data closer to its source
  to reduce latency and network traffic.
/ User Interface and Applications: Dashboards, mobile apps, or web interfaces that
  allow users to monitor data, control devices, and receive alerts.

#pagebreak()

= Describe the role of sensing and actuation in an IoT application, with suitable examples.

Sensing and actuation form the physical interface of any Internet of Things (IoT)
application. Together, they create a closed-loop feedback cycle that allows digital
software to perceive real-world conditions and physically respond to them without
human intervention.

== The Role of Sensing

Sensing is the process of capturing data from the physical environment and
translating it into digital signals that a processor can read and analyze.
/ Data Acquisition: Sensors continuously or periodically measure physical parameters
  such as temperature, humidity, light intensity, pressure, motion, gas
  concentration, or biological vitals.
/ Signal Conversion: A sensor acts as a transducer, converting physical energy
  (thermal, mechanical, chemical, or optical) into an electrical signal (voltage or
  current), which an Analog-to-Digital Converter (ADC) turns into binary data.
/ Context Awareness: Sensing provides the raw intelligence an IoT system needs to
  understand the current state of an object or environment before making decisions.

== Examples of Sensing:

/ Smart Agriculture: Capacitive soil moisture sensors measure volumetric water
  content in the root zone, while ambient light and humidity sensors track crop
  microclimates.
/ Industrial Predictive Maintenance: Accelerometers and ultrasonic sensors mounted on
  factory motors detect abnormal vibration frequencies or acoustic shifts that
  indicate bearing wear before a breakdown occurs.
/ Smart Healthcare: Photoplethysmography (PPG) optical sensors in wearable
  smartwatches monitor blood volume changes to track heart rate and blood oxygen
  ($S p O_2$) levels.

== The Role of Actuation

Actuation is the opposite of sensing: it converts digital control signals from a
processor or cloud platform into physical action, movement, or environmental change.
/ Physical Execution: Once software analyzes sensor data and decides an action is
  required, it sends a low-power electrical command to an actuator.
/ Energy Conversion: The actuator translates that electrical command into mechanical
  motion, heat, light, or fluid flow.
/ Closing the Loop: Actuation turns passive monitoring into active automation,
  allowing the IoT system to correct deviations and maintain desired conditions
  automatically.

== Examples of Actuation:

/ Smart Agriculture: When soil moisture drops below a set threshold, the controller
  energizes a solenoid valve to open irrigation pipes and water the crops, closing
  the valve once moisture returns to target levels.
/ Smart Home Climate Control: If a temperature sensor detects a room rising above
  24°C, a smart thermostat triggers an electromechanical relay to switch on the air
  conditioning compressor or adjusts a stepper motor to open HVAC dampers.
/ Industrial Safety Systems: When a gas sensor detects a methane leak, an automated
  safety controller activates a servo motor to shut off the main gas supply line and
  triggers high-intensity LED strobes and acoustic alarms.

#pagebreak()

= Compare IoT and M2M communication systems.

The Internet of Things (IoT) and Machine-to-Machine (M2M) communication both allow
networked devices to exchange data without human intervention, but they differ in
scale, connectivity architecture, and data integration. M2M generally refers to
isolated, point-to-point communication between specific machines, whereas IoT
connects diverse devices to cloud-based ecosystems, analytics, and multi-application
platforms.

#table(
  columns: (18%, auto, auto),
  [FEATURE], [MACHINE-TO-MACHINE (M2M)], [INTERNET OF THINGS (IOT)],

  [Core Scope],
  [Point-to-point communication between two or more dedicated machines for a single
    task.],
  [Broad ecosystem connecting physical devices, cloud platforms, analytics, and
    end-user apps.],

  [Network & Connectivity],
  [Often uses proprietary cellular networks, wired serial links, or closed local
    networks.],
  [Relies on open IP-based internet protocols (Wi-Fi, 5G, LPWAN, Ethernet) to reach
    the cloud.],

  [Data Architecture],
  [Data typically stays within isolated enterprise software or a single vertical
    application.],
  [Data is pooled in cloud or edge platforms, combined with external datasets, and
    shared across apps.],

  [Scalability],
  [Harder to scale across different vendors due to rigid, hardware-specific
    configurations.],
  [Designed for horizontal scalability across thousands of heterogeneous devices and
    vendors.],

  [Interoperability],
  [Low; relies heavily on proprietary standards and custom point-to-point
    integrations.],
  [High; uses standardized protocols such as MQTT, CoAP, HTTP/REST, and LwM2M.],

  [Intelligence & Analytics],
  [Basic rule-based automation and remote telemetry (eg: triggering an alert when
    stock is low).],
  [Advanced real-time stream processing, machine learning, and predictive
    analytics.],

  [Primary Hardware Focus],
  [Embedded cellular modems, PLCs, and industrial telemetry modules.],
  [Smart sensors, microcontrollers, gateways, and cloud-connected consumer or
    industrial devices.],
)

/ Isolated Silos vs. Open Ecosystems: In a traditional M2M setup, a vending machine
  sends an SMS or cellular packet directly to a distributor's inventory server when
  drinks run low. That data serves only one purpose. In an IoT setup, a smart retail
  cooler streams temperature, inventory, foot-traffic, and power-usage data to a
  cloud platform, where AI optimizes delivery routes, adjusts cooling dynamically,
  and updates mobile apps simultaneously.
/ Hardware-Centric vs. Software-Centric: M2M emphasizes hardware-level links between
  physical machines. IoT shifts the primary value to cloud software, APIs, and
  cross-platform data orchestration.
/ Evolutionary Relationship: M2M is widely considered a foundational subset and
  technological precursor to IoT. Modern IoT architectures incorporate M2M principles
  at the edge layer while extending connectivity into cloud computing and enterprise
  applications.

#pagebreak()

= What is interoperability in IoT? Explain its importance with a suitable example.

Interoperability in IoT is the ability of diverse devices, sensors, networks, and
software platforms from different manufacturers to connect, exchange data, and work
together seamlessly without requiring custom integration for every pairing. It relies
on shared communication protocols, standardized data formats, and common application
interfaces.

== Importance

/ Prevents Vendor Lock-In: Organizations and consumers can mix and match
  best-in-class hardware and software from different vendors rather than buying
  everything from a single manufacturer.
/ Enables System-Wide Automation: True automation requires cross-device coordination;
  interoperability allows a sensor from one brand to trigger an actuator or analytics
  engine built by another.
/ Reduces Integration Costs and Complexity: Using open standards eliminates the need
  to write custom middleware or protocol translators for every new device added to a
  network.
/ Supports Scalability and Future-Proofing: Networks can expand gradually over time,
  allowing legacy infrastructure to communicate with newly deployed smart devices.
/ Unlocks Richer Data Analytics: Aggregating standardized telemetry across multiple
  subsystems enables holistic insights that isolated data silos cannot provide.

== Example

Consider a smart home containing devices from three separate manufacturers:
- A smart thermostat from Brand A
- Motorized window blinds from Brand B
- Smart occupancy sensors and lighting from Brand C

Without Interoperability: Each device uses its own proprietary protocol and separate
mobile app. The homeowner must manually check three apps, and the devices cannot
coordinate resulting in the air conditioner running at full power while sunlight
streams through open blinds into an empty room.

With Interoperability (eg: via the Matter or Thread standard):
/ Occupancy Detection: Brand C's occupancy sensor detects that nobody is in the
  living room and broadcasts a standardized "unoccupied" status over the local mesh
  network.
/ Climate & Shading Adjustment: Brand A's thermostat receives that signal, raises the
  cooling setpoint by 3°C to save energy, and triggers Brand B's motorized blinds to
  close against afternoon heat.
/ Unified Control: All three devices appear in a single smartphone dashboard,
  allowing unified scheduling, voice control, and whole-home energy tracking without
  custom hubs or coding.

#pagebreak()

= Differentiate between cloud computing and fog computing in the context of IoT.

In an Internet of Things (IoT) architecture, cloud computing centralizes data storage
and heavy processing in remote data centers, whereas fog computing extends cloud
capabilities down to the local network edge running on routers, gateways, and local
servers physically close to the sensors.

While cloud computing handles long-term analytics and management, fog computing acts
as an intermediate layer that processes time-sensitive data locally before sending
the data to the cloud.

#table(
  columns: (15%, auto, auto),
  [DIMENSION], [CLOUD COMPUTING], [FOG COMPUTING],
  [Architecture & Location],
  [Centralized in large, remote data centers accessed over the wide-area internet.],
  [Decentralized and distributed across local gateways, routers, and edge servers
    near IoT devices.],

  [Latency],
  [High (typically tens to hundreds of milliseconds), making it unsuitable for
    split-second closed-loop control.],
  [Very low (often sub-millisecond to a few milliseconds), enabling real-time local
    actuation.],

  [Bandwidth Consumption],
  [High, as raw telemetry streams travel across the WAN to the cloud.],
  [Low, because raw data is filtered, aggregated, and compressed locally before
    upstream transmission.],

  [Compute & Storage Capacity],
  [Virtually unlimited elasticity for training large AI models and storing years of
    historical data.],
  [Constrained to local hardware resources, suited for short-term buffering and
    immediate rule execution.],

  [Offline Resilience],
  [Dependent on continuous internet connectivity; devices lose cloud-driven
    intelligence during outages.],
  [High autonomy; local operations and safety interlocks continue running even if WAN
    connectivity drops.],

  [Geographic & Context Awareness],
  [Global view across all deployments, but less aware of immediate physical
    environment conditions.],
  [High local awareness (eg: exact factory floor zone, local traffic intersection, or
    micro-grid state).],

  [Security & Privacy],
  [Relies on centralized security controls, though transmitting raw sensitive data
    over public networks increases exposure.],
  [Keeps sensitive data (like raw video feeds or patient vitals) on-premise, reducing
    attack surface during transit.],
)

== How They Work Together in IoT

Modern IoT systems rarely treat cloud and fog as mutually exclusive, instead, they
divide responsibilities across both tiers:
/ Fog: Handles real-time tasks such as stopping a robotic arm when a sensor detects
  an obstruction, translating wireless protocols (eg: Zigbee to MQTT), and averaging
  thousands of temperature readings per minute into a single summary packet.
/ Cloud: Receives the aggregated summaries from multiple fog nodes to perform
  historical trend analysis, train machine learning models across global fleets, and
  push updated firmware or inference rules back down to the fog gateways.

#pagebreak()

= Explain any two applications of IoT in smart cities or smart homes.

Two widespread examples of how the Internet of Things (IoT) is deployed in modern
smart cities are:

== Intelligent Street Lighting

Traditional municipal streetlights run on fixed timers, wasting significant
electricity when streets are empty during late-night hours. IoT-connected lighting
networks turn passive lampposts into responsive, remotely managed nodes.

Individual LED streetlamps are fitted with ambient light sensors, passive infrared
(PIR) or radar motion detectors, and low-power wireless modules (such as LoRaWAN or
NB-IoT). When a street is empty, the lights dim automatically to a baseline level;
when a pedestrian, cyclist, or vehicle approaches, the sensors trigger the
surrounding lamps to brighten smoothly ahead of their path.

Cities typically cut street-lighting electricity consumption by roughly 30% to 70%
while receiving instant automated alerts whenever a bulb or driver fails, eliminating
the need for manual nighttime inspection patrols.

== Smart Waste Management

Conventional garbage collection relies on fixed weekly routes, meaning trucks
frequently stop at half-empty bins while overflowing bins in busy areas go
uncollected until the next scheduled run.

Ultrasonic fill-level sensors and temperature sensors (for fire detection) are
mounted inside public trash cans and commercial dumpsters. These battery-powered
nodes transmit fill-percentage data over long-range, low-power networks to a central
cloud platform. Route-optimization software then dynamically generates daily pickup
schedules for sanitation crews, skipping empty containers and prioritizing full ones.

Municipalities reduce collection truck fuel consumption (often by around 20% in
LoRaWAN deployments) lower vehicle wear and urban traffic congestion, and keep public
streets cleaner by preventing bin overflows.

Two common examples of the Internet of Things (IoT) in smart homes are smart
thermostats and smart security systems:

== Smart Thermostats (eg: Google Nest, Ecobee)

Connected to home Wi-Fi, these devices use built-in occupancy sensors, temperature
probes, and geofencing to learn household routines.

They automatically adjust heating and cooling when the house is empty and let
homeowners control temperatures remotely via a smartphone app, typically lowering
energy usage and utility bills.

== Smart Security Cameras & Video Doorbells (eg: Ring, Arlo)

Equipped with motion sensors, microphones, and cameras, these devices connect to the
internet and cloud storage to monitor entryways and interiors in real time.

When motion is detected, they send instant push notifications to a homeowner's phone,
allow two-way audio communication with visitors, and can trigger other connected
devices (such as turning on smart porch lights) automatically.

#pagebreak()

#heading(numbering: none)[GROUP C]

#set heading(numbering: (..nums) => if nums.len() == 1 {
  // "Q" + str(nums.at(0)) + if calc.odd(nums.at(0)) { " a)" } else { " b)" }
  let n = nums.at(0)
  "Q" + str(calc.floor((n + 7) / 2)) + if calc.odd(n) { " a)" } else { " b)" }
} else {
  numbering("1")
})

= Explain the architecture of an IoT-based smart home system with a neat diagram.

#image("../assets/iot architecture.webp", width: 80%)

== Sensing Layer

This is the bottom-most layer responsible for detecting physical conditions from the
environment.
/ Functions:
  - Collects raw data such as temperature, humidity, motion, sound or pressure.
  - Senses changes in the surroundings through embedded components.
  - Initiates actions using actuators when required.
/ Components:
  - Sensors like humidity, gas, infrared, ultrasonic
  - Actuators like motors, switches, valves
  - Microcontrollers and RFID tags
/ Communication: Transfers sensed data to the network layer via wired or wireless
  links.

== Network Layer

This layer provides connectivity and communication between IoT devices and cloud
systems.
/ Functions:
  - Transmits collected sensor data to processing platforms securely.
  - Supports device-to-device and device-to-server communication.
  - Handles addressing, routing and data forwarding.
/ Technologies:
  - Wi-Fi, Bluetooth, Zigbee, LoRaWAN
  - Ethernet and satellite networks
  - Supporting Devices
  - Routers and switches

== Data Processing Layer

This layer analyzes, filters and interprets data received from network devices.
/ Functions:
  - Cleans and formats raw sensor data for meaningful insights.
  - Applies analytics to detect patterns or abnormalities.
  - Stores data for historical analysis or reporting.
/ Components:
  - IoT cloud platforms
  - Data lakes and warehouses
  - Stream processing and machine learning engines
/ Output:
  - Predictive alerts and reports
  - Anomaly detection signals
  - Decision rules for automation

== Application Layer

This top-most layer interacts directly with end users and business systems.
/ Functions:
  - Provides interfaces to monitor and control IoT devices remotely.
  - Displays visual analytics through dashboards and charts.
  - Triggers automated actions based on processed insights.
/ Components:
  - Mobile applications
  - Web dashboards and portals
  - Visualization and alerting tools
/ Capabilities:
  - Remote device management
  - Real-time condition monitoring
  - Integration with enterprise applications

#pagebreak()

= Discuss any two smart home applications and explain how sensors and actuators are used in them.

Two common IoT-based smart home applications (Smart Climate Control (HVAC Automation)
and Automated Smart Lighting) rely on continuous feedback loops between sensors
(input) and actuators (output).

== Smart Climate Control (HVAC Automation)

Smart climate systems maintain indoor comfort while minimizing energy waste by
adjusting heating, cooling, and airflow dynamically rather than following static
timers.
+ / Sensors (Data Collection):
    / Thermistors / Digital Temperature Sensors: Measure ambient room temperature
      across different zones.
    / Capacitive Humidity Sensors: Track indoor moisture levels to balance comfort
      and prevent mold growth.
    / Occupancy / PIR Sensors: Detect whether people are actually present in a room
      so unoccupied spaces are not heated or cooled unnecessarily.
    / Magnetic Reed (Contact) Sensors: Installed on windows and exterior doors to
      detect if they are left open, signaling the system to pause heating or cooling.
+ / Actuators (Physical Execution):
    / Electromechanical Relays: Switch the furnace, air conditioning compressor, or
      heat pump on and off based on thermostat logic.
    / Motorized Zone Dampers: Small servo-driven flaps inside air ducts that open or
      close to direct conditioned air only to occupied rooms.
    / Smart Thermostatic Radiator Valves (TRVs): Stepper motors mounted on radiator
      valves that modulate hot water flow into individual rooms.
    / Variable-Speed Fan Controllers: Adjust blower motor RPMs to circulate air
      quietly and efficiently.

== Automated Smart Lighting

Smart lighting adapts indoor brightness and color temperature throughout the day
based on human presence, natural sunlight, and daily routines.
+ / Sensors (Data Collection):
    / Motion & Presence Sensors (PIR and mmWave Radar): PIR sensors detect body heat
      movement when someone enters a room, while mmWave sensors detect
      micro-movements like breathing so lights stay on even when someone is sitting
      still.
    / Ambient Light Sensors (Photodiodes / Lux Meters): Measure the amount of natural
      daylight entering through windows.
    / Smart Switch / Dimmer Inputs: Capacitive touch surfaces or rotary encoders that
      register manual user overrides.
+ / Actuators (Physical Execution):
    / Solid-State Relays / TRIAC Dimmers: Installed inside smart wall switches to cut
      power or modulate AC voltage waveforms to dim standard LED fixtures.
    / Pulse-Width Modulation (PWM) LED Drivers: Built into smart bulbs and LED strips
      to rapidly switch red, green, blue, and white diodes at varying duty cycles,
      controlling both brightness and color temperature.
    / Motorized Blind / Shade Motors: Tubular DC motors that raise or lower window
      shades in sync with artificial lights to balance natural and electric
      illumination.

#pagebreak()

= What is fog computing? Explain its architecture and role in IoT applications.

Fog computing (also called fog networking or fogging) is a decentralized computing
architecture that extends cloud computing capabilities (compute, storage, and
networking) closer to the edge of the network where IoT data is generated. Rather
than sending every raw data packet from sensors to a distant centralized cloud data
center, fog computing processes time-sensitive data locally on intermediate network
devices (called fog nodes) such as industrial gateways, routers, switches, and local
micro-servers.

== Architecture of Fog Computing

Fog computing acts as a middle tier between physical IoT hardware and the cloud,
typically organized into a three-tier hierarchy (or expanded internally into six
functional sub-layers):
+ / Edge / End-Device Tier (Bottom Tier):
    / Components: IoT sensors, actuators, smart meters, connected vehicles,
      industrial cameras, and wearable devices.
    / Function: Generates raw telemetry data and executes physical actions. Devices
      here have limited processing power, battery life, and storage, so they forward
      data upward to nearby fog nodes.
+ / Fog Tier (Middle Tier):
    / Components: Smart gateways, edge routers, base stations, embedded servers, and
      local access points positioned inside a factory, building, vehicle, or
      neighborhood.
    / Internal Functional Sub-Layers:
      - / Physical & Virtualization Layer: Manages physical hardware resources
          alongside virtualized containers or virtual machines running multiple
          isolated IoT services on a single gateway.
      - / Monitoring Layer: Tracks node health, energy usage, CPU/memory load, and
          network bandwidth across distributed fog nodes.
      - / Pre-processing & Storage Layer: Filters out noise, aggregates duplicate
          readings, compresses streams, and caches transient data locally so only
          meaningful summaries reach the cloud.
      - / Security Layer: Handles local device authentication, payload encryption,
          and privacy anonymization before data leaves the local premises.
    / Function: Runs real-time analytics, triggers immediate local automation loops,
      and buffers data if internet connectivity drops.
+ / Cloud Tier (Top Tier):
    / Components: Centralized hyperscale data centers and enterprise cloud platforms.
    / Function: Performs heavy, non-time-critical tasks such as training machine
      learning models across global datasets, storing multi-year historical archives,
      and providing enterprise-wide dashboards.

#pagebreak()

= Compare fog computing and cloud computing with respect to processing location, response time and application.

Fog computing and cloud computing differ primarily in where data is processed
relative to the devices generating it, which directly governs their response times
and ideal use cases.

#table(
  columns: 2,
  [Fog Computing], [Cloud Computing],

  [Decentralized / Local Edge: Data is processed near the data source on intermediate
    local network nodes such as IoT gateways, routers, switches, and on-premise
    micro-servers.],
  [Centralized / Remote: Data is transmitted over the internet to large, centralized
    hyperscale data centers located miles or continents away from the end user.],

  [Near Real-Time (Low Latency): Typically milliseconds, because data avoids a long
    round-trip across wide-area networks (WAN) and is handled locally.],
  [Higher Latency: Typically tens to hundreds of milliseconds (or longer during
    network congestion), constrained by physical distance and internet routing
    overhead.],

  [Time-critical, bandwidth-heavy, or offline-resilient workloads: autonomous
    vehicles, industrial robotics, smart traffic signals, smart home local
    automation, and real-time patient monitoring.],
  [Compute-intensive, large-scale, or non-time-sensitive workloads: training AI/ML
    models, multi-year big data analytics, enterprise SaaS/ERP platforms, web
    hosting, and archival storage.],
)

== Processing Location

/ Fog Computing: Operates as an intermediate layer between physical IoT devices and
  the cloud. Compute and storage resources are distributed across thousands of
  geographically dispersed fog nodes inside factories, vehicles, smart buildings, or
  cellular base stations.
/ Cloud Computing: Consolidates massive pools of virtualized servers and storage
  arrays inside centralized facilities. End devices must send raw data upward through
  local routers and internet service providers to reach these central hubs.

== Response Time

/ Fog Computing: Because analytics and control logic run one network hop away from
  sensors, fog nodes trigger immediate responses. Furthermore, fog nodes continue
  executing local rules with minimal delay even if external internet connectivity
  drops.
/ Cloud Computing: Every request must traverse the public internet, undergo cloud
  queue processing, and travel back to the actuator. While cloud servers execute
  complex computations rapidly once data arrives, network transit time makes pure
  cloud architectures unsuitable for split-second physical control loops.

== Applications

/ Fog Computing: Best suited for scenarios where a delay of even a fraction of a
  second causes safety hazards or operational failure such as collision avoidance in
  connected cars, emergency shutoffs on automated assembly lines, or filtering
  continuous high-definition surveillance streams before sending only alerts upward.
/ Cloud Computing: Best suited for global coordination and heavy computation that
  exceeds local hardware capacity such as aggregating telemetry across millions of
  devices worldwide, running historical trend analysis, hosting web applications, and
  managing enterprise-wide software updates.

#pagebreak()

= Explain the concept of a smart city and describe the role of IoT in its development.

A smart city is an urban area that uses digital technology, data analytics, and
connected infrastructure to improve the quality of life for its residents, optimize
municipal operations, and promote sustainable economic growth. Rather than relying
solely on traditional physical infrastructure, a smart city integrates a digital
layer that allows city systems (such as transportation, energy, water, and public
safety) to respond dynamically to real-time demand.

The Internet of Things (IoT) serves as the foundational nervous system of a smart
city. IoT refers to a vast network of physical objects embedded with sensors,
software, and connectivity that collect and exchange data over the internet.

IoT bridges the physical and digital worlds through a continuous four-stage cycle:
data collection via field sensors, transmission over high-speed networks (such as 5G
or LPWAN), cloud or edge processing to extract actionable insights, and automated
actuation to adjust city services.

== Applications

/ Smart Mobility and Traffic Management: Embedded road sensors, connected traffic
  signals, and GPS transponders monitor vehicle flow in real time. Systems
  dynamically adjust signal timing to clear congestion, prioritize emergency
  vehicles, and guide drivers to open parking spaces via mobile apps, reducing idling
  time and emissions.
/ Smart Energy Grids: IoT-enabled AMI and grid sensors balance electricity supply and
  demand. They detect outages automatically, integrate distributed renewable energy
  sources like rooftop solar, and enable dynamic pricing to discourage peak-hour
  strain.
/ Water and Waste Management: Acoustic and pressure sensors inside water mains detect
  leaks early, saving significant volumes of treated water before pipes rupture. In
  waste management, ultrasonic fill-level sensors inside public bins notify
  collection fleets only when containers are full, optimizing routing and cutting
  fuel costs.
/ Environmental Monitoring and Street Lighting: Air quality sensors track particulate
  matter, noise levels, and urban heat islands, helping planners target pollution
  hotspots. Connected LED streetlights dim automatically when streets are empty and
  brighten when motion is detected, cutting municipal lighting energy consumption by
  up to 50-70%.
/ Public Safety and Structural Health: Smart cameras paired with edge analytics
  assist in crowd management and rapid incident detection, while accelerometers and
  strain gauges embedded in bridges, tunnels, and aging buildings alert engineers to
  structural fatigue before failures occur.

#pagebreak()

= Discuss any two IoT-based smart city services.

== 1. Intelligent Traffic Management

Traditional traffic lights run on pre-programmed timers, causing unnecessary idling
at empty intersections and bottlenecks during peak hours. An IoT-based Intelligent
Traffic Management System (ITMS) treats the road network as a live, adaptive flow.
/ How It Works:
  / Edge Sensing: Inductive loops embedded in the asphalt, radar detectors, and
    computer vision cameras track vehicle counts, speeds, and queue lengths in real
    time.
  / Centralized Analytics: Edge gateways transmit traffic telemetry via 5G or fiber
    to a central traffic management platform. Machine learning models predict
    congestion buildup minutes before gridlock forms.
  / Dynamic Actuation: The platform automatically adjusts traffic signal phases
    extending green lights on congested arteries or synchronizing "green waves"
    across consecutive intersections.
/ Specialized Capabilities:
  / Emergency Vehicle Preemption: GPS transponders on ambulances and fire trucks
    communicate with upcoming signals to clear cross-traffic automatically.
  / Smart Parking Integration: Ground-mounted magnetic sensors detect open curbside
    spots and push availability to driver navigation apps, cutting down circling
    traffic.
/ Urban Impact: Cities using adaptive signal control typically see reduced
  intersection wait times, lower fuel consumption and tailpipe emissions, and
  significantly faster emergency response times.

== 2. Smart Waste Management

Conventional waste collection relies on static weekly routes, meaning trucks often
empty half-full bins while heavily used public bins overflow. IoT turns sanitation
into an on-demand logistics operation.
/ How It Works:
  / In-Bin Sensing: Ruggedized ultrasonic or time-of-flight sensors mounted inside
    bin lids measure fill levels, while load cells track weight and internal
    thermistors monitor for fire hazards.
  / Low-Power Telemetry: Because bins sit throughout neighborhoods without mains
    power, battery-operated sensors transmit small data packets over LPWAN networks
    to a cloud dashboard.
  / Dynamic Route Optimization: When a bin crosses a fullness threshold (typically
    75-80%), cloud software flags it and computes the shortest fuel-efficient
    collection route for sanitation trucks, skipping empty containers.
/ Urban Impact: Municipalities generally lower fleet fuel and maintenance costs,
  eliminate overflowing bins that attract pests, and reduce heavy truck traffic on
  residential streets.

#pagebreak()

= What are connected vehicles? Explain how IoT enables communication, monitoring and improved vehicle services.

Connected vehicles are automobiles, trucks, or transit buses equipped with
bidirectional wireless connectivity and onboard computing that allow them to exchange
data with other vehicles, roadside infrastructure, pedestrians, and cloud platforms.
Rather than operating as isolated machines, they function as mobile edge nodes within
a broader smart city transportation network.

Through the Internet of Things (IoT), vehicles combine internal sensors, an On-Board
Unit, and cellular or short-range radios to transform raw telemetry into real-time
communication, continuous monitoring, and automated services.

== Benifits

By pairing continuous telemetry with cloud computing, IoT unlocks digital services
throughout the vehicle's lifecycle:
/ Over-the-Air (OTA) Software Updates: Automakers remotely patch cybersecurity
  vulnerabilities, refine battery management algorithms, and deploy new infotainment
  or driver-assistance features without requiring a dealership visit.
/ Automated Emergency Response (eCall): When airbag or impact sensors detect a severe
  crash, the vehicle automatically dials emergency services and transmits its exact
  GPS coordinates, direction of travel, and occupant count.
/ Smart EV Charging & Parking: Connected electric vehicles query nearby charging
  stations for real-time plug availability, reserve a slot, and initiate automated
  billing upon arrival.
/ Usage-Based Insurance (UBI): With driver consent, insurers analyze verified
  telematics data (such as mileage, night driving, and smooth braking) to offer
  personalized, lower-cost premiums.

#pagebreak()

= Discuss the applications and importance of IoT in connected transportation.

The Internet of Things (IoT) forms the operational backbone of connected
transportation, linking vehicles, roadways, transit fleets, and logistics hubs into a
unified, data-driven mobility network. By embedding sensors, telematics units, and
low-latency wireless connectivity across physical transport assets, IoT transforms
isolated roadways and vehicles into responsive systems capable of real-time
coordination.

== Importance

Beyond individual features, IoT is critical to modern transportation systems across
five foundational dimensions:
/ Improved Road Safety: Human error causes the vast majority of traffic accidents.
  IoT extends a vehicle's awareness beyond line-of-sight sensors allowing cars to
  detect sudden braking multiple vehicles ahead, warn of icy road patches, or alert
  drivers to pedestrians hidden around blind corners.
/ Reduced Congestion and Travel Delays: By synchronizing traffic signals with live
  vehicle flows and routing drivers around bottlenecks, IoT increases the capacity of
  existing road infrastructure without requiring costly physical road expansion.
/ Environmental Sustainability: Smoother traffic flow reduces stop-and-go idling,
  optimized logistics routes cut unnecessary mileage, and smart EV charging
  integrations accelerate the shift toward low-emission transit.
/ Lower Operational and Maintenance Costs: Transit agencies and freight operators
  significantly reduce fuel waste, unplanned downtime, and emergency repair expenses
  through telematics-driven route planning and predictive diagnostics.
/ Foundation for Autonomous Mobility: Self-driving vehicles rely heavily on IoT and
  V2X infrastructure for high-definition map updates, cooperative intersection
  navigation, and environmental context that onboard cameras and LiDAR alone cannot
  capture.

== Applications

#table(
  columns: (19%, 31%, auto),
  [Domain], [Technologies], [Functionality],

  [Vehicle-to-Everything (V2X) Safety],
  [C-V2X, DSRC, onboard radar, LiDAR, and roadside units],
  [Enables real-time data exchange between cars, traffic signals, pedestrians and
    cloud networks to trigger collision warnings and emergency brake alerts],

  [Smart Public Transit],
  [Automatic Vehicle Location, passenger counters, contactless fare readers, and
    digital station displays],
  [Delivers accurate live arrival times to commuter apps, dispatches extra buses
    during demand surges, and streamlines contactless ticketing],

  [Predictive Maintenance & Diagnostics],
  [Engine, battery, brake-wear, and tire-pressure sensors paired with cloud
    analytics],
  [Flags mechanical anomalies before breakdowns occur, schedules proactive servicing,
    and supports remote Over-the-Air software updates],

  [Connected EV & Charging Networks],
  [Smart chargers, battery management systems, and grid-load sensors],
  [Allows electric vehicles to locate available charging stalls, reserve ports,
    automate billing, and balance charging loads on the electrical grid],
)

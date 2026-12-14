#import "snippets/frontpage.typ": index, starter
#starter([internet of things \ assignment])

#show table: set block(breakable: false)

#let max-outline-width = 14.0cm
#show outline.entry: it => if (repr(it.element.body).match("[GROUP ") != none) {
  v(15pt)
  text(1.4em, strong(it))
} else if measure(it.body()).width > max-outline-width {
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

// == Layers and Functions

// #align(center, image("assets/iot architecture.webp", width: 50%))

// 1. Perception (Sensing) Layer
//    - Collects real-world data such as temperature, humidity, motion, light, or pressure using sensors.
//    - Uses actuators to perform physical actions like switching devices on/off or adjusting system parameters.
//    - Identifies and tracks physical objects using technologies such as RFID and NFC.
// 2. Transport / Network Layer
//    - Transfers sensed data from IoT devices to gateways, edge nodes, or cloud platforms.
//    - Maintains reliable communication using wired and wireless technologies like Wi-Fi, Bluetooth, Zigbee, and cellular networks.
//    - Supports communication protocols to ensure efficient and secure data exchange between devices and systems.
// 3. Processing / Middleware Layer
//    - Filters, analyzes, and stores incoming data for further use and decision-making.
//    - Manages connected devices, handles interoperability, and supports scalability across large IoT deployments.
//    - Ensures data integrity, authentication, and secure access to IoT services.
// 4. Application Layer
//    - Provides dashboards, mobile apps, or web interfaces for monitoring and controlling IoT systems.
//    - Presents processed data in a meaningful form to support analysis and decision-making.
//    - Delivers domain-specific solutions such as smart homes, healthcare monitoring, industrial automation, and smart cities.

== Components of IoT

#align(center, image("assets/iot ecosystem.webp", width: 70%))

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

#table(
  columns: 3,
  [STAGE], [SMART STREET LIGHTING], [AUTOMATED GREENHOUSE],

  [Sensing],
  [Ambient light sensor (LDR) detects dusk; ultrasonic or PIR motion sensor detects
    an approaching pedestrian.],
  [Temperature and $C O_2$ sensors detect overheating and stale air inside the
    greenhouse.],

  [Processing],
  [Embedded controller or edge gateway evaluates light threshold and motion
    trigger.],
  [Cloud or edge rules engine compares readings against optimal crop growth ranges.],

  [Actuation],
  [Pulse-width modulation (PWM) driver dims or brightens the LED luminaire to full
    brightness.],
  [Linear actuators open roof vents, and relays switch on exhaust fans until
    temperature normalizes.],
)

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

== Layers of IoT Interoperability

#table(
  columns: (17%, auto, auto),
  [LAYER], [STANDARDIZATION TARGET], [COMMON EXAMPLES],

  [Technical (Connectivity)],
  [Physical radios, network links, and transport protocols so devices can transmit
    packets.],
  [Wi-Fi, Bluetooth Low Energy (BLE), Zigbee, Thread, LoRaWAN],

  [Syntactic (Data Format)],
  [The structure and encoding of exchanged messages so systems can parse them
    reliably.],
  [JSON, XML, CBOR, Protocol Buffers],

  [Semantic (Meaning)],
  [Shared data models and vocabularies so devices interpret the meaning of values
    identically (eg: knowing `"temp": 22` means 22°C).],
  [W3C Web of Things (WoT), IPSO Smart Objects, Matter clusters],

  [Organizational (Platform)],
  [Cross-platform APIs, security policies, and governance rules across different
    businesses or ecosystems.],
  [OAuth 2.0, RESTful APIs, cloud-to-cloud connectors],
)

#pagebreak()

= Explain the basic steps for connecting a sensor and an actuator to an Arduino board.

== Hardware Wiring & Setup

+ / Disconnect Power Before Wiring: Prevents short circuits and board damage. Unplug
    the USB cable and any external battery or barrel-jack power supply from the
    Arduino board before inserting wires or components.
+ / Establish Common Power and Ground Rails: Connect the Arduino's 5V (or 3.3V,
    depending on component ratings) and GND pins to the positive (`+`) and negative
    (`-`) power rails of a breadboard so both the sensor and actuator share a common
    ground reference.
+ / Wire the Sensor (Input): Connect the sensor's `VCC` and `GND` pins to the
    breadboard power rails, then connect its signal output pin to an Analog Input pin
    (such as `A0` for analog voltage sensors) or a Digital I/O pin (such as `D2` for
    digital sensors).
+ / Wire the Actuator with Driver Protection (Output): High-current actuators require
    an external supply and driver. For a low-power indicator like an LED, connect a
    Digital Output pin (such as `D9`) through a 220 $Omega$ current-limiting resistor
    to the anode, and connect the cathode to `GND`. For motors, solenoids, or relays,
    connect the digital pin to a transistor, MOSFET, or relay module that switches an
    external power supply rather than drawing heavy current directly from the Arduino
    pin.

== Programming & Testing

+ / Write the Setup Logic (`void setup()`): Open the Arduino IDE and configure the
    pin directions and serial debugging:
    - Set the sensor pin as `INPUT` (optional for analog pins, required for digital
      pins).
    - Set the actuator pin as `OUTPUT` using `pinMode(actuatorPin, OUTPUT)`.
    - Initialize `Serial.begin(9600)` to monitor live sensor readings on your
      computer.
+ / Read, Evaluate, and Actuate (`void loop()`): Write the continuous control loop:
    / Sense: Read the sensor value via `analogRead(sensorPin)` or
      `digitalRead(sensorPin)` and convert raw units into meaningful measurements
      (such as degrees Celsius).
    / Decide: Compare the measurement against a threshold using an `if / else`
      statement.
    / Actuate: Trigger the actuator using `digitalWrite(actuatorPin, HIGH)` for
      on/off switching or `analogWrite(actuatorPin, value)` for variable
      speed/brightness control.
+ / Upload, Calibrate, and Verify: Reconnect the USB cable, select the correct board
    and COM port in the Arduino IDE, and click Upload. Open the Serial Monitor to
    verify that sensor readings update accurately and trigger the actuator reliably
    when you apply heat, light, or motion to the sensor.

#pagebreak()

= Describe the purpose of communication protocols in IoT and explain their role in device communication.

IoT communication protocols are sets of rules that enable devices to exchange data
efficiently over networks. Different protocols operate at different layers: some
manage data delivery, others handle addressing and routing, while application-layer
protocols define how devices and applications exchange information.

== Application Layer Protocols

/ MQTT (Message Queuing Telemetry Transport): A lightweight, low-overhead protocol
  using a publish/subscribe model. Devices send data to a broker, which distributes
  it to subscribers, making it ideal for remote or low-power IoT devices.
/ CoAP (Constrained Application Protocol): A simple, web-like protocol designed for
  constrained devices. It uses request/response messaging and can work over UDP,
  reducing bandwidth usage and enabling efficient communication for small sensors and
  actuators.
/ HTTP (Hypertext Transfer Protocol): A widely used protocol for web communication.
  In IoT, it connects devices to web servers or cloud platforms, allowing easy
  integration with web-based applications and dashboards.

== Transport Layer Protocols

/ TCP (Transmission Control Protocol): Provides reliable, ordered data delivery using
  error detection, acknowledgements, and retransmission. It is suitable for
  applications that require dependable data transfer.
/ UDP (User Datagram Protocol): A connectionless transport protocol with low
  overhead. It does not guarantee data delivery or ordering, making it suitable for
  applications where low latency is important.

== Network Support Protocols

/ IPv6: Provides a significantly larger address space than IPv4, allowing a large
  number of IoT devices to receive unique IP addresses. It also supports features
  such as stateless address autoconfiguration.
/ 6LoWPAN (IPv6 over Low-Power Wireless Personal Area Networks): Allows small,
  low-power devices to use IPv6 by compressing headers and enabling communication
  over constrained wireless networks, such as sensor networks.

#pagebreak()

= Write a short note on sensor networks and explain how sensor nodes communicate.
#pagebreak()

= Introduce Python programming in the context of IoT. Mention how Python can be used to collect or process sensor data.
#pagebreak()

= Explain the features of Raspberry Pi and its role in implementing an IoT solution.

A Raspberry Pi is a low-cost, credit-card-sized Single-Board Computer that runs a
full Linux operating system. Unlike simple microcontrollers (such as Arduino), it
combines general-purpose computing power with direct hardware interfacing, making it
a versatile bridge between physical sensors and cloud platforms.

== Key Features:

/ System-on-Chip (SoC) & Memory: Powered by multi-core ARM processors (up to
  quad-core Cortex-A76 on models like Raspberry Pi 5) paired with 1 GB to 8+ GB of
  DDR4 RAM, enabling multitasking, local databases, and lightweight machine learning
  inference.
/ 40-Pin GPIO Header: A dedicated General-Purpose Input/Output pin array that
  supports digital I/O, PWM, and standard hardware communication buses:
/ I2C & SPI: For high-speed communication with digital sensors, displays, and
  analog-to-digital converters.
/ UART: For serial communication with GPS modules, cellular modems, and
  microcontrollers.
/ Built-in Network Connectivity: Integrated dual-band Wi-Fi (802.11ac), Bluetooth /
  BLE, and Gigabit Ethernet allow seamless local and internet communication without
  external shields.
/ Rich Peripheral Interfaces: Includes USB 3.0/2.0 ports, HDMI display outputs, CSI
  (Camera Serial Interface) for computer vision, DSI for touchscreens, and PCIe on
  newer boards for fast NVMe storage or AI accelerators.
/ Linux OS & Software Ecosystem: Runs Raspberry Pi OS (Debian-based Linux),
  supporting high-level languages like Python, C++, and Node.js, along with Docker
  containers and standard networking stacks.

== Role:

In an IoT architecture, a Raspberry Pi typically operates at the Edge / Gateway Layer
rather than acting as a battery-powered remote sensor node (since it draws
significantly more power (typically 2.5 W to 12 W) than microcontrollers).

#table(
  columns: (22%, auto),
  [Architectural Role], [Function in an IoT Deployment],

  [IoT Edge Gateway],
  [Aggregates data from low-power sensor nodes over BLE, Zigbee, or LoRa, translates
    lightweight protocols into standard IP traffic, and routes it to cloud
    platforms.],

  [Edge Computing & Local Analytics],
  [Processes, filters, and compresses raw telemetry locally before cloud transmission
    reducing bandwidth costs and latency. It can also run lightweight AI models for
    real-time anomaly detection or camera-based object recognition.],

  [Local Control & Automation Hub],
  [Executes time-critical closed-loop logic on-site so the system continues operating
    safely even if internet connectivity drops.],

  [Local Server & Visualization],
  [Hosts local dashboards, time-series databases (InfluxDB), and an on-premise MQTT
    broker (Mosquitto) for self-contained smart home or industrial setups.],

  [Rapid Prototyping Platform],
  [Allows developers to build, test, and remotely debug full-stack IoT
    proof-of-concepts using SSH, Git, and Python libraries before scaling to custom
    production hardware.],
)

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

= Write a short note on activity monitoring using IoT.
#pagebreak()

#heading(numbering: none)[GROUP C]

#set heading(numbering: (..nums) => if nums.len() == 1 {
  // "Q" + str(nums.at(0)) + if calc.odd(nums.at(0)) { " a)" } else { " b)" }
  let n = nums.at(0)
  "Q" + str(calc.floor((n + 13) / 2)) + if calc.odd(n) { " a)" } else { " b)" }
} else {
  numbering("1")
})

= Explain the architecture of an IoT-based smart home system with a neat diagram.

#image("assets/iot architecture.webp", width: 80%)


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

== Applications

- Smart Agriculture: Automates irrigation schedules, monitors soil conditions and
  analyzes crop health using real-time sensor readings.
- Asset Tracking: Monitors the movement of vehicles, shipments and equipment using
  GPS telemetry and beacon signals.
- Smart Grids: Balances power distribution, forecasts consumption patterns and
  reduces transmission losses dynamically.
- Home Automation: Controls lighting, door locks, appliances and climate settings
  based on user behavior patterns.
- Industrial Automation: Predicts machinery faults, schedules maintenance and
  improves production accuracy in factories.

== Advantages

- Scalability: Supports the integration of additional devices and sensors as business
  requirements grow without major architectural redesigns.
- Resource Efficiency: Minimizes power consumption and maintenance overhead by
  optimizing operations through data-driven control.
- Real-Time Insights: Provides instant visibility of ongoing processes using live
  sensor streams to enable faster responses.
- Interoperability: Allows cross-vendor device communication through open protocols
  to improve connectivity in diverse environments.
- Predictive Analytics: Forecasts equipment failures and workload fluctuations using
  AI models to reduce unexpected downtime.

== Disadvantages

- Security Vulnerabilities: Connected devices are susceptible to cyberattacks,
  unauthorized access and data breaches due to weak security layers.
- High Initial Costs: Implementing sensors, gateways and communication infrastructure
  requires significant upfront investment.
- Compatibility Challenges: Different vendor standards and communication protocols
  create difficulties in integrating heterogeneous systems.
- Network Dependency: Connectivity issues can interrupt data flow and disrupt
  real-time operations across remote deployments.
- Complex Maintenance: Large-scale IoT deployments require continuous monitoring,
  regular updates and specialized management tools.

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

== Role of Fog Computing in IoT Applications

#table(
  columns: (15%, auto, auto),
  [Architectural Role], [How It Works], [Practical IoT Impact],

  [Ultra-Low Latency],
  [Decisions happen milliseconds away on local fog nodes instead of making a round
    trip to a remote cloud server.],
  [Critical for autonomous vehicles avoiding obstacles, robotic assembly lines, and
    smart grid fault isolation.],

  [Bandwidth Optimization],
  [Fog nodes filter, deduplicate, and aggregate raw sensor streams sending only
    anomalies or hourly summaries to the cloud.],
  [Prevents network congestion when thousands of video cameras or vibration sensors
    stream continuously.],

  [Offline Resilience],
  [Local processing and storage allow IoT systems to keep operating autonomously
    during internet outages.],
  [A smart home hub or hospital monitoring system continues running local alarms and
    controls even when WAN connectivity fails.],

  [Data Privacy & Compliance],
  [Sensitive data (e.g., patient vitals, indoor camera feeds) is processed and
    anonymized locally before external transmission.],
  [Reduces exposure of raw personal or proprietary data over public networks and
    helps meet data residency rules.],

  [Protocol Translation],
  [Fog gateways bridge heterogeneous device protocols (Zigbee, BLE, Modbus, LoRaWAN)
    into standard IP protocols (MQTT, HTTPS).],
  [Enables legacy industrial machinery and low-power wireless sensors to communicate
    seamlessly with modern cloud APIs.],
)

== Fog vs. Edge vs. Cloud Computing

#table(
  columns: (14%, auto, auto, auto),
  [Dimension], [Edge Computing], [Fog Computing], [Cloud Computing],

  [Location of Processing],
  [Directly on the sensor, microcontroller, or attached device],
  [On local network infrastructure (gateways, routers, local servers)],
  [Centralized remote data centers],

  [Latency],
  [Lowest (sub-millisecond to a few milliseconds)],
  [Very low (milliseconds)],
  [Higher (tens to hundreds of milliseconds)],

  [Compute & Storage],
  [Very constrained],
  [Moderate (scalable across local clusters)],
  [Virtually unlimited],

  [Scope],
  [Single device or immediate local endpoint],
  [Multi-device local area (building, factory, cell tower)],
  [Global / enterprise-wide],
)

= Compare fog computing and cloud computing with respect to processing location, response time and application.

Fog computing and cloud computing differ primarily in where data is processed
relative to the devices generating it, which directly governs their response times
and ideal use cases.

#table(
  columns: (15%, auto, auto),
  [Parameter], [Fog Computing], [Cloud Computing],

  [Processing Location],
  [Decentralized / Local Edge: Data is processed near the data source on intermediate
    local network nodes such as IoT gateways, routers, switches, and on-premise
    micro-servers.],
  [Centralized / Remote: Data is transmitted over the internet to large, centralized
    hyperscale data centers located miles or continents away from the end user.],

  [Response Time],
  [Near Real-Time (Low Latency): Typically milliseconds, because data avoids a long
    round-trip across wide-area networks (WAN) and is handled locally.],
  [Higher Latency: Typically tens to hundreds of milliseconds (or longer during
    network congestion), constrained by physical distance and internet routing
    overhead.],

  [Applications],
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

A smart city is an urban area that integrates information and communication
technologies (ICT) with physical infrastructure to optimize municipal operations,
reduce resource consumption, and improve residents' quality of life. Rather than
relying on static schedules or manual inspections, a smart city uses real-time data
to respond dynamically to changing urban conditions such as traffic surges, power
grid fluctuations, or water leaks.

The Internet of Things (IoT) acts as the sensory and operational nervous system of a
smart city. It connects millions of physical devices (embedded with sensors,
software, and network connectivity) so they can collect, exchange, and act on data
without constant human intervention.

== How IoT Powers Smart City Development

IoT transforms passive urban infrastructure into responsive, automated systems across
four architectural stages:
/ Sensing & Data Collection: Distributed sensors, cameras, and smart meters
  continuously capture environmental and operational metrics (e.g., vehicle density,
  air particulates, water pressure).
/ Connectivity: Data travels from the edge to central platforms using low-power
  wide-area networks (LPWAN), 5G, fiber optics, or Wi-Fi.
/ Data Processing & Analytics: Cloud and edge computing platforms analyze incoming
  streams using machine learning to detect anomalies, predict failures, or optimize
  resource allocation.
/ Automated Actuation: Insights trigger immediate physical responses such as
  adjusting traffic signal timing, rerouting power loads, or dispatching maintenance
  crews often before citizens notice a disruption.

== Key Applications Across Urban Sectors

#table(
  columns: (18%, auto, auto),
  [Urban Sector], [IoT Deployment], [Operational Impact],

  [Transportation & Mobility],
  [Inductive road loops, connected traffic cameras, smart parking sensors, and
    transit GPS trackers.],
  [Adjusts traffic lights dynamically to clear congestion, guides drivers to open
    parking spots, and provides live arrival updates.],

  [Energy & Smart Grids],
  [Smart utility meters, grid-edge voltage sensors, and automated substation
    switches.],
  [Balances supply and demand in real time, integrates fluctuating renewable energy,
    and isolates power outages automatically.],

  [Water & Waste Management],
  [Acoustic leak detectors, flow meters, and ultrasonic fill-level sensors inside
    public bins.],
  [Pinpoints underground pipe leaks early to prevent water loss and optimizes garbage
    collection routes based on actual bin fullness.],

  [Public Safety & Environment],
  [Air quality monitors, acoustic gunshot detectors, structural health sensors on
    bridges, and adaptive LED streetlights.],
  [Alerts authorities to pollution spikes or structural stress, dims streetlights
    when streets are empty, and speeds up emergency response.],
)

== Core Implementation Challenges

While IoT enables significant efficiency gains, scaling it across an entire
municipality introduces critical hurdles:
/ Cybersecurity & Privacy: Millions of connected endpoints expand the attack surface
  for hackers, while continuous public monitoring raises strict data privacy and
  surveillance concerns.
/ Interoperability: Legacy infrastructure and sensors from competing vendors often
  use incompatible communication protocols, creating isolated data silos rather than
  a unified city platform.
/ Upfront Capital & Maintenance: Deploying city-wide sensor networks, upgrading
  telecommunications backbones, and replacing millions of batteries over time require
  sustained municipal funding.

= Discuss any two IoT-based smart city services.

Two of the most impactful IoT-based smart city services are Intelligent Traffic
Management and Smart Waste Management. Both replace fixed, manual schedules with
real-time sensor feedback and automated decision-making.

== Intelligent Traffic Management

Traditional traffic lights run on pre-programmed timers, causing unnecessary idling
at empty intersections and bottlenecks during peak hours. An IoT-based Intelligent
Traffic Management System (ITMS) treats the road network as a live, adaptive flow.
/ How It Works:
  / Edge Sensing: Inductive loops embedded in the asphalt, radar detectors, and computer vision cameras track vehicle counts, speeds, and queue lengths in real time.
  / Centralized Analytics: Edge gateways transmit traffic telemetry via 5G or fiber to a central traffic management platform. Machine learning models predict congestion buildup minutes before gridlock forms.
  / Dynamic Actuation: The platform automatically adjusts traffic signal phases extending green lights on congested arteries or synchronizing "green waves" across consecutive intersections.
/ Specialized Capabilities:
  / Emergency Vehicle Preemption: GPS transponders on ambulances and fire trucks communicate with upcoming signals to clear cross-traffic automatically.
  / Smart Parking Integration: Ground-mounted magnetic sensors detect open curbside spots and push availability to driver navigation apps, cutting down circling traffic.
/ Urban Impact: Cities using adaptive signal control typically see reduced intersection wait times, lower fuel consumption and tailpipe emissions, and significantly faster emergency response times.

== Smart Waste Management

Conventional waste collection relies on static weekly routes, meaning trucks often
empty half-full bins while heavily used public bins overflow. IoT turns sanitation
into an on-demand logistics operation.
/ How It Works:
  / In-Bin Sensing: Ruggedized ultrasonic or time-of-flight sensors mounted inside bin
    lids measure fill levels, while load cells track weight and internal thermistors
    monitor for fire hazards.
  / Low-Power Telemetry: Because bins sit throughout neighborhoods without mains power,
    battery-operated sensors transmit small data packets over LPWAN networks to a cloud
    dashboard.
  / Dynamic Route Optimization: When a bin crosses a fullness threshold (typically
    75-80%), cloud software flags it and computes the shortest fuel-efficient
    collection route for sanitation trucks, skipping empty containers.
/ Urban Impact: Municipalities generally lower fleet fuel and maintenance costs,
  eliminate overflowing bins that attract pests, and reduce heavy truck traffic on
  residential streets.

== Service Comparison

#table(
  columns: (15%, auto, auto),
  [Dimension], [Intelligent Traffic Management], [Smart Waste Management],
  [Primary Sensors],
  [Inductive road loops, radar, AI cameras, GPS],
  [Ultrasonic fill sensors, weight cells, temperature probes],

  [Connectivity Needs],
  [High-bandwidth, low-latency (5G, fiber)],
  [Low-bandwidth, long-battery (LoRaWAN, NB-IoT)],

  [Response Loop],
  [Seconds (real-time signal switching)],
  [Hours to daily (shift-level route planning)],

  [Core Outcome],
  [Reduced congestion, emissions, and emergency delays],
  [Lower fleet mileage, cleaner streets, fewer overflows],
)

#pagebreak()

= What are connected vehicles? Explain how IoT enables communication, monitoring and improved vehicle services.


= Discuss the applications and importance of IoT in connected transportation.
#pagebreak()

= Define Industrial IoT (IIoT) and explain its major features.
= Discuss any two applications of IIoT in industrial environments.
#pagebreak()

= Explain the role of IoT in smart grid systems.
= Describe how sensing, communication and monitoring support efficient electricity management.
#pagebreak()

= Discuss the applications of IoT in agriculture, such as crop/soil monitoring and smart irrigation.
= Explain the benefits of using IoT in agricultural management.
#pagebreak()

= Explain the architecture and working of an IoT-based healthcare monitoring system.
= Discuss the benefits and practical uses of IoT in patient monitoring.
#pagebreak()

= Describe the steps involved in designing an Arduino-based temperature monitoring system, including sensor connections.
= Write an illustrative Arduino program structure to read a sensor value and control an output device. Explain the main instructions.
#pagebreak()

= Explain how Raspberry Pi can be used as the processing unit in an IoT system.
= Describe a basic implementation workflow using Raspberry Pi and Python to collect sensor data.
#pagebreak()

= Explain the architecture of a sensor-network-based IoT system, identifying sensor nodes and the communication/networking component.
= Discuss the role of M2M communication in such a system.
#pagebreak()

= What is activity monitoring in IoT? Explain its working with a suitable system design.
= Discuss two practical applications of activity monitoring and the role of sensors in them.

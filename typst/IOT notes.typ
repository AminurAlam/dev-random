// https://kp.kiit.ac.in/pdf_files/06/6th-Sem_CSE_Internet-of-Things_SM.pdf
// https://vemu.org/uploads/lecture_notes/09_01_2024_1213219588.pdf

#import "snippets/note.typ": *
#show: template.with("IoT", depth: 1)

#set heading(numbering: (..nums) => if nums.len() == 1 {
  let n = nums.at(0)
  str(n) + if n > 12 { if calc.odd(n) { " a)" } else { " b)" } }
})

// #let que = body => heading(
//   depth: 1,
//   numbering: (..nums) => {
//     let n = nums.at(0)
//     str(n) + if n > 12 { if calc.odd(n) { " a)" } else { " b)" } }
//   },
//   body,
// )

// #show heading.where(depth: 1): it => {
//   it(numbering: none)
// }

#let reuse(label) = context query(label).at(0, default: [404 not found])

#pagebreak()

/ Internet of Things (IoT): #[Iot is an ecosystem of connected physical object that
    are accessible through internet. These devices use various sensors and actuators
    for sending and receiving data. Iot means anything which can be connected to
    internet and can be controlled or monitored using internet from smart devices or
    PC.] <iot>
/ Sensor: #[A sensor is a hardware device that detects changes in its physical
    environment (such as temperature, light, or motion) and converts those inputs
    into measurable electrical signals.] <sensor>
/ Actuator: #[An actuator is a component that receives an electrical control signal
    and converts it into physical action or movement, such as a servo motor, solenoid
    valve, or smart relay switch.] <actuator>
/ Sensor network: #[A sensor network is a group of spatially distributed,
    interconnected sensors that monitor environmental or physical conditions and
    cooperatively transmit the collected data to a central
    location.] <sensor-network>
/ Machine-to-Machine (M2M) communication: #[It is a concept where two or more than
    two machines communicate with each other without human interaction using a wired
    or wireless mechanism. M2M is an technology that helps the devices to connect
    between devices without using internet. M2M communications offer several
    applications such as security, tracking and tracing, manufacturing and facility
    management. M2M is only subset of IoT] <m2m>
/ Interoperability in IoT: #[Interoperability in IoT is the ability of diverse
    devices, sensors, networks, and software platforms from different manufacturers
    to connect, exchange data, and work together seamlessly without requiring custom
    integration for every pairing. It relies on shared communication protocols,
    standardized data formats, and common application interfaces.] <interop>
/ Function of an Arduino board: An Arduino board acts as a microcontroller that reads
  incoming analog or digital data from sensors and executes programmed logic to
  control output devices like actuators.
/ Raspberry Pi: Raspberry Pi is a low-cost, credit-card-sized single-board computer
  capable of running a full operating system and functioning as an edge gateway or
  central controller in IoT applications.
/ Fog computing: Fog computing is a decentralized computing architecture that brings
  data storage, processing, and analytics closer to the IoT edge devices rather than
  relying solely on a distant central cloud.
/ Application of IoT (Healthcare/Agriculture): In healthcare, wearable IoT devices
  continuously monitor a patient's vital signs like heart rate and blood glucose
  levels to alert doctors of anomalies in real time.

#pagebreak()

= Basic components of an IoT system and their relationship with a simple block diagram.

/ IoT Devices (Things): Physical objects such as appliances, machines, vehicles, or
  wearables that sense data from the environment or perform actions.
/ Sensors: #reuse(<sensor>)
/ Actuators: #reuse(<actuator>)
/ Data Processing:
  Once the data is collected and it gets to the cloud, the software performs
  processing on the acquired data. This can range from something very simple, such as
  checking that the temperature reading on devices such as AC or heaters is within an
  acceptable range. It can sometimes also be very complex, such as identifying
  objects (such as intruders in your house) using computer vision on video \
  Types:
  - on device
  - edge
  - cloud
/ Connectivity Modules: Enable devices to communicate over networks using
  technologies such as Wi-Fi, Bluetooth, or cellular networks.
/ IoT Gateways: Aggregate data from multiple devices, perform protocol translation,
  and securely transmit data to cloud or edge platforms.
/ User Interface and Applications: Dashboards, mobile apps, or web interfaces that
  allow users to monitor data, control devices, and receive alerts.

  The information made available to the end-user in some way. This can achieve by
  triggering alarms on their phones or notifying through texts or emails. Also, a
  user sometimes might also have an interface through which they can actively check
  in on their IOT system. For example, a user has a camera installed in his house, he
  might want to check the video recordings and all the feeds through a web server.

#align(center, image("assets/iot ecosystem.webp", width: 70%))

#pagebreak()

= Describe the role of sensing and actuation in an IoT application, with suitable examples.

Sensing and actuation form the physical interface of any Internet of Things (IoT)
application. Together, they create a closed-loop feedback cycle that allows digital
software to perceive real-world conditions and physically respond to them without
human intervention.

== Role of Sensing:

/ Data acquisition: Sensors detect physical, chemical, or environmental parameters
  such as temperature, humidity, soil moisture, light, motion, pressure, or gas
  concentration and convert them into electrical or digital signals.
/ Context awareness: Continuous telemetry gives applications visibility into
  real-time conditions, anomalies, and trends rather than relying on manual checks or
  static schedules.
/ Decision input: Processed sensor readings feed rules engines, control algorithms,
  or machine learning models that determine whether an action is required.

/ Examples:
  - soil moisture sensors
  - Accelerometers and ultrasonic sensors mounted on factory motors detect abnormal
    vibration frequencies or acoustic shifts that indicate bearing wear before a
    breakdown occurs.
  - sensors in wearable smartwatches monitor blood volume changes to track heart rate
    and blood oxygen levels.
  - streetlight Ambient light sensor (LDR) detects dusk
  - ultrasonic or PIR motion sensor in cars to detect an approaching pedestrian
  - Temperature and $"CO"_2$ sensors detect overheating and stale air inside the
    greenhouse.

== Actuator

#reuse(<actuator>)

/ Role of Actuation:
  - Physical response: Actuators receive control commands from a microcontroller,
    gateway, or cloud platform and produce mechanical movement, thermal change, fluid
    flow, lighting, or switching.
  - Closed-loop automation: Together with sensors, actuators close the feedback loop
    so a system self-regulates without constant human intervention (for example,
    opening a valve when moisture drops and closing it once target moisture is
    reached).
  - Safety and efficiency: Actuation enables rapid protective responses (such as
    shutting off a circuit or valve during a fault) and optimizes resource use (such
    as energy or water).
/ Examples:
  - the controller energizes a solenoid valve to open irrigation pipes and water the
    crops, closing the valve once moisture returns to target levels.
  - If sensor detects temp above 24°C, thermostat turns on the air conditioning
  - When a gas sensor detects a methane leak, an automated safety controller
    activates a servo motor to shut off the main gas supply line and triggers
    high-intensity LED strobes and acoustic alarms.
  - control brightness of streetlight or house bulb
  - actuators open roof vents, and relays switch on exhaust fans until temperature
    normalizes in greenhouse.

#pagebreak()

= Compare IoT and M2M communication systems.

/ Internet of Things: #reuse(<iot>)
/ Machine to Machine: #reuse(<m2m>)

#table(
  columns: (20%, auto, auto),
  [BASIS], [IOT], [M2M],

  [Abbreviation], [Internet of Things], [Machine to Machine],
  [Intelligence],
  [Devices have objects that are responsible for decision making],
  [Some degree of intelligence is observed in this],

  [Scope ], [Broad; a superset of M2M], [Narrow; a subset of IoT ],

  [Connection type used],
  [The connection is via IP-based Network, cloud, Wi-Fi, 5G, LoRa & NB-IoT],
  [The connection is a point to point],

  [Type of Communication],
  [It supports cloud communication],
  [It supports point-to-point communication],

  [Communication protocol used],
  [Internet protocols are used such as HTTP, MQTT & CoAP],
  [Proprietary or non-IP protocols including SMS, cellular based & Modbus],

  [Data Sharing],
  [Data is shared between other applications that are used to improve the end-user
    experience],
  [Data is shared with only the communicating parties],

  [Internet],
  [Internet connection is required for communication],
  [Devices are not dependent on the Internet],

  [Architecture],
  [Involves the usage of both Hardware and Software],
  [Mostly hardware-based technology],

  [Scalability],
  [Highly scalable; supports many-to-many communication],
  [Limited; communication occurs between devices within the same network],

  [Scope],
  [A large number of devices yet scope is large],
  [Limited Scope for devices],

  [Business Type used],
  [Business 2 Business(B2B) and Business 2 Consumer(B2C)],
  [Business 2 Business (B2B)],

  [Open API support],
  [Supports Open API integrations],
  [There is no support for Open APIs],

  [It requires], [Generic commodity devices], [Specialized device solutions],

  [Centric], [Information and service centric], [Communication and device centric],

  [Human interaction ],
  [Designed for human interaction via apps and platforms],
  [Minimal; machine-only data exchange],

  [Approach used],
  [Horizontal enabler approach],
  [Vertical system solution approach],

  [Components],
  [Devices/sensors, connectivity, data processing, user interface],
  [Device, area networks, gateway, Application server],

  [Application],
  [Industrial automation, vending machines, and vehicle tracking],
  [Smart homes, smart cities, healthcare, and smart agriculture],

  [Examples],
  [Smart wearables, Big Data and Cloud, etc],
  [Sensors, Data and Information, etc],
)

#pagebreak()

= What is interoperability in IoT? Explain its importance with a suitable example.

#reuse(<interop>)

The key dimensions of Interoperability are:
- Device & Hardware Interoperability
- Network & Protocol Interoperability
- Syntactic & Semantic Interoperability
- Platform & Application Interoperability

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

/ Seamless communication: Devices using different technologies (ZigBee, Bluetooth,
  Wi-Fi) can understand and translate between them, so they work as one system
/ Enables cross-domain automation: Combined data from separate subsystems unlocks
  smarter workflows that isolated silos cannot achieve.
/ Supports future-proofing and longevity: Standard-compliant devices can adapt to
  newer analytics platforms or network upgrades without wholesale hardware
  replacement, making them flexible and scalable.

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
/ XMPP (Extensible Messaging and Presence Protocol): A communication protocol for
  message‐oriented middleware based on XML. Real‐time exchange of structured data. As
  the model is decentralized, no central server is required. XMPP provides for the
  discovery of services residing locally or across a network, and the availability
  information of these services.

== Transport Layer Protocols

/ TCP (Transmission Control Protocol): Provides reliable, ordered data delivery using
  error detection, acknowledgements, and retransmission. It is suitable for
  applications that require dependable data transfer.
/ UDP (User Datagram Protocol): A connectionless transport protocol with low
  overhead. It does not guarantee data delivery or ordering, making it suitable for
  applications where low latency is important.

== Network Support Protocols

/ IPv4: IP version four addresses are 32-bit integers which will be expressed in
  dotted decimal notation.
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

= Explain the architecture of an IoT-based smart home system with a neat diagram.

#image("assets/iot architecture.webp", width: 80%)

== Sensing Layer

This is the bottom-most layer responsible for collecting data from different sources.
This layer includes sensors and actuators that are placed in the environment to
gather information about temperature, humidity, light, sound, and other physical
parameters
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

The data processing layer of IoT architecture refers to the software and hardware
components that are responsible for collecting, analyzing, and interpreting data from
IoT devices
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

#pagebreak()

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

Two of the most impactful IoT-based smart city services are Intelligent Traffic
Management and Smart Waste Management. Both replace fixed, manual schedules with
real-time sensor feedback and automated decision-making.

== Intelligent Traffic Management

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

== Smart Waste Management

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

Connected vehicles are automobiles, trucks, or transit buses equipped with
bidirectional wireless connectivity and onboard computing that allow them to exchange
data with other vehicles, roadside infrastructure, pedestrians, and cloud platforms.
Rather than operating as isolated machines, they function as mobile edge nodes within
a broader smart city transportation network.

Through the Internet of Things (IoT), vehicles combine internal sensors, an On-Board
Unit, and cellular or short-range radios to transform raw telemetry into real-time
communication, continuous monitoring, and automated services.

== Communication: Vehicle-to-Everything (V2X)

IoT equips vehicles with standardized wireless protocols most notably Cellular V2X
(C-V2X) over 4G/5G and Dedicated Short-Range Communications (DSRC)---to share
situational awareness beyond the line of sight of onboard cameras or radar:
/ Vehicle-to-Vehicle (V2V): Vehicles broadcast basic safety messages containing their
  speed, heading, braking status, and GPS coordinates. If a car brakes suddenly ahead
  in dense fog, trailing vehicles receive an instant warning before the driver can
  see brake lights.
/ Vehicle-to-Infrastructure (V2I): Vehicles exchange data with roadside units such as
  traffic signals, toll gantries, and smart parking meters. Traffic lights can
  broadcast signal phase and timing so approaching vehicles adjust speed to hit green
  lights or avoid red-light violations.
/ Vehicle-to-Pedestrian (V2P): Vehicles detect signals from smartphones or wearables
  carried by pedestrians and cyclists, alerting drivers when a vulnerable road user
  is about to step out from behind a blind spot.
/ Vehicle-to-Network (V2N): Cellular links connect the vehicle to cloud servers for
  high-bandwidth tasks such as live traffic routing, fleet dispatch, and cloud-based
  analytics.

== Continuous Vehicle & Environmental Monitoring

Modern connected vehicles carry dozens of IoT sensors linked through internal
networks like the CAN bus, allowing real-time telemetry across three domains:

#table(
  columns: (20%, auto, auto),
  [Monitoring Domain], [IoT Data Collected], [Operational Outcome],

  [Vehicle Health & Diagnostics],
  [Engine temperature, battery state of charge, tire pressure, brake wear, and
    diagnostic trouble codes.],
  [Enables predictive maintenance alerting drivers and service centers to component
    wear before a breakdown occurs.],

  [Driver Behavior & Fleet Telemetry],
  [GPS location, idling duration, harsh braking, rapid acceleration, and fuel or
    energy consumption.],
  [Helps commercial fleet managers optimize routes, reduce fuel waste, and coach
    drivers on safer habits.],

  [Road & Weather Conditions],
  [Traction control activation, windshield wiper speed, ambient temperature, and
    suspension vibration.],
  [Crowd-sources hyper-local road hazard alerts (such as black ice, potholes, or
    hydroplaning risks) to municipal agencies and nearby cars.],
)

== Improved Vehicle Services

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
  columns: (23%, 31%, auto),
  [Application Domain], [IoT Technologies Used], [Operational Functionality],

  [Vehicle-to-Everything (V2X) Safety],
  [C-V2X, DSRC, onboard radar, LiDAR, and roadside units],
  [Enables real-time data exchange between cars, traffic signals, pedestrians and
    cloud networks to trigger collision warnings and emergency brake alerts],

  [Adaptive Traffic & Toll Management],
  [Inductive road loops, smart traffic signals, RFID/NFC transponders, and ground
    parking sensors],
  [Adjusts traffic light timing dynamically based on live congestion, guides drivers
    to open parking spaces, and automates highway tolling without stopping],

  [Commercial Fleet & Logistics Tracking],
  [GPS trackers, CAN-bus telematics, fuel sensors, and cold temperature probes],
  [Provides live route optimization, monitors driver behavior, prevents cargo
    spoilage in refrigerated trucks, and deters vehicle theft],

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

#pagebreak()

= Define Industrial IoT (IIoT) and explain its major features.

#pagebreak()
= Discuss any two applications of IIoT in industrial environments.

#pagebreak()

= Explain the role of IoT in smart grid systems.

#pagebreak()
= Describe how sensing, communication and monitoring support efficient electricity management.

#pagebreak()

= Discuss the applications of IoT in agriculture, such as crop/soil monitoring and smart irrigation.

#pagebreak()
= Explain the benefits of using IoT in agricultural management.

#pagebreak()

= Explain the architecture and working of an IoT-based healthcare monitoring system.

#pagebreak()
= Discuss the benefits and practical uses of IoT in patient monitoring.

#pagebreak()

= Describe the steps involved in designing an Arduino-based temperature monitoring system, including sensor connections.

#pagebreak()
= Write an illustrative Arduino program structure to read a sensor value and control an output device. Explain the main instructions.

#pagebreak()

= Explain how Raspberry Pi can be used as the processing unit in an IoT system.

#pagebreak()
= Describe a basic implementation workflow using Raspberry Pi and Python to collect sensor data.

#pagebreak()

= Explain the architecture of a sensor-network-based IoT system, identifying sensor nodes and the communication/networking component.

#pagebreak()
= Discuss the role of M2M communication in such a system.

#pagebreak()

= What is activity monitoring in IoT? Explain its working with a suitable system design.

#pagebreak()
= Discuss two practical applications of activity monitoring and the role of sensors in them.

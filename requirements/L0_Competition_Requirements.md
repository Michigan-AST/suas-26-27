# L0 — Competition Requirements (SUAS 2027)

**Level definition.** L0 requirements are externally imposed by the SUAS organizers (RoboNation).
They are non-negotiable. Requirements updated by the **SUAS 2027 Primer & Task Ideas** (Nov 2026)
cite `2027 Primer`. Operational, safety, regulatory, and penalty rules not yet reprinted in the
Primer are carried forward from the **SUAS 2026 Team Handbook** and marked
`[Carry-over 2026 — verify in 2027 Handbook]`.

**Theme (2027):** *"Discover the Unknown"* — A hiker is stranded after a storm and a medical
helicopter is inbound. The autonomous UAS maps the area, locates and describes the hiker, scouts
the best helicopter landing zone, and delivers supplies.

**Event:** October 1–4, 2027 · Skyway Range, Tulsa, OK.
**Key Deadlines:** Registration Dec 1 – Apr 1 · Proof of Flight Readiness Aug 1 · Pre-Competition
Deliverables Aug 11 · Proof of Pilot Competency Sep 17.

**Type key:**
- `RULE` — Mandatory. Violation prevents flight, terminates the mission, or disqualifies.
- `SCORE` — Affects points only. Legitimate to trade.
- `INFO` — Environmental or contextual fact constraining design.

See [`../docs/Open_Questions_Organizers.md`](../docs/Open_Questions_Organizers.md) for items to
confirm when the full SUAS 2027 Team Handbook is published.

---

## Eligibility and Team Composition

| ID | Type | Requirement | Source |
|---|---|---|---|
| L0-ELG-01 | RULE | The team shall comprise 75% or more full-time students (majority college or high school; middle school welcome), with at most 25% alumni, industry, academic, or government partners. | 2027 Primer p. 3–4 |
| L0-ELG-02 | RULE | The team shall enter at most one UAS vehicle design in the competition. | 2027 Primer p. 4 |
| L0-ELG-03 | RULE | The design shall be locked upon submission of the Proof of Flight Readiness Video; core capability changes are prohibited and size/weight changes shall not exceed 5%. `[Carry-over 2026 — verify in 2027 Handbook]` | 2026 §5.3.4 |
| L0-ELG-04 | RULE | A minimum of 2 operators (Safety Pilot and GCS Operator) and a maximum of 4 operators shall run the mission. No more than 8 team members may be on the flight line. *(Note: Primer p. 4 has a typo "two (3)"; Primer p. 3 & p. 15 specify 2 required operators — confirm in 2027 Handbook.)* | 2027 Primer p. 3, 15; 2026 §3.3 |
| L0-ELG-05 | RULE | One student shall be designated team lead, be conversationally fluent in English, and be the sole speaker during the mission demonstration. `[Carry-over 2026 — verify in 2027 Handbook]` | 2026 §5.1.6 |
| L0-ELG-06 | RULE | At least one team representative shall attend team orientation. `[Carry-over 2026 — verify in 2027 Handbook]` | 2026 §5.1.7 |

## Mission Readiness Documentation

*(2026 baseline: 250 pts / 20% of total score across TDR + Website. Exact 2027 point split across the 4 deliverables is TBD in the full 2027 Handbook.)*

| ID | Type | Requirement | Source |
|---|---|---|---|
| L0-DOC-01 | SCORE | The team shall submit a **6-page Technical Design Report** communicating significant engineering work, design decisions, and testing evidence. *(Reduced from 10 pages in 2026; due Aug 11, 2027.)* | 2027 Primer p. 9, 19 |
| L0-DOC-02 | SCORE | The team shall publish a **Team Website** serving as the central digital documentation repository. *(Due Aug 11, 2027.)* | 2027 Primer p. 9, 19 |
| L0-DOC-03 | RULE | The team shall submit a **Proof of Flight Readiness Video** (max 5 min, English/subtitles, YouTube/Vimeo) showcasing safety risks & mitigations, autonomous flight of 1+ miles at full loaded weight, and waypoints flown within 100 ft. Sets flight order; due Aug 1, 2027. | 2027 Primer p. 10, 19 |
| L0-DOC-04 | RULE | The team shall submit a **Proof of Pilot Competence Video** (max 3 min per Safety Pilot) showing manual takeoff > 50 ft AGL, manual flight to/from > 1000 ft away, and manual landing. Due Sep 17, 2027. | 2027 Primer p. 11, 19 |
| L0-DOC-05 | SCORE | The team shall submit a **Technical Design Display** (digital/print poster) visually presenting what was designed, why key engineering decisions were made, and performance evaluation evidence. *(New for 2027; due Aug 11, 2027.)* | 2027 Primer p. 9, 19 |
| L0-DOC-06 | SCORE | The team shall submit an **Engineering in Action** 1-page overview describing how the team creates meaningful impact beyond competition performance. *(New for 2027; due Aug 11, 2027.)* | 2027 Primer p. 9, 19 |

## Regulatory Compliance

| ID | Type | Requirement | Source |
|---|---|---|---|
| L0-REG-01 | RULE | The UAS shall be registered via FAADroneZone, the certificate presented at safety inspection and flight line, and the registration number marked externally on the aircraft. `[Carry-over 2026 — verify in 2027 Handbook]` | 2026 §5.3.3 |
| L0-REG-02 | RULE | The UAS shall comply with FAA Remote ID, broadcasting unique vehicle ID and position. `[Carry-over 2026 — verify in 2027 Handbook]` | 2026 §5.3.3 |
| L0-REG-03 | RULE | The Safety Pilot shall hold a completed FAA TRUST certificate and present it at safety inspection and the flight line. `[Carry-over 2026 — verify in 2027 Handbook]` | 2026 §5.3.3 |
| L0-REG-04 | RULE | All RF communications shall comply with FCC regulations. Judges use 462 MHz for handheld radios. `[Carry-over 2026 — verify in 2027 Handbook]` | 2026 §5.3.12 |
| L0-REG-05 | INFO | No RF spectrum management is provided. Competitors may transmit on any permitted band at any time with identical equipment; teams must prevent cross-connections to another team's autopilot. `[Carry-over 2026 — verify in 2027 Handbook]` | 2026 §5.3.12 |

## Vehicle Configuration & Design for Rapid Response (15% of Mission)

| ID | Type | Requirement | Source |
|---|---|---|---|
| L0-VEH-01 | RULE | The UAS shall be battery-electric powered; no fuels or exotic batteries permitted. `[Carry-over 2026 — verify in 2027 Handbook]` | 2026 §5.1.4, §5.3.6 |
| L0-VEH-02 | RULE | UAS flying weight shall be **35 lb or less**, **excluding the delivery object**. *(Changed in 2027: 35 lb cap no longer includes the delivery object.)* | 2027 Primer p. 7, 16 |
| L0-VEH-03 | SCORE | Maximum weight points are awarded at a UAS weight of **10 lb or less** (excluding delivery object); lighter earns more. *(Tightened in 2027 from 15 lb to 10 lb.)* | 2027 Primer p. 7, 16 |
| L0-VEH-04 | RULE | The UAS shall be heavier-than-air and free-flying with no ground tethers. `[Carry-over 2026 — verify in 2027 Handbook]` | 2026 §5.3.2 |
| L0-VEH-05 | RULE | All batteries shall be brightly colored for crash identification and removable/installable without vehicle deconstruction (not embedded). `[Carry-over 2026 — verify in 2027 Handbook]` | 2026 §5.3.6 |
| L0-VEH-06 | RULE | All permanent threaded fasteners shall be secured with safety wire, thread-locking fluid, or nylon lock nuts. `[Carry-over 2026 — verify in 2027 Handbook]` | 2026 App. B |
| L0-VEH-07 | RULE | No pieces shall depart the aircraft in flight except the intended delivery payload. FOD shall be cleared before Mission Time stops. `[Carry-over 2026 — verify in 2027 Handbook]` | 2026 §5.3.9 |
| L0-VEH-08 | RULE | Personnel shall stay clear of propeller arcs whenever motors can receive power; software disarm is insufficient (physical motor power disconnect or propeller restraint required). `[Carry-over 2026 — verify in 2027 Handbook]` | 2026 §5.3.10, App. B |
| L0-VEH-09 | RULE | The UAS shall not land to swap or recharge batteries on the Mission Clock except during a sanctioned Air Traffic or Weather Pause. `[Carry-over 2026 — verify in 2027 Handbook]` | 2026 §5.3.6, §3.1.3 |
| L0-VEH-10 | SCORE | The UAS shall collapse to fit standard luggage tiers (Personal Item, Carry-On, Check-In; smaller earns more). Scored during Pre-Flight Safety Inspection. *(2026 dims: 18×14×8, 22×14×9, 27×21×14 in — verify in 2027 Handbook.)* | 2027 Primer p. 16; 2026 §3.4.2 |
| L0-VEH-11 | SCORE | The UAS shall be unpacked from collapsed state to flight-ready within **3 minutes**, **without tools**, to qualify for Size Points. *(Changed in 2027: tool-free < 3 min is now required for size points.)* | 2027 Primer p. 7, 16 |
| L0-VEH-12 | SCORE | **MERGED INTO L0-VEH-11 (2027):** Tool-free unpacking is now mandatory for Size Points rather than a separate +25 pt bonus. | 2027 Primer p. 7, 16 |
| L0-VEH-13 | SCORE | Every individually packaged battery onboard shall be **≤ 100 Wh** capacity. | 2027 Primer p. 16 |

## Safety and Failsafes

| ID | Type | Requirement | Source |
|---|---|---|---|
| L0-SAF-01 | RULE | Autonomous Return-to-Home / Return-to-Land (RTL), independently activatable by both Safety Pilot and GCS Operator. `[Carry-over 2026 — verify in 2027 Handbook]` | 2026 §5.3.8, App. B |
| L0-SAF-02 | RULE | Autonomous Flight Termination System (FTS), independently activatable by both Safety Pilot and GCS Operator. **Fixed-wing configuration:** throttle closed, full up elevator, full right rudder, full aileron, full flaps down. `[Carry-over 2026 — verify in 2027 Handbook]` | 2026 §5.3.8, App. B |
| L0-SAF-03 | RULE | Automatic RTL after **15 seconds** of communications loss. `[Carry-over 2026 — verify in 2027 Handbook]` | 2026 App. B |
| L0-SAF-04 | RULE | Automatic Flight Termination after **90 seconds** of communications loss. `[Carry-over 2026 — verify in 2027 Handbook]` | 2026 App. B |
| L0-SAF-05 | RULE | Manual Safety Pilot takeoff and immediate manual override permitted at any time. `[Carry-over 2026 — verify in 2027 Handbook]` | 2026 §5.3.1 |
| L0-SAF-06 | RULE | All safety-critical functions (RTL, FTS, manual piloting, autopilot commanding, delivery release inhibit) shall operate strictly on onsite systems under the team's full control with **zero dependency on public internet or cloud services**. `[Carry-over 2026 — verify in 2027 Handbook]` | 2026 §5.3.5, App. B |
| L0-SAF-07 | RULE | The UAS shall pass an onsite Pre-Flight Safety Inspection before Mission Demonstration; failure bars flight. | 2027 Primer p. 12 |
| L0-SAF-08 | RULE | Battery specs, MSDS, disposal procedures, LiPo-safe bags, daily inspections, and attended charging required. `[Carry-over 2026 — verify in 2027 Handbook]` | 2026 §5.2.2 |
| L0-SAF-09 | RULE | Team shall have PPE, checklists, radios, first aid kit, and fire extinguisher on site. `[Carry-over 2026 — verify in 2027 Handbook]` | 2026 §5.2 |
| L0-SAF-10 | RULE | Team shall be prepared to rapidly secure equipment against sudden wind and rain. `[Carry-over 2026 — verify in 2027 Handbook]` | 2026 §5.1.12 |
| L0-SAF-11 | RULE | **Obstacle Avoidance:** Up to two UAS operate simultaneously in the airspace; teams must avoid other teams' UAS and coordinate via judges. | 2027 Primer p. 13 |
| L0-SAF-12 | RULE | The UAS shall operate autonomously while retaining manual Safety Pilot override at any time. | 2027 Primer p. 14; 2026 §5.3.1 |

## Flight Performance & Airspace

| ID | Type | Requirement | Source |
|---|---|---|---|
| L0-FLT-01 | RULE | Waypoints shall be flown with a maximum error of **100 ft**, configured in the autopilot. | 2027 Primer p. 10; 2026 §3.0.1 |
| L0-FLT-02 | RULE | Ground station shall display a waypoint threshold configured to **< 50 ft**. `[Carry-over 2026 — verify in 2027 Handbook]` | 2026 App. B |
| L0-FLT-03 | RULE | Turn radius ≤ 150 ft while staying inside the Flight Boundary. `[Carry-over 2026 — verify in 2027 Handbook]` | 2026 §3.0.1 |
| L0-FLT-04 | RULE | Climb and descent angle capability ≥ 20 degrees. `[Carry-over 2026 — verify in 2027 Handbook]` | 2026 §3.0.1 |
| L0-FLT-05 | RULE | Remain above **150 ft AGL** when more than 500 ft from the runway. `[Carry-over 2026 — verify in 2027 Handbook]` | 2026 §3.0.1 |
| L0-FLT-06 | RULE | Remain inside the Flight Boundary polygon and within **[150 ft AGL, 400 ft AGL]** (descent < 150 ft only for takeoff/landing on assigned runway). Breach terminates mission. `[Carry-over 2026 — verify in 2027 Handbook]` | 2026 §3.0.4 |
| L0-FLT-07 | RULE | Take off and land within the assigned runway (2026: Runway 1 = 40×500 ft paved HTOL/VTOL; Runway 2 = 40×40 ft VTOL-only). **Verify 2027 HTOL runway assignment rules.** `[Carry-over 2026 — verify in 2027 Handbook]` | 2026 §3.0.1–3.0.2 |
| L0-FLT-08 | RULE | Operate in airfield winds and ambient temperatures up to **110 °F (43.3 °C)**. `[Carry-over 2026 — verify in 2027 Handbook]` | 2026 §5.3.11 |
| L0-FLT-09 | INFO | Average autumn wind speed in Tulsa is ~14 mph (~6.3 m/s). No flights in precipitation; fog allowed with ≥ 3 mi visibility. `[Carry-over 2026 — verify in 2027 Handbook]` | 2026 §5.3.11 |
| L0-FLT-10 | INFO | Terrain elevation at Skyway Range varies from **633 to 748 ft MSL** (115 ft swing; runway ~690 ft MSL); trees reach ~100 ft AGL; magnetic deviation ~2° W. `[Carry-over 2026 — verify in 2027 Handbook]` | 2026 §3.0.3 |
| L0-FLT-11 | INFO | Flight Boundary is a GPS polygon; Search Boundary is approximately **10 acres**. | 2027 Primer p. 17; 2026 §3.0.4–3.0.5 |

## Mission Conduct and Timeline

| ID | Type | Requirement | Source |
|---|---|---|---|
| L0-MSN-01 | RULE | Set up and complete the mission within the **45-minute Mission Clock**; no setup/power-on before the clock starts. | 2027 Primer p. 14, 17; 2026 §3.1.1 |
| L0-MSN-02 | RULE | Mission Time stops once runway is cleared, airspace relinquished, and all deliverables (map + JSON) submitted via USB. `[Carry-over 2026 — verify in 2027 Handbook]` | 2027 Primer p. 17; 2026 §3.1.1 |
| L0-MSN-03 | RULE | Remove all equipment from the flight line tent within 10 minutes of teardown time. `[Carry-over 2026 — verify in 2027 Handbook]` | 2026 §3.1.2 |
| L0-MSN-04 | RULE | All intended waypoint laps shall be flown before entering the Search Boundary; at least 1 lap required before Search/Delivery. `[Carry-over 2026 — verify in 2027 Handbook]` | 2026 §3.0.9 |
| L0-MSN-05 | INFO | **Two to three lap versions** are provided at Check-In; the judge selects the active version at the start of the mission. *(Updated in 2027 from 2 flight lines to 2–3 lap versions.)* | 2027 Primer p. 14 |

## Task 1: Flight Endurance (25% of Mission)

| ID | Type | Requirement | Source |
|---|---|---|---|
| L0-END-01 | SCORE | At least one successful takeoff (> 150 ft AGL) and undamaged landing earns baseline points. `[Carry-over 2026 — verify in 2027 Handbook]` | 2027 Primer p. 14; 2026 §3.2.1 |
| L0-END-02 | SCORE | **Fully autonomous takeoffs and fully autonomous landings earn points separately** (single command initiates each action). *(Changed in 2027: unbundled.)* | 2027 Primer p. 7, 14 |
| L0-END-03 | SCORE | Up to **10 autonomous waypoint laps** (~2 miles each); **every lap counts more** (points ramp up faster than 2026's $N^2$ curve; exact formula TBD in 2027 Handbook). | 2027 Primer p. 7, 14 |
| L0-END-04 | RULE | Each waypoint lap (~2 miles) shall be flown autonomously passing within 100 ft of each waypoint. | 2027 Primer p. 10, 14 |
| L0-END-05 | RULE | Laps flown in order with no intermediate manual takeover (manual override outside takeoff/landing forces returning to the start of the current lap). Entering the Search Boundary locks the lap count. | 2027 Primer p. 14; 2026 §3.2.2 |

## Task 2: Efficient Operators (15% of Mission)

| ID | Type | Requirement | Source |
|---|---|---|---|
| L0-OPR-01 | SCORE | Minimize number of operators (2–4 allowed; **2 operators = full 15%**, 4 = 0%). *(Rebalanced in 2027 from 20% to 15%.)* | 2027 Primer p. 15 |
| L0-OPR-02 | RULE | Safety Pilot and GCS Operator are strictly barred from performing any other task while the UAS is in flight. Violation terminates the mission. | 2027 Primer p. 15 |
| L0-OPR-03 | RULE | Non-operator team members shall stand aside and not communicate with or assist operators during Mission Time (may help with teardown). `[Carry-over 2026 — verify in 2027 Handbook]` | 2026 §3.3 |

## Task 3: Design for Rapid Response (15% of Mission)

Covered by `L0-VEH-02`, `L0-VEH-03`, and `L0-VEH-10` through `L0-VEH-13` (rebalanced from 20% to 15% in 2027).

## Task 4: Area Reconnaissance (30% of Mission — Largest Task)

| ID | Type | Requirement | Source |
|---|---|---|---|
| L0-MAP-01 | RULE | The team shall submit an **imagery map AND a JSON report** of the Search Boundary via USB drive within the 45-minute Mission Clock. *(Updated in 2027 to require JSON report alongside map.)* | 2027 Primer p. 17 |
| L0-MAP-02 | RULE | Map file shall be `.png` or `.jpeg` with team name in filename; JSON report shall conform to the 2027 Handbook schema. | 2027 Primer p. 17; 2026 §3.5.1 |
| L0-MAP-03 | SCORE | Area Reconnaissance accounts for **30% of mission score** (doubled from 2026's 15%), combining orthomosaic quality (coverage, projection, stitching), hiker localization & description, and helicopter LZ selection. | 2027 Primer p. 7, 17 |
| L0-MAP-04 | RULE | Imagery map shall cover the ~10-acre Search Boundary at higher resolution and larger area than a single photograph. | 2027 Primer p. 17; 2026 §3.5 |
| L0-MAP-05 | RULE | Ground-based imaging sensors shall not replace the airborne imaging payload. `[Carry-over 2026 — verify in 2027 Handbook]` | 2026 §5.3.5 |
| L0-MAP-06 | SCORE | **NEW (2027):** Locate the stranded hiker (mannequin) and describe its **shirt color, pants color, and the color of a nearby suitcase** in the JSON report. | 2027 Primer p. 17 |
| L0-MAP-07 | SCORE | **NEW (2027):** Scout and report a **landing zone (LZ) for the inbound medical helicopter**; the best zone is the **valid zone closest to the hiker**. | 2027 Primer p. 17 |

## Task 5: Supply Delivery (15% of Mission)

| ID | Type | Requirement | Source |
|---|---|---|---|
| L0-SDD-01 | RULE | The UAS shall carry and air-drop **one delivery object** to the stranded hiker found in Area Reconnaissance (no landing to reload). *(Changed in 2027 from 2 objects to 1.)* | 2027 Primer p. 7, 18 |
| L0-SDD-02 | INFO | The delivery object is **not disclosed until the mission**, weighs **up to 3 lb**, and **fits within 11 × 9 × 4 in**. *(Replaces 2026 water bottle + strobing beacon.)* | 2027 Primer p. 7, 18 |
| L0-SDD-03 | RULE | Delivery payload shall accommodate the undisclosed ≤ 3 lb object within 11 × 9 × 4 in plus carrier/retardant (verify total separable weight cap in 2027 Handbook). | 2027 Primer p. 18 |
| L0-SDD-04 | RULE | Delivery payload shall contain no means of sustaining flight (no propulsion, propellers, jets, or lighter-than-air elements). `[Carry-over 2026 — verify in 2027 Handbook]` | 2026 §3.6.1 |
| L0-SDD-05 | RULE | Payload shall be delivered with a **retardant mechanism** (freefall delivery does not count). | 2027 Primer p. 18 |
| L0-SDD-06 | RULE | Payload shall land undamaged, be safe for humans in the drop area, and be safe to handle. | 2027 Primer p. 18; 2026 §3.6.1 |
| L0-SDD-07 | RULE | Judge must be able to separate the object from the carrier safely without tools or instructions. `[Carry-over 2026 — verify in 2027 Handbook]` | 2026 §3.6.1 |
| L0-SDD-08 | RULE | The UAS shall remain **≥ 150 ft AGL** throughout payload delivery. | 2027 Primer p. 18 |
| L0-SDD-09 | RULE | Complete at least one full waypoint lap prior to delivery. `[Carry-over 2026 — verify in 2027 Handbook]` | 2026 §3.6, §3.6.3 |
| L0-SDD-10 | RULE | Deliver the supply payload specifically to the **stranded hiker (mannequin)** located during Area Reconnaissance. *(2026 tent + beacon target removed.)* | 2027 Primer p. 18 |
| L0-SDD-11 | SCORE | Supply Delivery is **15% of mission score**; payload must survive undamaged with a **target accuracy of 50 ft (15.2 m)** from the hiker. | 2027 Primer p. 18 |
| L0-SDD-12 | INFO | Judges may be present inside the Search Boundary; ground may be marked around the 50 ft radius. `[Carry-over 2026 — verify in 2027 Handbook]` | 2026 §3.6 |

## Ground Control Station

| ID | Type | Requirement | Source |
|---|---|---|---|
| L0-GCS-01 | RULE | Always-viewable judge display showing a map with flight boundaries, UAS position, and competition elements; team may not fly without it. `[Carry-over 2026 — verify in 2027 Handbook]` | 2026 §3.0.6 |
| L0-GCS-02 | RULE | Display shall show UAS position, ground speed in **knots**, and altitude in **feet AGL**. `[Carry-over 2026 — verify in 2027 Handbook]` | 2026 §3.0.6, App. B |
| L0-GCS-03 | RULE | Continuous uninterrupted judge view of the display throughout the mission; loss prevents takeoff or forces landing. `[Carry-over 2026 — verify in 2027 Handbook]` | 2026 §3.0.6, §3.0.8 |
| L0-GCS-04 | RULE | No ground antenna masts or structures taller than **15 ft**. `[Carry-over 2026 — verify in 2027 Handbook]` | 2026 §5.3.5 |

## Penalties `[Carry-over 2026 — verify exact rates in 2027 Handbook]`

| ID | Type | Requirement | Source |
|---|---|---|---|
| L0-PEN-01 | RULE | Overtime penalized at **0.5% of mission points per second** over 45 min (unbounded). | 2026 §3.8.1 |
| L0-PEN-02 | RULE | Each item departing the aircraft unintentionally incurs a **10% penalty**. | 2026 §3.8.2 |
| L0-PEN-03 | RULE | Each crash or offending collision incurs a **50% penalty**. | 2026 §3.8.3 |
| L0-PEN-04 | RULE | Unsafe operation infraction (including failure to execute judge manual-override / FTS command) incurs a **50% penalty**. | 2026 §3.8.4 |
| L0-PEN-05 | RULE | Safety-critical Flight Boundary breach triggers commanded mission termination / RTL. | 2026 §3.8.5 |
| L0-PEN-06 | RULE | Any manual takeover outside takeoff/landing requires returning to the start of the current waypoint lap. | 2027 Primer p. 14; 2026 §3.8.6 |

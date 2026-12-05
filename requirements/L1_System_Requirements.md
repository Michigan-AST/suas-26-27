# L1 — System Requirements (Fixed-Wing HTOL, SUAS 2027)

**Level definition.** L1 requirements define what the complete aircraft + GCS system must achieve,
derived from [`L0_Competition_Requirements.md`](L0_Competition_Requirements.md) and the fixed-wing
mission-clock and energy analyses below (expanded in [`../docs/architecture/Budgets.md`](../docs/architecture/Budgets.md)).

**Configuration:** **Conventional Single-Propeller Fixed-Wing Aircraft (HTOL)** — NACA 4412 wing,
ribbed fuselage with toolless V-bar spring-button wing/tail joints, single elevator tail, belly
payload bay, fixed downward nadir camera, PX4 v1.17.0 flight controller + onboard companion SBC.

**Permanent ID Policy:** IDs from the archived 2026 Tailsitter baseline are never renumbered;
VTOL-only items (e.g., `MAST-L1-10`) are marked **`SUPERSEDED`**.

---

## Appendix A — Mission Clock Budget (Fixed-Wing HTOL)

The 45-minute Mission Clock (2700 s) includes setup and deliverable export. Waypoint laps must finish
before entering the Search Boundary, while **orthomosaic stitching runs concurrently in the
background** after the survey pass completes.

| Phase | Allocation | Basis |
|---|---|---|
| Unpack, toolless assembly, load unknown payload + mass entry, power/GNSS/GCS boot, preflight, arm | **420 s** | ≤ 180 s mandatory toolless unpack (`L0-VEH-11`) + 240 s boot, route select (2–3 versions), payload load & checks |
| Autonomous runway takeoff & climb to ≥ 150 ft AGL | **45 s** | Fixed-wing rolling takeoff + climbout to 50 m AGL |
| **10 waypoint laps (20 mi / 32.19 km)** | **1350 s** | Avg groundspeed **23.8 m/s** (~25 m/s cruise target covers turns & headwind legs) |
| **Area Recon Survey** (~10-acre Search Boundary) | **150 s** | 5 passes @ 18 m/s + 40 m level-wing lead-ins (`SUB-PER`); auto-spawns background mapper at end |
| **Hiker Recon (colors + LZ + JSON) + 1 Upwind Drop Pass** | **240 s** | Raw-frame CV + LZ selection (< 30 s during loiter/positioning) + 1 stabilized slow upwind pass (allows 1 go-around if release inhibited) |
| Return, fixed-wing landing approach, flare, touchdown, disarm | **90 s** | 350 m / 25 m (~4.1°) glideslope + rollout |
| Clear runway, relinquish airspace, export map + JSON to USB, verify, submit | **180 s** | Background map finishes before or within 60 s of touchdown (`L0-MSN-02`) |
| **Total** | **2475 s** | **225 s (3.75 min) schedule margin** against 2700 s clock (improved from 60 s VTOL margin because only 1 payload drop & no hover transitions!) |

## Appendix B — Fixed-Wing Energy Budget

Removing VTOL hover propulsion (previously 1166 W) dramatically cuts energy demand and battery mass.
Below shows **both** our **Target 10 lb (4.54 kg empty + 1.36 kg max 3 lb payload = 5.90 kg loaded)**
design point and a conservative **15 lb loaded (6.80 kg)** sensitivity check (see [`../docs/architecture/Budgets.md`](../docs/architecture/Budgets.md)
for full sensitivity across 10–35 lb):

- Assuming 5.90 kg loaded MTOW (10 lb aircraft + 3 lb payload), $S = 0.45\text{ m}^2$, $AR = 7$,
  $C_{D0} = 0.028$ (clean single-prop fixed-wing — no exposed quad rotors/booms), $e = 0.85$,
  $\eta_{\text{prop}} = 0.72$, $\eta_{\text{motor/ESC}} = 0.85$:
  - At **25 m/s cruise**: $C_L = 0.336$, $C_D = 0.034$, Drag = $5.9\text{ N}$, shaft power $148\text{ W}$, **electrical cruise power ≈ 242 W** (conservatively budget **300 W** to absorb drag growth / heavier build; note Hardware's PDR Slide 18 static bench point is 334 W at 55% throttle for a conservative 35 lb drag estimate).

| Phase | Power | Duration | Energy |
|---|---|---|---|
| Takeoff & initial climb (20° climbout) | 850 W | 30 s | 7 Wh |
| Cruise — 10 waypoint laps (25 m/s) | 300 W | 1350 s | 113 Wh |
| Cruise — Area Recon survey & upwind drop pass (15–18 m/s) | 220 W | 480 s | 29 Wh |
| Avionics, SBC, camera, radios, servos | 40 W | 2100 s | 23 Wh |
| **Mission total** | | | **172 Wh** |
| 20% reserve at touchdown | | | 35 Wh |
| **Required usable energy** | | | **207 Wh** |

At 90% usable depth of discharge, installed capacity needs **≥ 230 Wh** — cleanly met by **three
sub-100 Wh packs (~80–95 Wh each = 240–285 Wh installed)** at **~1.3–1.5 kg total battery mass**
(down from 1.83 kg / 4 packs for VTOL!).

---

## Mass, Volume, and Transport

### MAST-L1-01 — Aircraft weight (excluding delivery object)
**Requirement.** System flying weight, **excluding the competition delivery object**, shall target
**10.0 lb (4.54 kg) or less** to earn full 2027 weight points, and shall under no circumstances
exceed the hard cap of **35.0 lb (15.88 kg)** (excluding delivery object).
**Parents.** L0-VEH-02, L0-VEH-03

### MAST-L1-02 — Stowed volume
**Requirement.** The system shall collapse to fit within the Carry-On luggage envelope
(**22 × 14 × 9 in / 559 × 356 × 229 mm**; stretch goal Personal Item 18 × 14 × 8 in), including
all ground support equipment required for assembly.
**Parents.** L0-VEH-10

### MAST-L1-03 — Tool-free assembly time and crew
**Requirement.** The system shall be unpacked and assembled from its collapsed transport state to
flight-ready (motors and control surfaces operating) in **180 s or less**, **using hands only with
zero tools**, by **no more than 2 operators** (mandatory for Size Points in SUAS 2027).
**Parents.** L0-VEH-11, L0-OPR-01

---

## Flight Performance

### MAST-L1-04 — Cruise speed
**Requirement.** The aircraft shall sustain a true airspeed of **22–25 m/s** (target 25 m/s / 48.6 kt)
in cruise configuration at maximum loaded weight (including a 3 lb delivery object), at field
density altitude up to **110 °F (43.3 °C)** ambient.
**Parents.** L0-END-03, L0-END-04, L0-MSN-01

### MAST-L1-05 — Range and energy reserve
**Requirement.** The aircraft shall complete 32.19 km (20 mi) of waypoint laps, plus the ~10-acre
Area Reconnaissance survey, plus reconnaissance loiter/repositioning and one upwind supply delivery
pass, plus takeoff and landing, on a single battery load with **≥ 20% usable energy remaining** at
touchdown.
**Parents.** L0-END-03, L0-VEH-09, L0-MAP-01, L0-SDD-01

### MAST-L1-06 — Sustained turn capability & stall margin
**Requirement.** The aircraft shall sustain a level turn of **45.7 m (150 ft)** radius at cruise
speed (at 25 m/s: 54.3° bank, 1.72 g load factor) while retaining a **≥ 1.3× stall speed margin**
at that load factor, and shall fly slow upwind drop/survey passes safely at 14–18 m/s.
**Parents.** L0-FLT-03, L0-SDD-11

### MAST-L1-07 — Climb and descent angle
**Requirement.** The aircraft shall achieve climb and descent angles of at least **20 degrees**.
**Parents.** L0-FLT-04

### MAST-L1-08 — Terrain-aware altitude envelope
**Requirement.** The aircraft shall operate within **150 to 400 ft AGL** throughout the mission
(descending < 150 ft only on its assigned runway for takeoff/landing), computing AGL against a
Digital Elevation Model (DEM) covering Tulsa's **633–748 ft MSL** terrain variation rather than
runway elevation alone.
**Parents.** L0-FLT-05, L0-FLT-06, L0-FLT-10

### MAST-L1-09 — HTOL runway takeoff and landing
**Requirement.** The aircraft shall take off and land horizontally on a **40 × 500 ft (12.2 × 152.4 m)**
paved runway (Runway 1), both autonomously (single-command takeoff and single-command landing,
scored separately in 2027) and manually via Safety Pilot.
**Parents.** L0-FLT-07, L0-END-01, L0-END-02

### MAST-L1-10 — ~~VTOL Transition~~ **[SUPERSEDED]**
**Status.** **SUPERSEDED** — Retired when transitioning from Tailsitter VTOL to conventional
fixed-wing (HTOL). Retained as an ID placeholder per permanent-ID policy.

### MAST-L1-11 — Wind envelope (Fixed-Wing)
**Requirement.** The aircraft shall complete rolling takeoff, cruise, survey, slow upwind payload
drop, and crosswind runway landing in sustained winds of **6.3 m/s (14 mph)** with gusts to
**9.8 m/s (22 mph)**, and remain controllable for safe recovery in sustained winds to **8.5 m/s (19 mph)**.
**Parents.** L0-FLT-08, L0-FLT-09

### MAST-L1-12 — Thermal envelope
**Requirement.** Airframe structures (no load-bearing PLA), propulsion, batteries, onboard compute,
and GCS shall operate at full performance in ambient temperatures up to **43.3 °C (110 °F)** in
direct sunlight without structural softening, thermal shutdown, or compute throttling.
**Parents.** L0-FLT-08

---

## Autonomy, Reconnaissance, and Delivery

### MAST-L1-13 — Mission autonomy
**Requirement.** The system shall autonomously execute takeoff, waypoint laps, Area Reconnaissance
(survey, orthomosaic, hiker location/description, helicopter LZ selection, JSON generation),
ballistic supply delivery, return, and landing with no operator input beyond one autonomous takeoff
command and one autonomous landing command.
**Parents.** L0-END-02, L0-END-05, L0-OPR-02, L0-PEN-06

### MAST-L1-14 — Two-operator operation
**Requirement.** The system shall be operated end-to-end by exactly **2 operators** (Safety Pilot
and GCS Operator), neither of whom performs any task other than manual override standby and
autopilot supervision while airborne.
**Parents.** L0-OPR-01, L0-OPR-02

### MAST-L1-15 — Navigation accuracy
**Requirement.** The aircraft shall pass within **30.5 m (100 ft)** of every commanded waypoint,
with autopilot/GCS waypoint acceptance radius displayed **< 15.2 m (50 ft)**, and maintain
horizontal cross-track error **≤ 5.0 m** in steady flight.
**Parents.** L0-FLT-01, L0-FLT-02

### MAST-L1-16 — Failsafe behavior
**Requirement.** Both Safety Pilot and GCS Operator shall independently trigger RTL and fixed-wing
Flight Termination (`L0-SAF-02`). Automatic RTL shall trigger at **15 s** comms loss and automatic
Flight Termination at **90 s** comms loss, executing 100% onboard/onsite with zero cloud/internet
dependency.
**Parents.** L0-SAF-01, L0-SAF-02, L0-SAF-03, L0-SAF-04, L0-SAF-06

### MAST-L1-17 — Fixed-wing supply delivery accuracy
**Requirement.** The system shall air-drop **one undisclosed delivery object (≤ 3 lb, ≤ 11 × 9 × 4 in)**
with a passive retardant mechanism from **≥ 150 ft (45.7 m) AGL** to land undamaged within
**50 ft (15.2 m)** of the stranded hiker (design target **≤ 12.0 m CEP** via upwind slow pass and
live wind-compensated ballistic release).
**Parents.** L0-SDD-01, L0-SDD-02, L0-SDD-05, L0-SDD-08, L0-SDD-11

### MAST-L1-18 — Communications availability
**Requirement.** Maintain continuous bidirectional C2/telemetry connectivity across the Flight
Boundary (no single outage > 5.0 s) despite uncoordinated competitor interference, with separate
frequency bands for telemetry vs. RC safety radio and ground equipment ≤ 15 ft high.
**Parents.** L0-SAF-03, L0-REG-04, L0-REG-05, L0-GCS-04

### MAST-L1-19 — Stranded hiker detection, description & helicopter LZ scouting
**Requirement.** From ≥ 45.7 m (150 ft) AGL over the ~10-acre Search Boundary, the system shall
autonomously: (1) detect and geolocate the stranded hiker (mannequin) within **≤ 5.0 m**, (2)
classify the hiker's **shirt color, pants color, and nearby suitcase color**, and (3) identify the
**valid medical helicopter landing zone (LZ) closest to the hiker**.
**Parents.** L0-MAP-03, L0-MAP-06, L0-MAP-07, L0-SDD-10

### MAST-L1-20 — Area reconnaissance map & JSON export
**Requirement.** The system shall autonomously generate a georeferenced orthomosaic of the Search
Boundary (≤ 2.0 cm/px target GSD) and a schema-compliant **JSON reconnaissance report** (hiker GPS,
shirt/pants/suitcase colors, selected helicopter LZ), exporting both to a judge-supplied USB drive
with read-back verification before the 45-minute Mission Clock expires.
**Parents.** L0-MAP-01, L0-MAP-02, L0-MAP-03, L0-MAP-04, L1-14

---

## Safety, Integrity, and Compliance

### MAST-L1-21 — Sub-100 Wh battery packaging architecture
**Requirement.** Provide ≥ 240 Wh installed capacity (sized to finalized fixed-wing mass) using
individually packaged commercial lithium batteries each **≤ 100 Wh**, brightly colored, and
removable/installable without structural disassembly or tools.
**Parents.** L0-VEH-05, L0-VEH-13, L1-05

### MAST-L1-22 — Structural integrity
**Requirement.** Airframe shall withstand a **1.72 g** limit flight load (2.58 g ultimate, FoS 1.5)
plus fixed-wing runway landing impact loads without permanent deformation.
**Parents.** L0-VEH-07, L0-PEN-02, L0-PEN-03

### MAST-L1-23 — Zero unintended part departure
**Requirement.** No component other than the intended delivery payload shall depart in flight;
permanent fasteners shall use threadlock/locknuts/safety wire and field joints shall use positive
visual-verify locks.
**Parents.** L0-VEH-06, L0-VEH-07, L0-PEN-02

### MAST-L1-24 — Propeller safety interlock
**Requirement.** Provide a physical motor power disconnect (or mechanical prop restraint) engageable
from outside the propeller arc, independent of software disarm.
**Parents.** L0-VEH-08

### MAST-L1-25 — Traffic deconfliction
**Requirement.** Maintain separation from a second simultaneous UAS and display aircraft position
and intent at the GCS for judge-relayed coordination.
**Parents.** L0-SAF-11, L0-PEN-03

### MAST-L1-26 — Regulatory marking and Remote ID
**Requirement.** Display external FAA registration markings and broadcast FAA Remote ID.
**Parents.** L0-REG-01, L0-REG-02

### MAST-L1-27 — Configuration control
**Requirement.** Freeze system configuration at Proof of Flight Readiness Video submission (Aug 1,
2027); track size/weight changes against the 5% cap and archive exact software build + JSON config
for every flight.
**Parents.** L0-ELG-03

### MAST-L1-28 — Onsite independence
**Requirement.** All safety-critical functions (RTL, FTS, manual piloting, autopilot commanding,
geofencing, delivery release inhibit) and all mission processing shall execute strictly onboard or
on onsite team hardware with zero public internet or cloud dependency.
**Parents.** L0-SAF-06

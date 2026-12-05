# MAST System Budgets (Fixed-Wing HTOL — SUAS 2027)

Living quantitative budgets for PDR → CDR → TDR tracking. Every `[Est.]` value must be replaced
with measured hardware weights/bench data as CAD and prototypes mature.

---

## 1. Mass Budget (2027 Target: ≤ 10.0 lb Dry / Hard Cap: ≤ 35.0 lb Dry)

> **SUAS 2027 rule change (`L0-VEH-02`, `L0-VEH-03`):** Both the **10 lb full-points threshold**
> and the **35 lb hard cap** **exclude the competition delivery object** (which can weigh up to
> 3.0 lb / 1.36 kg). Carrier/bay hardware and all batteries *count* toward dry aircraft weight.

| Subsystem | Target Allocation (g) | Target (lb) | Basis / Notes | Measured (g) |
|---|---:|---:|---|---:|
| Airframe & Structures (wing, fuselage, tail, gear, V-bar joints) | 1,700 | 3.75 | Ribbed fuselage, spruce-spar NACA 4412 wing, non-PLA blocks | `[TBD — CAD]` |
| Batteries (3× ~80–95 Wh packs, each < 100 Wh) | 1,400 | 3.09 | ~250–280 Wh @ ≥ 180 Wh/kg (`SUB-PWR`) | `[TBD]` |
| Propulsion (single motor, ESC, 2-blade prop, mount, wiring) | 600 | 1.32 | Right-sized to 10–13 lb loaded MTOW (vs. heavier 35 lb bench motor) | `[TBD]` |
| Avionics, SBC, Camera & Comms | 490 | 1.08 | Pixhawk (~80 g) + RPi 5 w/ cooler & AI HAT+ (~95 g) + 12 MP nadir cam (~75 g) + GPS/pitot/RemoteID/OpenHD/RC/BEC (~240 g) | `[TBD]` |
| Payload Bay, Latch, Universal Carrier & Decelerator | 350 | 0.77 | Excludes competition delivery object (`MAST-L2-PLD-03`) | `[TBD]` |
| **Total Dry Aircraft (Scored Weight)** | **4,540 g** | **10.00 lb** | **Meets 2027 ≤ 10 lb full-points target (0% margin — track weekly!)** | `[TBD]` |
| Competition Delivery Object (Undisclosed, Excluded from Cap) | ≤ 1,361 g | ≤ 3.00 lb | Max 2027 object weight (`L0-SDD-02`) | N/A |
| **Maximum Loaded Takeoff Weight (MTOW)** | **5,901 g** | **13.00 lb** | Drives wing sizing, stall speed, climb power, and CG checks | `[TBD]` |

*Note on compute weight trade:* Choosing **Jetson Orin Nano DevKit** (~200 g) over **RPi 5 + AI HAT+** (~95 g) adds ~105 g (~0.23 lb) plus extra cooling/BEC mass.

---

## 2. Fixed-Wing Power & Energy Budget

Baseline assumes **5.90 kg loaded MTOW** ($S = 0.45\text{ m}^2$, $AR = 7$, $C_{D0} = 0.028$, $e = 0.85$,
$\eta_{\text{prop}} = 0.72$, $\eta_{\text{elec}} = 0.85$), giving ~242 W nominal cruise at 25 m/s
(budgeted conservatively at **300 W** to cover real-world drag or weight growth up to ~15 lb):

| Phase | Power (W) | Duration (s) | Energy (Wh) | Notes |
|---|---:|---:|---:|---|
| Rolling takeoff & climbout (20° climb) | 850 | 30 | 7.1 | Short Runway 1 takeoff |
| 10 Waypoint Laps (32.19 km @ ~25 m/s) | 300 | 1,350 | 112.5 | Conservative cruise power |
| Area Recon survey (18 m/s) + recon loiter + upwind drop (14 m/s) | 220 | 480 | 29.3 | Lower drag at slower speeds |
| Avionics, SBC, camera, radios, servos | 40 | 2,100 | 23.3 | Peak ≤ 50 W rail cap |
| **Mission Total** | | **1,860 s air** | **172.2 Wh** | |
| **20% Reserve at Touchdown (`MAST-L1-05`)** | | | **34.4 Wh** | |
| **Required Usable Energy** | | | **206.6 Wh** | |
| **Installed Capacity (90% usable DoD)** | | | **≥ 230 Wh** | **3× 80–95 Wh packs = 240–285 Wh (each < 100 Wh)** |

*Sensitivity check (heavier build):* If dry weight grows toward **18–20 lb** (~350–400 W cruise),
mission energy rises to ~215–240 Wh (+ 20% reserve = 258–288 Wh usable → **4× 85–95 Wh packs**).

---

## 3. Mission Clock Budget (45-Minute Limit = 2,700 s)

| Phase | Allocation (s) | Min | Notes |
|---|---:|---:|---|
| Unpack (≤ 180 s tool-free), weigh/load payload, boot, GNSS, lap select (2–3 versions), preflight, arm | 420 | 7.0 | Nothing may power on before clock starts (`L0-MSN-01`) |
| Autonomous Runway 1 takeoff & climb to ≥ 150 ft AGL | 45 | 0.75 | Separate autonomous takeoff points in 2027 |
| 10 Waypoint Laps (~20 mi / 32.19 km @ 23.8 m/s avg groundspeed) | 1,350 | 22.5 | 25 m Search Boundary exclusion buffer |
| Area Reconnaissance Survey (5 passes @ 18 m/s + 40 m lead-ins) | 150 | 2.5 | Auto-spawns background mapper at end |
| Hiker Recon (< 30 s) + 1 Upwind Drop Pass (w/ 1 go-around buffer) | 240 | 4.0 | Background orthomosaic builds in parallel |
| Return, autonomous glideslope landing, flare, touchdown, disarm | 90 | 1.5 | Separate autonomous landing points in 2027 |
| Clear runway, relinquish airspace, export map + JSON to USB, verify, submit | 180 | 3.0 | Map finishes ≤ 60 s post-landing; USB ≤ 30 s |
| **Total Allocated** | **2,475 s** | **41.25 min** | **225 s (3.75 min) unallocated margin** |

---

## 4. Target Geolocation Error Budget (Requirement: ≤ 5.0 m)

At 45.7 m (150 ft) AGL, 18 m/s survey speed, 12 MP / 6 mm fixed nadir camera (1.18 cm/px):

| Error Source | Magnitude | Ground Error (m) |
|---|---|---:|
| Aircraft GNSS horizontal accuracy | ±1.5 m | 1.50 |
| DEM terrain elevation uncertainty | ±1.5 m | 1.50 |
| Attitude knowledge (pitch/roll) | ±1.0° (`45.7 * tan 1°`) | 0.80 |
| Camera-to-PX4 hardware time sync (`MAST-L2-PER-08`) | **≤ 20 ms** @ 18 m/s | 0.36 |
| Detection bounding-box centroid scatter | ±10 px | 0.12 |
| **Root-Sum-Square (RSS)** | | **2.23 m** *(55% margin vs. 5.0 m req)* |

---

## 5. Fixed-Wing Ballistic Drop Error Budget (Requirement: ≤ 50 ft / 15.2 m)

At $h = 46\text{ m AGL}$, upwind pass $V_a = 14\text{ m/s}$ into 6.3 m/s headwind ($V_g \approx 7.7\text{ m/s}$),
ribbon decelerator $V_t \approx 11\text{ m/s}$ ($t_{\text{fall}} \approx 4.2\text{ s}$):

| Error Source | Magnitude | Ground Error (m) |
|---|---|---:|
| Pitot + EKF2 wind velocity estimate error (`MAST-L2-GNC-07`) | ±1.5 m/s over 4.2 s | 6.30 |
| Empirical decelerator $V_t(m)$ & opening scatter (`MAST-L2-PLD-04`) | ±12% | 3.40 |
| Aircraft GNSS + lateral pass tracking | ±2.5 m | 2.50 |
| Hiker target geolocation error (Nominal 2.2 m / Req 5.0 m) | ±2.2 m (5.0 m max) | 2.23 (5.00) |
| Forward-throw + latch timing latency | ±150 ms @ 8 m/s $V_g$ | 1.20 |
| **Combined RSS CEP (Nominal / Worst-Case Geolocation)** | | **8.0 m / 9.2 m** *(~40% margin vs. 15.2 m)* |

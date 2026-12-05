# SUB-PLD — Payload Delivery Subsystem (L2, Fixed-Wing / SUAS 2027)

**Scope.** Belly payload bay, fail-safe retention and release mechanism, universal carrier for the
undisclosed SUAS 2027 delivery object (≤ 3 lb, ≤ 11 × 9 × 4 in), passive retardant decelerator, and
the fixed-wing wind-compensated ballistic release solver.

**Parent L1 requirements.** `MAST-L1-17`, `MAST-L1-01`, `MAST-L1-23`.

---

## Design-driving analysis: closing fixed-wing drop accuracy for an unknown 2027 payload

SUAS 2027 changes Supply Delivery (15% of mission) to **one undisclosed delivery object** (revealed
at Mission Time, up to **3 lb** and **11 × 9 × 4 in**) dropped to the stranded hiker from **≥ 150 ft
(45.7 m) AGL** with a **mandatory retardant mechanism** into a **50 ft (15.2 m) radius**.

Because we fly a **conventional fixed-wing plane** (no hover), the payload leaves the bay with
forward horizontal velocity $V_g$ and then decelerates rapidly into wind drift under its drag
device. Uncompensated fixed-wing drops miss by **35–60+ m** (as noted on PDR Slide 13). Closing
inside 15.2 m requires three coordinated design choices:

1. **Slow upwind drop pass:** Fly straight and level directly into the wind at slow safe airspeed
   ($V_a \approx 14\text{ m/s}$). In a 6.3 m/s (14 mph) headwind, groundspeed drops to
   $V_g \approx 7.7\text{ m/s}$ — cutting release-timing sensitivity nearly in half compared to
   downwind or 25 m/s cruise!
2. **Fast-deploying, high-$V_t$ decelerator (ribbon / drag-skirt, NOT a slow canopy chute):**
   Targeting terminal velocity $V_t \approx 10\text{–}12\text{ m/s}$ (safe impact energy, fast
   descent $t \approx 4.0\text{–}4.6\text{ s}$) cuts horizontal wind drift in half vs. a 5 m/s
   parachute and minimizes deployment-time scatter. Because payload mass is unknown until Mission
   Time (up to 3 lb), the team characterizes $V_t(m)$ empirically across **0.5, 1.5, and 3.0 lb**
   test weights and enters the weighed object mass at setup.
3. **Live 5+ Hz wind-compensated ballistic release + automatic inhibit:** Release at the upwind
   point compensating for forward throw ($\int v_x\,dt$ during deceleration) + wind advection
   ($V_w \cdot t_{\text{fall}}$) + actuator latency.

### Fixed-Wing Compensated Error Budget (at $h = 46\text{ m AGL}$, $V_t \approx 11\text{ m/s}$, $t \approx 4.2\text{ s}$, upwind $V_g \approx 8\text{ m/s}$)

| Error source | Assumed uncertainty | Ground impact contribution |
|---|---|---|
| Wind velocity estimate error (pitot + EKF2) | ±1.5 m/s | 6.3 m |
| Terminal velocity / deceleration scatter ($V_t(m)$) | ±12% (measured by drop test) | 3.4 m |
| Forward-throw + release timing latency (±150 ms @ 8 m/s $V_g$) | ±0.15 s | 1.2 m |
| Aircraft GNSS + lateral pass tracking error | ±2.5 m | 2.5 m |
| Hiker target geolocation error (`MAST-L1-19`) | ±2.2 m RSS (5.0 m req) | 2.2 m (5.0 m worst) |
| **Combined Root-Sum-Square (Nominal / Conservative)** | | **8.0 m CEP / 9.2 m CEP** |

Both close inside the **15.2 m (50 ft)** scoring radius with **~40% margin** — **only** if pitot
wind estimation, empirical $V_t(m)$ drop calibration, and upwind slow-pass guidance are all verified
in flight test.

---

## L2 — Subsystem requirements

| ID | Requirement | Parents | Rationale |
|---|---|---|---|
| MAST-L2-PLD-01 | Carry and air-drop **one** delivery payload cleanly from an internal/belly fixed-wing bay without striking the propeller, landing gear, or tail boom. | L0-SDD-01, L1-17 | Updated for SUAS 2027 single-object delivery; tail-boom clearance is critical on a tractor fixed-wing. |
| MAST-L2-PLD-02 | Accommodate an undisclosed competition object weighing up to **3.0 lb (1.36 kg)** and fitting anywhere within **11 × 9 × 4 in (279 × 229 × 102 mm)** inside a universal adjustable carrier. | L0-SDD-02, L0-SDD-03 | Replaces 2026's 2 lb water bottle & GP908 beacon constraints. |
| MAST-L2-PLD-03 | Keep carrier + decelerator + bay hardware mass ≤ **450 g** (excl. competition object) so dry aircraft weight stays on track for the **≤ 10 lb** 2027 weight target. | L1-01, L0-VEH-03 | Delivery object weight is excluded from the 2027 10 lb / 35 lb limits, but carrier & bay hardware count toward aircraft weight! |
| MAST-L2-PLD-04 | Incorporate a passive retardant decelerator reducing impact velocity to **8–12 m/s** across the 0.5–3.0 lb object range, with empirical $V_t(m)$ established via physical drop tests rather than estimates. | L0-SDD-05, L0-SDD-06, L1-17 | Bounds impact energy for object/human safety while keeping wind drift compensable. |
| MAST-L2-PLD-05 | Retardant device shall deploy within **≤ 0.5 s** of release and reach near-terminal descent within **≤ 1.0 s** (favoring ribbon / drag-skirt decelerator over slow canopy chute). | L1-17 | Reduces unmodelled deceleration scatter during fixed-wing forward throw. |
| MAST-L2-PLD-06 | Contain zero means of sustaining flight (no propulsion, propellers, lifting wings, or lighter-than-air elements). | L0-SDD-04 | Explicit competition rule. |
| MAST-L2-PLD-07 | **ADAPTED (Fixed-Wing):** Release the payload during a stabilized, wings-level (**≤ 10° bank**) **upwind pass** at minimum safe fixed-wing drop airspeed (**13–16 m/s**, ≥ 1.25× stall speed). *(Replaces VTOL hover release.)* | L1-17, L1-06, L1-11 | Minimizes groundspeed $V_g$ and forward-throw timing sensitivity without hover capability. |
| MAST-L2-PLD-08 | Compute release trigger point at **≥ 5 Hz** compensating for wind vector, groundspeed, heading, DEM AGL, release latency, and empirical $V_t(m)$, inhibiting release if predicted error > 10.0 m. | L1-17, L1-28 | Safety-critical onsite function; triggers an automatic go-around rather than wasting the sole payload. |
| MAST-L2-PLD-09 | Execute release between **45.7 m (150 ft) and 55.0 m (180 ft) AGL**. | L0-SDD-08, L0-FLT-06 | Legal 150 ft floor with minimal excess altitude that would amplify wind drift. |
| MAST-L2-PLD-10 | Retain the loaded carrier through 1.72 g turns, 2.58 g ultimate loads, and runway takeoff/landing vibrations with zero unintended release. | L0-VEH-07, L0-PEN-02, L1-22 | Unintended drop forfeits 15% delivery points plus incurs a 10% FOD penalty. |
| MAST-L2-PLD-11 | Retention mechanism shall fail-safe to **retained** on loss of power/signal, operate on an isolated PX4 AUX channel separate from flight surfaces/throttle, and include a physical ground safety interlock. | L0-SAF-06, L1-16, L1-24 | Prevents brownout drops or accidental ground actuation during setup. |
| MAST-L2-PLD-12 | Allow a judge to separate the undisclosed delivery object from the universal carrier **by hand, without tools or instructions**, in **< 10 s** with ≤ 30 N force (e.g., color-coded quick-release Velcro/buckle strap). | L0-SDD-07 | Drop is disqualified if a judge cannot easily remove the object. |
| MAST-L2-PLD-13 | **SUPERSEDED (2027):** Formerly 2026 8 oz water bottle carrier geometry. Replaced by universal 11 × 9 × 4 in / ≤ 3 lb carrier (`MAST-L2-PLD-02`). | L0-SDD-02 | 2027 payload is undisclosed until mission start. |
| MAST-L2-PLD-14 | **SUPERSEDED (2027):** Formerly 2026 GP908 strobing beacon carrier geometry. Replaced by `MAST-L2-PLD-02`. | L0-SDD-02 | Only one undisclosed delivery object in SUAS 2027. |
| MAST-L2-PLD-15 | Load, secure, and weigh the undisclosed competition object into the aircraft bay in **≤ 60 s** by one operator during Mission Time setup, entering its mass into the GCS/drop config. | L1-03, L0-MSN-01 | Fits inside the 420 s setup budget while feeding accurate mass to $V_t(m)$. |
| MAST-L2-PLD-16 | Position payload bay near the aircraft neutral point / CG so releasing up to **3.0 lb** shifts longitudinal CG within safe fixed-wing static stability and elevator trim limits. | L1-06, L1-22 | Dropping 3 lb from a ~10 lb plane is a ~23% total weight step — CG placement at the wing CG is mandatory! |
| MAST-L2-PLD-17 | **SUPERSEDED (2027):** Formerly dual-payload mutual non-interference. Only one payload is carried in SUAS 2027. | L0-SDD-01 | Retained as placeholder per permanent-ID policy. |
| MAST-L2-PLD-18 | Publish predicted impact coordinates and inhibit status to the flight software and GCS at ≥ 5 Hz during `DELIVERY`, with zero sharp edges or pinch points on any judge-handled surface. | L2-PLD-08, L0-SDD-06 | Provides operator visibility and judge retrieval safety. |

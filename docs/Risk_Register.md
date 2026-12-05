# MAST Risk Register (SUAS 2027 — Fixed-Wing HTOL)

Living system-level risk register supporting PDR, CDR, the Proof of Flight Readiness video
(due Aug 1, 2027), and the 6-page Technical Design Report (due Aug 11, 2027).

---

## 1. Scoring Rubric (`L × S`, 1–5 Scale)

| Score | Severity (`S`) — Mission / Safety Impact | Likelihood (`L`) — Pre-Mitigation Probability |
|---|---|---|
| **1** | Negligible — no score or safety impact | Rare (< 5%) |
| **2** | Minor — small point loss, mission succeeds | Unlikely (5–15%) |
| **3** | Moderate — 1 task degraded/lost (~15% pts) | Possible (15–35%) |
| **4** | Major — 30% Area Recon lost or 50% penalty | Likely (35–60%) |
| **5** | Critical — crash, safety DQ, or no-fly gate | Very Likely (> 60%) |

- **Pre (`L × S`):** Risk score before mitigations are implemented/verified.
- **Post (`L × S`):** Residual risk score after mitigations and verification tests close.
- **Categories:** `SW` = Software / Avionics / Comms · `HW` = Airframe / Propulsion / Power / Payload · `OPS` = Field Operations / Procedures / Timeline.

---

## 2. Software, Avionics & Communications Risks (`SW`)

| ID | Risk & SUAS 2027 Impact | Pre (L×S) | Mitigation & Verification Plan | Post (L×S) | Owner | Status |
|---|---|---|---|---|---|---|
| **SW-1** | **Fixed-wing drop misses 50 ft radius** (forward throw + 14 mph wind + undisclosed ≤ 3 lb object) — *15% pts* | 4×3 **(12)** | 5 Hz pitot-wind ballistic drop solver (`SUB-PLD`); slow upwind pass (13–16 m/s); standardized carrier + ribbon decelerator empirically characterized across 0.5–3 lb; automatic onsite release inhibit if predicted error > 10 m or AGL < 150 ft; physical drop calibration flights. | 2×3 **(6)** | SW + Payload | Open |
| **SW-2** | **Area Recon errors** (missed/occluded hiker, wrong shirt/pants/suitcase color, invalid helicopter LZ) — *30% pts (largest task)* | 4×4 **(16)** | Raw-frame detection with ≥ 3-frame spatial clustering; real aerial dataset spanning prone/occluded poses & outdoor lighting; white-balance normalized color classifier; conservative DEM + obstacle clearance LZ validator; fault-isolated from mapper. | 2×4 **(8)** | Perception / CV | Open |
| **SW-3** | **Camera-to-autopilot pose/time sync lag** (> 20 ms) shifts geolocation (> 5 m) & degrades orthomosaic — *up to 45% pts* | 3×4 **(12)** | Hardware camera trigger synced to PX4 time base (`CAMERA_IMAGE_CAPTURED`, < 20 ms) replacing Linux software timestamps; bench latency verification; skip frames banked > 22°. | 1×4 **(4)** | SW + Avionics | Open |
| **SW-4** | **Onboard compute thermal throttle (110 °F Tulsa) or OOM crash** during stitching/CV — *up to 45% pts* | 3×4 **(12)** | Fault-isolated mapper subprocess with bounded `8192 px` canvas RAM cap + watchdog restart; offload full-res OpenDroneMap to 32+ GB onsite GCS laptop (onboard OpenCV as automatic fallback); dedicated 5 V/5 A avionics BEC; active cooler + 43.3 °C bench soak test. | 1×4 **(4)** | SW + Power | Open |
| **SW-5** | **RF interference / cross-connection** in unmanaged spectrum triggers 15 s RTL or 90 s FTS — *Mission termination* | 3×5 **(15)** | Physically separate bands for C2 telemetry (5.8 GHz OpenHD) vs. RC Safety Radio (915 MHz / 2.4 GHz); unique network IDs + keypair encryption + MAVLink v2 SHA signing; channel agility; onboard raw image retention; co-channel bench test. | 1×5 **(5)** | Comms / SW | Open |
| **SW-6** | **DEM AGL / geofence breach** (115 ft Tulsa terrain swing) or **GCS/USB export failure** — *No-fly / termination / 0.5%/s penalty* | 3×5 **(15)** | DEM-referenced PX4 AGL geofence (150–400 ft AGL + polygon); 25 m Search Boundary lap buffer (verified in unit tests); 1000-nit shaded GCS (knots, ft AGL, sleep off); `FAT32`/`exFAT` tested 1-click USB export (`fsync` + read-back) for map + JSON. | 1×5 **(5)** | SW + GCS | In Progress |

---

## 3. Hardware, Integration & Operations Risks (`HW` / `OPS`)

| ID | Risk & SUAS 2027 Impact | Pre (L×S) | Mitigation & Verification Plan | Post (L×S) | Owner | Status |
|---|---|---|---|---|---|---|
| **HW-1** | **PLA structural support blocks soften in 110 °F (43.3 °C) Tulsa sun** ($T_g \approx 55\text{–}60\,^\circ\text{C}$) — *Structural failure / 50% crash penalty* | 4×5 **(20)** | Replace all load-bearing PLA blocks with **PETG, ASA/ABS, nylon-CF, or aluminum**; validate in ≥ 60 °C thermal soak test (`MAST-L2-AIR-16`). | 1×5 **(5)** | Hardware | **Critical — Action Required** |
| **HW-2** | **Dry weight growth exceeds 10 lb full-points target (2027)** or degrades stall/turn margin — *Rapid Response pts & flight safety* | 4×3 **(12)** | Assign single Mass Properties owner (`MAST-L2-OPS-16`); finish CAD + full BOM before locking wing area; track measured vs. budget weights weekly in [`architecture/Budgets.md`](architecture/Budgets.md). | 2×3 **(6)** | Hardware Lead | Open |
| **HW-3** | **Toolless wing/tail joint wear or in-flight part departure** — *10% penalty per item / crash* | 3×5 **(15)** | Captive positive-locking V-bar spring-button joints with visual lock check; FEA + 2.58 g static load test + repeated-assembly wear test; threadlock/safety wire on all permanent fasteners. | 1×5 **(5)** | Structures | Open |
| **HW-4** | **LiPo thermal hazard / sub-100 Wh pack mismatch / live prop-arc violation** — *Safety DQ / fire* | 2×5 **(10)** | Commercial packs ≤ 100 Wh each, brightly colored & toolless removable; parallel ideal-diode/FET isolation; physical motor power disconnect outside prop arc; LiPo bags, MSDS, sand bucket, fire extinguisher. | 1×5 **(5)** | Power / Ops | Open |
| **OPS-1** | **45-min Mission Clock overrun (0.5%/s penalty) or > 3-min toolless unpack** — *Forfeits Size Points / erodes mission score* | 3×4 **(12)** | Rehearse 2-operator toolless unpack (< 180 s) & setup-to-takeoff (< 420 s) including blind mystery payloads to ≤ 15 s std dev; pre-load 2–3 lap versions (< 30 s switch); background post-survey stitching. | 1×4 **(4)** | Team Lead / Ops | Open |
| **OPS-2** | **Fixed-wing HTOL runway dependency** (requires paved runway; cannot use 40×40 ft VTOL-only pad) — *Scheduling / landing risk* | 2×4 **(8)** | Confirm 2027 HTOL runway allocation with organizers (`Open_Questions_Organizers.md`); validate short-field autonomous glideslope + Safety Pilot manual crosswind landings. | 1×4 **(4)** | Safety Pilot / Lead | Open |

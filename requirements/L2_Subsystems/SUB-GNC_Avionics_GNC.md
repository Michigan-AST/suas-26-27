# SUB-GNC — Avionics, Guidance, Navigation and Control Subsystem (L2, Fixed-Wing / SUAS 2027)

**Scope.** Flight controller hardware (Pixhawk + PX4 v1.17.0 Fixed-Wing), redundant IMUs,
magnetometer, multi-constellation GNSS, pitot-static airspeed sensor, terrain-aware AGL estimation,
fixed-wing guidance/landing laws, failsafes, and FAA Remote ID.

**Parent L1 requirements.** `MAST-L1-06`, `MAST-L1-08`, `MAST-L1-09`, `MAST-L1-11`, `MAST-L1-15`,
`MAST-L1-16`, `MAST-L1-26`.

---

## Design-driving analysis

1. **Terrain-aware AGL geofencing:** Leaving the Flight Boundary or the 150–400 ft AGL band
   terminates the mission (`L0-FLT-06`). Skyway Range terrain varies by **115 ft** (633–748 ft MSL;
   runway ~690 ft MSL). Barometric altitude relative to takeoff alone would drop 58 ft below
   commanded AGL over high ground. PX4/mission altitude planning must reference a DEM (`geo.py` /
   PX4 terrain data) and trigger predictive turn-backs before boundary crossing (at 25 m/s, 1 s
   of lag = 25 m).
2. **Pitot airspeed & wind estimation are load-bearing for fixed-wing drops:** Without hover wind
   measurement, our fixed-wing ballistic drop solver relies entirely on PX4 EKF2 wind estimation
   fusing a **dedicated pitot-static airspeed sensor mounted clear of prop wash** with GNSS ground
   velocity. Target wind estimate accuracy is **±1.5 m/s** magnitude and **±10°** direction.
3. **Separate autonomous takeoff and landing credit (2027):** PX4 native fixed-wing runway takeoff
   and glideslope landing (`DO_LAND_START` → `NAV_LOITER_TO_ALT` → `NAV_LAND`, ~4.1° glideslope,
   already prototyped in `drone_control.py`) earn points independently in SUAS 2027.

---

## L2 — Subsystem requirements

| ID | Requirement | Parents | Rationale |
|---|---|---|---|
| MAST-L2-GNC-01 | Estimate horizontal position ≤ 1.5 m and AGL altitude ≤ 1.5 m using multi-constellation GNSS (RTK retained as onsite growth option). | L1-15, L1-17, L2-PER-15 | Feeds waypoint tracking, geolocation, and drop budgets. |
| MAST-L2-GNC-02 | Estimate attitude ≤ 1.0° pitch/roll and ≤ 2.0° heading using redundant flight-controller IMUs with automatic failover. | L2-PER-15, L1-11 | 1° attitude feeds the 2.2 m geolocation budget; protects against single IMU fault. |
| MAST-L2-GNC-03 | Track waypoints with ≤ 5.0 m cross-track error and autopilot acceptance radius configured **< 15.2 m (50 ft)** (15.0 m in `fly_survey`). | L1-15, L0-FLT-01, L0-FLT-02 | 50 ft display threshold is inspected; 5 m tracking gives 3× margin. |
| MAST-L2-GNC-04 | Compute AGL altitude against a DEM terrain model covering Tulsa's 633–748 ft MSL elevation swing (not runway datum alone). | L1-08, L0-FLT-10 | Prevents unintended 150 ft AGL floor violations over high terrain. |
| MAST-L2-GNC-05 | Enforce Flight Boundary polygon and 150–400 ft AGL band as predictive hard geofences loadable from config data without firmware rebuilds. | L1-08, L0-FLT-06, L0-PEN-05 | Prevents mission-ending boundary breaches at 25 m/s cruise. |
| MAST-L2-GNC-06 | **SUPERSEDED (VTOL removed):** Formerly hover position hold. Replaced for fixed-wing by `MAST-L2-GNC-03` (cruise/survey tracking) and `MAST-L2-GNC-08` (autonomous runway takeoff/landing crosswind tracking). | L1-11, L1-09 | Conventional fixed-wing does not hover. |
| MAST-L2-GNC-07 | Estimate wind velocity to **≤ 1.5 m/s** and **≤ 10°** using a dedicated pitot-static airspeed sensor mounted outside propeller slipstream, publishing at ≥ 5 Hz to the drop solver and GCS. | L2-PLD-08, L1-17 | Primary controllable term in the fixed-wing ballistic drop accuracy budget. |
| MAST-L2-GNC-08 | Execute **fully autonomous fixed-wing runway takeoff** and **fully autonomous glideslope landing** on a 40 × 500 ft paved runway (each initiated by a single command) in winds up to 14 mph / 22 mph gusts. | L0-END-02, L1-09, L1-11, L1-13 | Auto takeoff and auto landing earn separate points in SUAS 2027 (`drone_control.py` implements PX4 `NAV_LAND` pattern; add rangefinder/lidar flare assist if validated in flight test). |
| MAST-L2-GNC-09 | **ADAPTED (Fixed-Wing):** Run proven open-source fixed-wing autopilot firmware (**PX4 v1.17.0**) on Pixhawk hardware with native TECS speed/altitude control, L1 path following, stall protection, and HITL/SITL parity. *(VTOL transition schedule removed.)* | L1-06, L1-13 | Eliminates custom flight-control risk and guarantees SITL → HITL → flight parity. |
| MAST-L2-GNC-10 | Provide independent RTL and Flight Termination commands from both Safety Pilot (RC radio) and GCS Operator (telemetry link) on physically separate hardware and frequency bands. | L0-SAF-01, L0-SAF-02, L1-16 | Mandatory safety inspection item. |
| MAST-L2-GNC-11 | Automatically initiate RTL after **15 s** continuous comms loss and Flight Termination after **90 s** continuous comms loss. | L0-SAF-03, L0-SAF-04, L1-16 | Inspected failsafe timers (verified in HITL + ground inspection). |
| MAST-L2-GNC-12 | Flight Termination shall immediately command the exact **fixed-wing termination configuration**: throttle closed, full up elevator, full right rudder, full aileron, full flaps down (if equipped). | L0-SAF-02 | Removes the old tailsitter ambiguity — fixed-wing FTS is explicitly defined in Appendix B. |
| MAST-L2-GNC-13 | Manual Safety Pilot override shall engage from any autonomous mode within **≤ 200 ms**. | L0-SAF-05, L0-PEN-04 | Failure to respond to a judge manual-override command is a 50% penalty. |
| MAST-L2-GNC-14 | Execute all failsafe, geofence, and override logic onboard the Pixhawk with zero GCS, internet, or cloud dependency. | L0-SAF-06, L1-28 | Explicitly inspected. |
| MAST-L2-GNC-15 | Broadcast FAA Remote ID (unique ID + position) via a standalone self-contained module with unobstructed GPS/RF view. | L0-REG-02, L1-26 | Decouples FAA compliance from flight controller firmware. |
| MAST-L2-GNC-16 | Log full autopilot state, airspeed, wind, commands, and mode transitions onboard at ≥ 10 Hz across ≥ 4 missions without overwrite. | L1-27 | Supports tuning, HITL validation, and TDR evidence. |
| MAST-L2-GNC-17 | Maintain sensor/estimator accuracy up to **43.3 °C (110 °F)** ambient with clean pitot-static alignment across cruise and slow-flight AoA range. | L1-12, L2-GNC-04 | Prevents thermal IMU drift and AoA static-port altitude errors. |
| MAST-L2-GNC-18 | Mount magnetometer ≥ 150 mm from high-current motor/ESC leads and calibrate compass with propulsion wiring in as-built configuration. | L2-GNC-02 | Prevents magnetic heading errors during climbs and crosswind passes. |
| MAST-L2-GNC-19 | Stream position, ground speed, and AGL altitude to the GCS at ≥ 4 Hz and accept any of the **2–3 Check-In lap versions** loaded in < 30 s without firmware rebuilds. | L2-GCS-02, L0-GCS-02, L0-MSN-05 | Feeds judge display and supports 2027's 2–3 lap versions on the Mission Clock. |

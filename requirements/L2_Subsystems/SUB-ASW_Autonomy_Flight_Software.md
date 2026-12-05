# SUB-ASW — Autonomy and Flight Software Subsystem (L2, Fixed-Wing / SUAS 2027)

**Scope.** Mission state machine (`scripts/mission.py`, `scripts/drone_control.py`), task ordering,
survey and upwind drop-pass planning, onboard/onsite perception orchestration, ballistic delivery
decision logic, and configuration/version control.

**Parent L1 requirements.** `MAST-L1-13`, `MAST-L1-14`, `MAST-L1-17`, `MAST-L1-19`, `MAST-L1-20`,
`MAST-L1-27`, `MAST-L1-28`.

---

## Design-driving analysis

1. **Irreversible task order:** All intended waypoint laps must finish *before* entering the Search
   Boundary (`L0-MSN-04`); entering locks the lap count (`L0-END-05`). `MissionConfig.validate()`
   enforces a **25 m exclusion buffer** around the Search Boundary during laps, and `MissionRunner`
   enforces an irreversible `lap_locked` flag.
2. **Two operators force full automation:** With only a Safety Pilot and GCS Operator (neither
   permitted to perform secondary tasks in flight), survey capture, orthomosaic generation, hiker
   localization + color description, helicopter LZ selection, JSON report creation, and fixed-wing
   ballistic drop triggering must run autonomously.
3. **Fault isolation & mission clock protection:** Orthomosaic generation auto-spawns in a separate
   fault-isolated background subprocess immediately after `SURVEY` completes (or streams to an
   onsite GCS workstation running OpenDroneMap, with the onboard OpenCV mapper as fallback).
   Detection runs on raw frames in `SEARCH` with exception isolation so neither pipeline can disrupt
   delivery, return, or landing.

---

## L2 — Subsystem requirements

| ID | Requirement | Parents | Rationale |
|---|---|---|---|
| MAST-L2-ASW-01 | The mission state machine shall sequence fixed-wing takeoff, waypoint laps, survey, reconnaissance (hiker + attributes + LZ), ballistic delivery, return, and runway landing autonomously, requiring at most one operator command for takeoff and one for landing. | L1-13, L0-END-02 | Auto takeoff and auto landing earn separate points in SUAS 2027; extra interventions risk forfeiting autonomy credit. *(Codebase cleanup: retire legacy `TRANSITION_TO_CRUISE`/`TRANSITION_TO_HOVER` no-op states.)* |
| MAST-L2-ASW-02 | The state machine shall enforce mandated task order: all intended laps before Search Boundary entry, and ≥ 1 lap before survey or delivery. | L0-MSN-04, L0-END-05, L0-SDD-09 | Violating order forfeits points irrecoverably. |
| MAST-L2-ASW-03 | During the lap phase the software shall treat the Search Boundary as an exclusion zone with a **25 m buffer** and reject/replan any lap waypoint inside it. | L0-END-05, L1-15 | Prevents premature lap lock; absorbs 15.2 m acceptance radius + 5 m cross-track error. |
| MAST-L2-ASW-04 | Track completed lap count, report it to the GCS, and advance to survey only when target laps complete or battery curtailment triggers. | L0-END-03, L2-PWR-10 | Protects endurance score while ensuring energy reserve for Recon, Delivery, and Return. |
| MAST-L2-ASW-05 | Plan and fly the Area Reconnaissance survey as a native PX4 boustrophedon pattern (`mission_raw`) meeting `MAST-L2-PER-06` and `MAST-L2-PER-07` (including 15 m edge buffer and 40 m level-wing lead-in). | L1-20, L2-PER-07 | Full edge coverage with wings level before capture starts. |
| MAST-L2-ASW-06 | Orchestrate orthomosaic generation post-survey in the background (onsite workstation ODM or onboard bounded-memory mapper capped at ≤ 8192 px canvas) so ≤ 60 s of processing remains at touchdown with zero OOM risk. | L2-PER-10, L0-PEN-01, L1-20 | Avoids 0.5%/s overtime penalty while preventing an OOM crash from forfeiting 30% Area Recon. |
| MAST-L2-ASW-07 | Execute raw-frame Area Reconnaissance in flight: associate hiker detections across ≥ 3 frames, classify shirt/pants/suitcase colors, select the valid helicopter LZ closest to the hiker, and write the schema-compliant JSON report. | L1-19, L2-PER-12, L2-PER-21, L2-PER-22 | Supplies both the 30% Area Recon JSON deliverable and the target GPS coordinate for Supply Delivery. |
| MAST-L2-ASW-08 | On hiker declaration, plan a stabilized slow upwind fixed-wing delivery pass (≥ 150 ft AGL), evaluate the ballistic release point at ≥ 5 Hz (using wind, groundspeed, heading, DEM AGL, and payload mass/drag), verify predicted impact ≤ 10.0 m from the hiker, and command release over an acknowledged interface. | L1-17, L2-PLD-07, L2-PLD-08 | Closes Slide 13's ~35 m uncompensated fixed-wing CEP inside the 50 ft scoring circle for an undisclosed ≤ 3 lb object. |
| MAST-L2-ASW-09 | Inhibit payload release (executing a go-around instead) if predicted impact error > 10.0 m, wind estimate is stale/invalid, aircraft bank > 10°, or altitude AGL < 45.7 m (150 ft). | L2-PLD-08, L0-SDD-08, L1-17 | Only one payload is carried; a bad pass wastes 15% of mission score. Release inhibit is safety-critical onsite logic. |
| MAST-L2-ASW-10 | Ensure the single supply payload is targeted exclusively to the declared **stranded hiker** position (ignoring distractors/LZ coordinates) and never double-actuates after confirmed release. | L0-SDD-01, L0-SDD-10 | Updated for SUAS 2027 single-payload delivery (replaces 2026 bottle→mannequin / beacon→tent pairing). |
| MAST-L2-ASW-11 | Execute all safety-critical autonomy functions (release inhibit, geofence enforcement, failsafe triggers) onboard or on onsite hardware with zero public internet or cloud dependency. | L0-SAF-06, L1-28 | Mandatory rule, explicitly inspected. |
| MAST-L2-ASW-12 | Run mapping and target/LZ recognition in fault-isolated processes with watchdog recovery so a failure in either pipeline never prevents the other task, delivery, or safe landing. | L1-20, L1-19, L0-PEN-03 | Decouples Area Recon (30%) and Supply Delivery (15%) failure modes with zero in-flight operator intervention. |
| MAST-L2-ASW-13 | Provide an operator-commandable per-phase safe abort (`request_abort()`) transitioning to autonomous PX4 Hold/Loiter without requiring manual stick takeover. | L0-PEN-06, L1-14 | Manual override restarts the current lap; autonomous loiter abort does not. |
| MAST-L2-ASW-14 | Expose all tunable mission, camera, and ballistic-drop parameters (including rapid field payload mass entry) as JSON config files logged with every flight without code rebuilds. | L1-27, L0-SDD-02 | Supports field adaptation to the undisclosed 2027 payload while keeping locked flight code unchanged. |
| MAST-L2-ASW-15 | Version-control all flight software and archive exact git commit + JSON config + telemetry logs for every flight. | L1-27, L0-ELG-03 | Verifies competition configuration matches the Proof of Flight Readiness submission. |
| MAST-L2-ASW-16 | Pre-load **2–3 competition lap versions** issued at Check-In (`flight_line_1/2/3`) and allow selecting the judge-assigned version in **< 30 s**. | L0-MSN-05, L2-GNC-19 | Updated for SUAS 2027 (2–3 lap versions selected by judge at Mission Time start). |
| MAST-L2-ASW-17 | Monitor remaining battery state and autonomously curtail waypoint laps if projected reserve drops below **20%**. | L1-05, L2-PWR-10 | Prevents over-flying endurance laps and risking a 50% crash penalty. |
| MAST-L2-ASW-18 | Define explicit off-nominal transitions for GNSS loss, link loss, low battery, and geofence proximity, logging timestamped phase changes, release decisions, and inhibits with causes. | L2-GNC-05, L2-GNC-11, L2-ASW-09 | Prevents unsafe autonomous behavior (50% penalty) and enables rapid post-flight diagnosis. |
| MAST-L2-ASW-19 | Publish a single unambiguous mission-phase status (`/mission`) to the GCS distinguishing takeoff, laps, survey, recon, delivery, return, landing, and abort. | L1-14, L2-GCS-04 | Enables instant 2-operator supervision without screen navigation. |

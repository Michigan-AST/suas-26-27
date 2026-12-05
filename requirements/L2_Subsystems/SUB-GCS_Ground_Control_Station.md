# SUB-GCS — Ground Control Station Subsystem (L2, Fixed-Wing / SUAS 2027)

**Scope.** Operator laptop/console (QGroundControl + Foxglove Studio), mandatory judge-viewable
display, offline basemaps, guarded RTL/FTS controls, verified USB export of orthomosaic + JSON
report, optional onsite OpenDroneMap stitching workstation, and self-contained ground power.

**Parent L1 requirements.** `MAST-L1-14`, `MAST-L1-16`, `MAST-L1-18`, `MAST-L1-20`, `MAST-L1-28`.

---

## Design-driving analysis

1. **The judge display is a hard go/no-go gate:** Without continuous, sunlight-readable judge
   visibility showing **ground speed in knots**, **altitude in feet AGL**, flight/search
   boundaries, and waypoint thresholds **< 50 ft**, the aircraft cannot take off or will be ordered
   to land (`L0-GCS-01`–`03`).
2. **Expanded 2027 deliverable & compute role:** In SUAS 2027, the GCS must export **both** the
   orthomosaic (`.png`/`.jpeg`) **and** the schema-compliant **JSON reconnaissance report** (hiker
   GPS, shirt/pants/suitcase colors, selected helicopter LZ) to a judge USB drive inside the 45-min
   clock. Running OpenDroneMap on a 32+ GB RAM onsite GCS laptop (fed via 5.8 GHz OpenHD downlink
   or rapid post-landing transfer, with the onboard OpenCV mapper as automatic fallback) yields
   Google-Maps-quality maps without overloading the airborne SBC.

---

## L2 — Subsystem requirements

| ID | Requirement | Parents | Rationale |
|---|---|---|---|
| MAST-L2-GCS-01 | Provide a ≥ 13 in diagonal display oriented for continuous, uninterrupted simultaneous viewing by both the GCS Judge and GCS Operator. | L0-GCS-01, L0-GCS-03 | Loss of judge visibility grounds the flight. |
| MAST-L2-GCS-02 | Present a pre-cached offline map displaying Flight Boundary, Search Boundary, waypoints with acceptance radii, aircraft position, and flown track (QGroundControl + Foxglove 3D). | L0-GCS-01, L0-FLT-02, L1-28 | No reliable range internet; required at safety inspection. |
| MAST-L2-GCS-03 | Display aircraft ground speed in **knots**, altitude in **feet AGL**, and configured waypoint acceptance threshold **< 50 ft**. | L0-GCS-02, L0-FLT-02 | Exact units are prescribed and inspected. |
| MAST-L2-GCS-04 | Display mission phase, completed laps, remaining battery (% and Wh), link quality/RSSI, wind estimate, declared hiker & LZ positions, and a 45-minute countdown timer. | L2-ASW-04, L2-PWR-10, L2-COM-10, L0-PEN-01 | GCS Operator's sole airborne role is supervision; every decision metric must be visible at a glance. |
| MAST-L2-GCS-05 | Remain sunlight-readable at **43.3 °C (110 °F)** ambient with **≥ 1000 cd/m² (nits)** luminance + sun hood/canopy, and sustain GCS + optional ODM workload without thermal shutdown. | L1-12, L0-GCS-03 | Typical 250-nit laptops wash out in direct Oklahoma sun. |
| MAST-L2-GCS-06 | Provide physically distinct, clearly labelled, guarded controls for **RTL** and **Flight Termination**, operable without menu navigation. | L0-SAF-01, L0-SAF-02, L2-GNC-10 | Independently verified during safety inspection. |
| MAST-L2-GCS-07 | Execute all GCS failsafe commands strictly offline with external network interfaces disabled. | L0-SAF-06, L1-28 | Mandatory onsite independence rule. |
| MAST-L2-GCS-08 | Operate ≥ 90 min on self-contained ground power (≥ 200 Wh dedicated battery with SoC readout, separate from aircraft packs). | L0-MSN-01, L0-MSN-03 | Covers setup, two 45-min flights, and teardown. |
| MAST-L2-GCS-09 | Inhibit all OS sleep, screen-blanking, auto-dimming, and forced OS updates during mission operations. | L0-GCS-03 | A sleeping screen hides the judge display and can terminate the mission. |
| MAST-L2-GCS-10 | Provide 1-click export of **both the orthomosaic map AND the 2027 JSON reconnaissance report** to a judge USB drive (`FAT32`/`exFAT`) with `fsync`, read-back verification, and clean unmount in **≤ 30 s**. | L1-20, L2-PER-11, L0-MAP-01 | Protects 30% of mission score against partial USB writes and 0.5%/s overtime penalties. |
| MAST-L2-GCS-11 | Keep all GCS hardware/antennas **≤ 15 ft** tall and packable out of the flight-line tent within 10 minutes. | L0-GCS-04, L0-MSN-03 | Enforced height cap and teardown limit. |
| MAST-L2-GCS-12 | Boot, establish telemetry link, select the active lap version (of 2–3), and enter payload mass inside the 420 s setup budget (zero pre-clock power-on); wire telemetry radio directly to GCS at the antenna. | L0-MSN-01, L1-03, L2-COM-12 | Boot time runs on the Mission Clock; wired ground radio reduces RF congestion and coax loss. |
| MAST-L2-GCS-13 | Timestamp and archive all received telemetry, commands, and exported deliverables for post-flight debugging and TDR evidence. | L2-GNC-16, L2-COM-10 | Independent ground audit trail. |
| MAST-L2-GCS-14 | Present an interactive digital preflight checklist covering every safety-inspection and 2027 deliverable check (units, boundaries, lap version, payload mass entry, USB mount). | L0-SAF-07, L0-SAF-09 | Prevents skipped steps by a 2-operator crew under a running clock. |

# SUB-OPS — Ground Support and Operations Subsystem (L2, Fixed-Wing / SUAS 2027)

**Scope.** Carry-on transport container, tool-free 3-min assembly procedure, fixed-wing runway
handling, undisclosed payload weighing/loading workflow, checklists, 2-operator choreography,
safety equipment, documentation binder, and configuration/mass control.

**Parent L1 requirements.** `MAST-L1-02`, `MAST-L1-03`, `MAST-L1-14`, `MAST-L1-24`, `MAST-L1-27`.

---

## Design-driving analysis

1. **Tool-free < 3 min unpack is mandatory for Size Points (2027):** Unlike 2026 where tool-free was
   an optional +25 pt bonus, SUAS 2027 requires tool-free assembly in ≤ 180 s just to earn luggage
   size points. Furthermore, nothing may power on before the 45-min Mission Clock starts, so
   unpacking, wing/tail V-bar assembly, weighing/loading the unknown delivery object, GNSS lock,
   lap version selection (of 2–3), and preflight must all finish cleanly inside our 420 s budget.
2. **Simpler fixed-wing ground handling:** Dropping the tailsitter eliminates the tall wind-tipping
   nose-up cradle and 4 exposed head-height rotors; standard tricycle/taildragger gear rests stably
   on Runway 1 with a single nose propeller guarded by a physical arming plug.
3. **Mass & 2027 deliverable discipline:** Chasing the tightened **≤ 10 lb** weight target requires a
   single named Mass Properties owner tracking measured part weights weekly, and the 2027 Mission
   Readiness deliverables (6-page TDR, Website, 1-page Engineering in Action, Poster, PoFR/PoPC
   videos) must follow the Aug–Sep 2027 schedule.

---

## L2 — Subsystem requirements

| ID | Requirement | Parents | Rationale |
|---|---|---|---|
| MAST-L2-OPS-01 | Stow all aircraft segments and any assembly fixtures inside a single Carry-On container (**559 × 356 × 229 mm**) with custom foam laid out in assembly order. | L1-02, L0-VEH-10 | Makes missing parts immediately obvious and cuts assembly time variance. |
| MAST-L2-OPS-02 | Execute complete aircraft assembly **100% hands-only with zero tools** (no hex keys, screwdrivers, or wrenches). | L0-VEH-11, L1-03 | Mandatory in SUAS 2027 to earn any Size Points. |
| MAST-L2-OPS-03 | Complete unpack-to-flight-ready assembly (motor & control surfaces verified) in **≤ 180 s** using ≤ 2 operators. | L0-VEH-11, L1-03, L1-14 | Satisfies Size Points time limit without adding extra operators. |
| MAST-L2-OPS-04 | Complete full Mission Clock setup — unpack, assemble, weigh & load the undisclosed ≤ 3 lb payload, enter payload mass & judge-selected lap version (of 2–3), boot avionics/GCS, acquire GNSS, checklist, and arm — in **≤ 420 s** with 2 operators. | L0-MSN-01, L1-03, L2-GCS-12 | Protects schedule margin for 10 endurance laps and Area Recon. |
| MAST-L2-OPS-05 | Rehearse timed setup, payload loading (with blind mystery test objects up to 3 lb / 11×9×4 in), and 10-min teardown to a demonstrated standard deviation ≤ 15 s prior to competition. | L2-OPS-04, L0-PEN-01 | Eliminates race-day variance against the 0.5%/s overtime penalty. |
| MAST-L2-OPS-06 | **ADAPTED (Fixed-Wing):** Provide compact wheel chocks or tie-down block (stowed inside Carry-On case) so the parked fixed-wing stays stationary on Runway 1 in 22 mph gusts during payload loading and preflight. *(Replaces VTOL nose-up cradle.)* | L2-AIR-11, L1-11 | Prevents wind rolling during hands-occupied setup. |
| MAST-L2-OPS-07 | Keep the physical propulsion disconnect (arming plug) pulled by default during all assembly and ground handling, reachable from behind/outside the nose propeller arc. | L0-VEH-08, L1-24, L2-PWR-11 | Software disarm is insufficient; prop-arc violation risks disqualification. |
| MAST-L2-OPS-08 | Carry weatherproof hard-copy checklists for preflight, setup, unknown-payload loading, post-flight, battery inspection, and emergency response. | L0-SAF-09, L2-GCS-14 | Explicitly required safety mitigation. |
| MAST-L2-OPS-09 | Maintain PPE (gloves, eye/hearing protection), first aid kit, and fire extinguisher on site at all times. | L0-SAF-09 | Inspected safety requirement. |
| MAST-L2-OPS-10 | Carry LiPo-safe bags for every pack, sand/bucket containment, and a daily battery inspection log (swelling, heat, damage). | L0-SAF-08 | Explicitly prescribed battery safety procedure. |
| MAST-L2-OPS-11 | Carry hard copies of FAA registration, Remote ID docs, Safety Pilot TRUST certificate, RF Band Plan, and battery specs/MSDS/disposal docs. | L0-REG-01, L0-REG-02, L0-REG-03, L0-SAF-08 | Missing paperwork blocks flight clearance. |
| MAST-L2-OPS-12 | Declare exactly **2 operators** (Safety Pilot + GCS Operator) prior to the mission and enforce zero communication or assistance from non-operators while airborne. | L0-OPR-01, L0-OPR-02, L0-OPR-03, L1-14 | Earns full 15% Efficient Operators score; violation terminates mission. |
| MAST-L2-OPS-13 | Safety Pilot shall hold a current FAA TRUST certificate and demonstrate manual fixed-wing takeoff, > 1000 ft out-and-back flight, crosswind landing, and immediate autonomous-to-manual takeover proficiency (Proof of Pilot Competence Video due Sep 17, 2027). | L0-REG-03, L0-DOC-04, L2-GNC-13 | Fixed-wing manual piloting is simpler than a tailsitter, but crosswind Runway 1 proficiency is essential. |
| MAST-L2-OPS-14 | Secure all flight-line equipment against sudden wind/rain within 5 minutes against a documented go/no-go weather & health criteria sheet. | L0-SAF-10, L1-11 | Explicit rule. |
| MAST-L2-OPS-15 | Remove all team equipment from the flight-line tent within **10 minutes** of teardown time (non-operators may assist). | L0-MSN-03, L0-OPR-03 | Separately timed competition constraint. |
| MAST-L2-OPS-16 | Assign a single named Mass Properties & Configuration Control owner tracking measured dry weight against the **≤ 10 lb** 2027 target and enforcing the 5% post-PoFR change limit after Aug 1, 2027. | L0-ELG-03, L1-27, L1-01 | Prevents silent mass creep and protects design-lock compliance. |
| MAST-L2-OPS-17 | Carry flight-line spares for all single-point-failure replaceable items (propellers, servos, V-bar buttons, battery packs, pitot tube, USB cables, pre-flashed SBC SD/NVMe image). | L0-ELG-03, L0-DOC-03 | Damaged-part replacement is allowed post-lock and preserves second flight opportunities. |

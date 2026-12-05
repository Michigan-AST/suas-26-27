# SUB-AIR — Airframe and Structures Subsystem (L2, Fixed-Wing / SUAS 2027)

**Scope.** Wing (NACA 4412, spruce spars + ribs), ribbed fuselage ("ribs and plates" + heat-shrink
polyester skin), tail boom & single elevator stabilizer, landing gear, toolless V-bar spring-button
wing/tail joints, belly payload bay, externally accessible battery bays, and FAA markings.

**Parent L1 requirements.** `MAST-L1-01`, `MAST-L1-02`, `MAST-L1-03`, `MAST-L1-06`, `MAST-L1-12`,
`MAST-L1-22`, `MAST-L1-23`.

---

## Design-driving analysis

1. **Thermal safety of 3D-printed structural blocks (Critical Risk `HW-1`):** Tulsa ambient
   temperatures reach **43.3 °C (110 °F)** in direct sunlight, where enclosed fuselage/surface
   temperatures exceed **55–65 °C**. Standard **PLA** softens right at $T_g \approx 55\text{–}60\,^\circ\text{C}$.
   All load-bearing wing/tail support blocks and motor/gear mounts must use **PETG, ASA/ABS,
   nylon-CF, or aluminum** (never PLA).
2. **Weight vs. stall margin & 2027 ≤ 10 lb target:** Full 2027 weight points are awarded at
   **≤ 10.0 lb (4.54 kg)** empty of the delivery object (which adds up to 3.0 lb → 5.90 kg loaded).
   With NACA 4412 ($C_{L,\max} \approx 1.35$) and $S \approx 0.45\text{ m}^2$, loaded stall speed
   is ~12.4 m/s (1 g) and ~16.3 m/s (at 1.72 g turn), giving a **1.53× stall margin at 25 m/s** and
   safe slow upwind delivery passes at **14–16 m/s**. Final wing area must lock once CAD & component
   mass budgets close.
3. **Tool-free carry-on breakdown vs. zero part departure:** In 2027, tool-free assembly (< 3 min)
   is **required** for luggage Size Points. Every spanwise wing/tail joint (e.g., V-bar spring
   buttons + carbon through-rods) must be positively locked with visual verification and survive
   hundreds of assembly cycles without loosening.

---

## L2 — Subsystem requirements

| ID | Requirement | Parents | Rationale |
|---|---|---|---|
| MAST-L2-AIR-01 | Target airframe structural mass (wing, fuselage, tail, landing gear, joints) **≤ 1.70 kg** (measured from first article onward) to keep dry aircraft weight on track for **≤ 10.0 lb (4.54 kg)**. | L1-01, L1-27 | After ~1.4 kg battery, ~0.7 kg propulsion, ~0.5 kg avionics/camera, and ~0.35 kg payload bay, structural mass controls whether we hit the 10 lb tier. |
| MAST-L2-AIR-02 | Size wing reference area (~0.45 m² baseline, finalized from CAD MTOW) using NACA 4412 (or verified airfoil with $C_{L,\max} \ge 1.25$) to meet 1.3× stall margin at 1.72 g turn and slow upwind drop speed (14–16 m/s). | L1-04, L1-06, L2-PLD-07 | Directly couples wing sizing to MTOW (incl. 3 lb payload) and drop-pass airspeed. |
| MAST-L2-AIR-03 | Maintain wing aspect ratio **≥ 6.5** with internal spruce spars/ribs/bracing sized by FEA to prevent excessive wing flexure or aeroelastic flutter up to 30 m/s. | L1-04, L1-05, L1-22 | Keeps induced drag low for 10-lap endurance and addresses carbon-rod flexibility noted at PDR. |
| MAST-L2-AIR-04 | Withstand a **1.72 g** limit flight load with **1.5 factor of safety (2.58 g ultimate)** in wing bending/torsion, tail loads, and motor-mount thrust/torque. *(VTOL hover-boom load case removed.)* | L1-22, L1-06 | Conventional fixed-wing flight envelope sizing. |
| MAST-L2-AIR-05 | Landing gear and fuselage hardpoints shall withstand fixed-wing runway touchdown at **2.0 m/s** sink rate and crosswind sideloads at full loaded weight (aircraft + 3 lb payload) without permanent deformation. | L1-09, L0-END-01 | Undamaged touchdown required for landing credit. |
| MAST-L2-AIR-06 | Disassemble into modular wing/fuselage/tail segments (each ≤ 550 mm) stowing inside a single Carry-On container (**559 × 356 × 229 mm**) along with any assembly support hardware. | L1-02, L0-VEH-10 | Required for Carry-On Size Points tier. |
| MAST-L2-AIR-07 | Every field-assembled wing/tail joint (V-bar spring button / captive lock) shall assemble tool-free with ≤ 50 N hand force, provide visual/audible lock confirmation, and never appear assembled while unlocked. | L1-03, L1-23, L0-VEH-11 | Prevents in-flight separation (10% penalty / crash) under a 3-min assembly clock. |
| MAST-L2-AIR-08 | Limit field-assembled structural joints to **≤ 8**, each rated for ≥ 500 assembly cycles without wear-induced play. | L1-03 | Fits comfortably inside the 180 s tool-free unpack requirement. |
| MAST-L2-AIR-09 | Secure all permanent threaded fasteners with thread-locking fluid, nylon lock nuts, or safety wire; use captive non-threaded locks on all field joints. | L0-VEH-06, L1-23 | Explicitly inspected at safety inspection. |
| MAST-L2-AIR-10 | Provide externally accessible battery bays allowing toolless removal/installation without structural disassembly, retaining packs to 2.58 g in all axes and isolating them from compute heat. | L0-VEH-05, L1-21, L1-22 | Batteries may not be embedded in the airframe. |
| MAST-L2-AIR-11 | **ADAPTED (Fixed-Wing):** Provide stable tricycle or taildragger landing gear keeping the single tractor propeller clear of the runway (≥ 50 mm tip clearance) and tolerating 22 mph crosswind gusts while parked or taxiing. *(Replaces VTOL nose-up resting cradle.)* | L1-09, L1-11, L1-24 | Prevents prop strikes on Runway 1 and simplifies ground handling. |
| MAST-L2-AIR-12 | Landing gear shall fold or detach tool-free to stow inside the `MAST-L1-02` Carry-On container within the 180 s assembly budget. | L1-02, L1-03 | Prevents gear from breaking transport envelope. |
| MAST-L2-AIR-13 | Control surfaces (ailerons, single continuous elevator via internal tail-boom pushrod, rudder/flaps as designed) shall provide authority for 54.3° bank turns, pitch trim across loaded vs. dropped-payload CG states, and fixed-wing FTS deflections (`L0-SAF-02`). | L1-06, L2-PLD-16, L2-GNC-12 | Single-elevator tail keeps routing clean; hinges must resist debris jamming. |
| MAST-L2-AIR-14 | Accommodate propulsion, Pixhawk + SBC stack, fixed nadir camera, batteries, and the **11 × 9 × 4 in / ≤ 3 lb** belly payload bay with static stability (CG inside allowable range) both **before and after payload release**. | L1-06, L2-PLD-16 | Releasing 3 lb from a ~10 lb plane requires placing the payload bay directly at the aircraft CG! |
| MAST-L2-AIR-15 | Display permanent, legible FAA registration markings on an external airframe surface. | L0-REG-01, L1-26 | Inspected on site. |
| MAST-L2-AIR-16 | All load-bearing structural parts (including wing/tail support blocks, motor firewall, gear mounts, and adhesives/skin) shall retain full strength after thermal soak at **≥ 60 °C** (covering 43.3 °C ambient + solar heating) — **no load-bearing PLA**. | L1-12 | Directly mitigates Critical Risk `HW-1` (PLA glass transition ≈ 55–60 °C). |
| MAST-L2-AIR-17 | Keep the fixed nadir camera optical cone completely unobstructed by landing gear, propeller arc, or payload bay doors throughout cruise and survey attitudes. | L2-PER-02, L2-PER-07 | Guarantees clean orthomosaic frames without a gimbal. |
| MAST-L2-AIR-18 | Use keyed blind-mate or clearly color-coded quick-disconnect servo connectors across removable wing/tail joints, with zero sharp external edges. | L1-03, L2-AIR-07 | Prevents reversed aileron/elevator hookups during a rushed 3-min assembly. |

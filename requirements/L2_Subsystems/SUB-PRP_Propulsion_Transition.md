# SUB-PRP — Propulsion Subsystem (L2, Single-Prop Fixed-Wing / SUAS 2027)

**Scope.** Single tractor electric motor, 2-blade high-efficiency propeller, ESC, motor mount /
firewall, thrust/power telemetry, and physical propeller safety interlock. *(Filename retains
`_Transition` for link stability; all VTOL hover and transition requirements below are marked
`SUPERSEDED`.)*

**Parent L1 requirements.** `MAST-L1-04`, `MAST-L1-05`, `MAST-L1-07`, `MAST-L1-09`, `MAST-L1-12`,
`MAST-L1-24`.

---

## Design-driving analysis

1. **Single-propeller fixed-wing simplicity:** Choosing a single low-KV high-torque brushless motor
   (e.g., PDR baseline **AT4130 KV230** class + **2-blade low-pitch prop** such as **APC 18×8** or
   down-sized equivalent once final 10–15 lb MTOW locks) cuts mass, drag, and failure modes
   compared to 4-rotor VTOL propulsion while maximizing cruise efficiency (g/W).
2. **Sizing to real aircraft weight:** Hardware's PDR Slide 18 bench table (`2542 g` thrust at 55%
   throttle, `334 W` at `29.8 V / 11.2 A`, max `7231 g` thrust at `1618 W / 55.8 A`) was estimated
   against a conservative **35 lb** drag envelope. Once CAD finalizes dry weight toward the
   **2027 ≤ 10 lb** target (~13 lb loaded with 3 lb payload), right-sizing motor + prop can save
   significant motor/ESC/battery mass while still delivering ≥ 20° climb and short Runway 1 takeoff.

---

## L2 — Subsystem requirements

| ID | Requirement | Parents | Rationale |
|---|---|---|---|
| MAST-L2-PRP-01 | **ADAPTED (Fixed-Wing):** Provide static thrust ≥ **0.65 × loaded MTOW** (e.g., ≥ 38 N for 5.9 kg / 13 lb loaded; ≥ 100 N if near 35 lb cap) for short rolling Runway 1 takeoff and go-around authority. *(VTOL 2.0 T/W hover requirement retired.)* | L1-09, L1-07, L1-11 | Ensures crisp takeoff roll well inside 500 ft runway even at 110 °F density altitude. |
| MAST-L2-PRP-02 | Sustain continuous cruise power (~240–335 W depending on final MTOW) at **22–25 m/s** for **≥ 1900 s** without thermal derating. | L1-04, L1-05 | Covers 10 endurance laps + Area Recon + Delivery with margin. |
| MAST-L2-PRP-03 | Deliver peak climb power (≥ 700–1200 W scaled to final MTOW) sufficient for a **≥ 20°** climb angle at loaded weight and 110 °F density altitude. | L1-07, L1-12 | Satisfies `L0-FLT-04` and provides safe go-around climb from 150 ft AGL. |
| MAST-L2-PRP-04 | **SUPERSEDED (VTOL removed):** Formerly 25 N·m hover differential-thrust control moment. | — | Fixed-wing attitude control uses aerodynamic surfaces (`MAST-L2-AIR-13`). |
| MAST-L2-PRP-05 | **ADAPTED (Fixed-Wing):** Motor/ESC throttle response shall reach 90% commanded step within ≤ 250 ms for go-around and airspeed (TECS) tracking. *(VTOL 100 ms active-brake gust spec relaxed.)* | L1-09, L1-11 | Supports PX4 fixed-wing TECS speed control and wave-off safety. |
| MAST-L2-PRP-06 | Propeller diameter (e.g., 14–18 in, finalized with MTOW) shall maintain ≥ 50 mm runway ground clearance and detach or fold tool-free to fit the Carry-On transport container (`MAST-L1-02`). | L1-02, L1-09 | Prevents prop strikes and protects Carry-On size points. |
| MAST-L2-PRP-07 | **SUPERSEDED (VTOL removed):** Formerly hover↔cruise 10 s transition requirement. | — | Fixed-wing HTOL does not transition. |
| MAST-L2-PRP-08 | **SUPERSEDED (VTOL removed):** Formerly deterministic transition airspeed schedule. | — | Fixed-wing HTOL does not transition. |
| MAST-L2-PRP-09 | **SUPERSEDED (VTOL removed):** Formerly transition abort recovery. | — | Fixed-wing HTOL does not transition. |
| MAST-L2-PRP-10 | Motor and ESC shall operate continuously at cruise power and ≥ 60 s at peak climb power at **43.3 °C (110 °F)** ambient with cooling airflow and ESC/current telemetry logged at ≥ 1 Hz. | L1-12 | Prevents thermal cutoff during Tulsa summer operations. |
| MAST-L2-PRP-11 | **ADAPTED (Fixed-Wing):** On propulsion loss in flight, the aircraft shall retain full aerodynamic glide control on isolated avionics power for safe dead-stick glide/FTS recovery. *(Replaces 3-rotor hover failure mode.)* | L0-SAF-02, L2-PWR-07 | Fixed-wing natural glide provides inherent safety margin over multirotors. |
| MAST-L2-PRP-12 | Retain propeller with a positive locknut / dual-nut adapter inspected before every flight so no blade or spinner can depart in flight. | L0-VEH-07, L1-23 | Prevents 10% FOD penalty and propulsion loss. |
| MAST-L2-PRP-13 | Accept a physical propulsion power disconnect (arming plug / safety key) reachable from outside the propeller arc, completely independent of software disarm. | L1-24, L0-VEH-08 | Explicitly inspected; software disarm is insufficient. |
| MAST-L2-PRP-14 | Integrate motor firewall permanently into the fuselage nose so zero motor installation is required during the 180 s tool-free assembly (only prop/spinner attachment if removed for stowage). | L1-03, L2-AIR-08 | Saves assembly time and prevents motor alignment errors. |
| MAST-L2-PRP-15 | Command ESC throttle on a dedicated PX4 output isolated from the payload release AUX output. | L2-PLD-11 | Prevents mixer faults from triggering unintended payload release. |
| MAST-L2-PRP-16 | Balance propeller dynamically/statically and stiffen motor mount so blade-passage vibration does not induce camera motion blur or airframe fatigue. | L2-PER-02, L1-22 | Protects fixed nadir orthomosaic sharpness. |

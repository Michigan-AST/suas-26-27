# MAST — SUAS 2027 Requirements Baseline (Fixed-Wing HTOL)

Requirements for MAST's **conventional fixed-wing (HTOL)** entry to the **SUAS 2027** Student
Unmanned Aerial Systems competition (October 1–4, 2027, Skyway Range, Tulsa, OK), decomposed from the
SUAS 2027 Primer and carry-over SUAS 2026 Team Handbook rules down to subsystem level.

> **Baseline note:** The previous Tailsitter VTOL / SUAS 2026 baseline is preserved untouched under
> [`archive/2026_vtol/`](archive/2026_vtol/). Items awaiting publication of the full **SUAS 2027
> Team Handbook** are explicitly tagged `[Carry-over 2026 — verify in 2027 Handbook]` so nothing is
> guessed or silently assumed.

---

## Documents

| File | Contents |
|---|---|
| [`L0_Competition_Requirements.md`](L0_Competition_Requirements.md) | Externally imposed competition requirements from the SUAS 2027 Primer + carry-over 2026 safety/flight rules, tagged `RULE`, `SCORE`, or `INFO`. |
| [`L1_System_Requirements.md`](L1_System_Requirements.md) | System-level requirements for our fixed-wing aircraft, plus the mission clock and fixed-wing energy budgets that drive them. |
| [`L2_Subsystems/`](L2_Subsystems/) | Ten subsystem requirement specs scrubbed for fixed-wing HTOL and SUAS 2027 tasks. |
| [`Requirements_Traceability_Matrix.csv`](Requirements_Traceability_Matrix.csv) | Full L0 → L1 → L2 traceability matrix including **Verification Method**, **Status**, and **Owner** columns. |
| [`../docs/Risk_Register.md`](../docs/Risk_Register.md) | Living FMEA / Likelihood × Severity risk register (`SW`, `HW`, `OPS`). |
| [`../docs/architecture/ICD_Hardware_Software.md`](../docs/architecture/ICD_Hardware_Software.md) | Hardware–Software Interface Control Document (Pixhawk, SBC, camera sync, payload bay, power, RF, GCS). |
| [`../docs/architecture/Budgets.md`](../docs/architecture/Budgets.md) | Living Mass, Fixed-Wing Energy, Mission Clock, Geolocation, and Fixed-Wing Ballistic Drop CEP budgets. |
| [`../docs/Open_Questions_Organizers.md`](../docs/Open_Questions_Organizers.md) | Open rule questions to verify against the full SUAS 2027 Team Handbook and with organizers. |

## Subsystem documents

| Code | Subsystem | File |
|---|---|---|
| `AIR` | Airframe and Structures (Fixed-Wing) | [`L2_Subsystems/SUB-AIR_Airframe_Structures.md`](L2_Subsystems/SUB-AIR_Airframe_Structures.md) |
| `PRP` | Propulsion (Single-Prop Fixed-Wing) | [`L2_Subsystems/SUB-PRP_Propulsion_Transition.md`](L2_Subsystems/SUB-PRP_Propulsion_Transition.md) |
| `PWR` | Power and Electrical | [`L2_Subsystems/SUB-PWR_Power_Electrical.md`](L2_Subsystems/SUB-PWR_Power_Electrical.md) |
| `GNC` | Avionics, Guidance, Navigation and Control | [`L2_Subsystems/SUB-GNC_Avionics_GNC.md`](L2_Subsystems/SUB-GNC_Avionics_GNC.md) |
| `COM` | Communications | [`L2_Subsystems/SUB-COM_Communications.md`](L2_Subsystems/SUB-COM_Communications.md) |
| `PLD` | Payload Delivery (Fixed-Wing Ballistic Drop) | [`L2_Subsystems/SUB-PLD_Payload_Delivery.md`](L2_Subsystems/SUB-PLD_Payload_Delivery.md) |
| `PER` | Imaging and Perception (Area Reconnaissance) | [`L2_Subsystems/SUB-PER_Imaging_Perception.md`](L2_Subsystems/SUB-PER_Imaging_Perception.md) |
| `ASW` | Autonomy and Flight Software | [`L2_Subsystems/SUB-ASW_Autonomy_Flight_Software.md`](L2_Subsystems/SUB-ASW_Autonomy_Flight_Software.md) |
| `GCS` | Ground Control Station | [`L2_Subsystems/SUB-GCS_Ground_Control_Station.md`](L2_Subsystems/SUB-GCS_Ground_Control_Station.md) |
| `OPS` | Ground Support and Operations | [`L2_Subsystems/SUB-OPS_Ground_Support_Operations.md`](L2_Subsystems/SUB-OPS_Ground_Support_Operations.md) |

---

## Identifier scheme

```text
L0-<DOMAIN>-<nn>            Competition requirement, externally imposed
MAST-L1-<nn>                System requirement
MAST-L2-<SUB>-<nn>          Subsystem requirement
```

**IDs are permanent.** Requirements retired when transitioning from Tailsitter VTOL → Fixed-Wing HTOL
or SUAS 2026 → SUAS 2027 are marked **`SUPERSEDED`** rather than deleted, and numbers are never
reused. This guarantees every `MAST-L2-*` and `L0-*` reference inside `scripts/`, `sim/`, and
`tests/` remains permanently valid.

---

## Where the design is tightest (Fixed-Wing + SUAS 2027)

1. **Area Reconnaissance is now the #1 task (30% of mission score).** Doubled from 2026's 15% Risk
   Mapping, teams must deliver a high-quality orthomosaic **plus** a JSON report containing the
   stranded hiker's location and attributes (**shirt color, pants color, nearby suitcase color**)
   and the **best medical helicopter landing zone (LZ)** closest to the hiker — all via USB inside
   the 45-minute clock.
2. **Fixed-wing ballistic delivery of an undisclosed payload (15% of mission score).** Without
   hover capability, releasing an unknown object (up to 3 lb, 11 × 9 × 4 in) under a retardant
   device above 150 ft AGL into a 50 ft (15.2 m) radius does **not** close uncompensated (~35 m+
   CEP). Closing the error budget requires a slow upwind pass, a 5+ Hz pitot-wind ballistic release
   solver, a standardized carrier + fast-deploying decelerator characterized across 0.5–3 lb, and
   an automatic release inhibit (`SUB-PLD`).
3. **Full weight points tightened to ≤ 10 lb (excluding delivery object).** Dropping the heavy
   4-rotor VTOL hover system and 4-pack hover battery eliminates ~1.5–2 kg compared to the 2026
   tailsitter concept, making the 10 lb target achievable *only* if airframe, compute (e.g., RPi 5
   + AI HAT+ vs. Jetson Orin Nano), and battery mass are tracked weekly (`Budgets.md`).
4. **Tool-free assembly (< 3 min) is now mandatory for size points.** Combining carry-on luggage
   breakdown with positive-locking, wear-resistant wing/tail joints and zero in-flight part
   departure (10% penalty per item) is a core mechanical design driver (`SUB-AIR`, `SUB-OPS`).
5. **Thermal envelope (110 °F / 43.3 °C in direct Oklahoma sun).** Load-bearing 3D-printed parts
   cannot use PLA ($T_g \approx 55\text{–}60\,^\circ\text{C}$), and onboard compute + GCS screens
   must operate without thermal throttling or glare-induced unreadability (`SUB-AIR`, `SUB-PER`,
   `SUB-GCS`).
6. **Two operators force full automation.** Safety Pilot and GCS Operator are barred from other
   tasks while airborne, so survey capture, mapping, hiker/LZ recognition, JSON generation, and
   ballistic release must run autonomously with zero cloud/internet dependency (`SUB-ASW`).

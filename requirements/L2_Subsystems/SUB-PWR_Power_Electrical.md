# SUB-PWR — Power and Electrical Subsystem (L2, Fixed-Wing / SUAS 2027)

**Scope.** Sub-100 Wh commercial lithium battery packs, parallel isolation distribution, ESC power
wiring, isolated redundant avionics BEC (Pixhawk + SBC + camera), current/voltage sensing, and the
physical propulsion power disconnect.

**Parent L1 requirements.** `MAST-L1-05`, `MAST-L1-21`, `MAST-L1-12`, `MAST-L1-24`.

---

## Design-driving analysis

1. **Fixed-wing dramatically reduces battery mass:** Without VTOL hover (1166 W), our fixed-wing
   mission consumes **~172 Wh** (target 10 lb empty + 3 lb payload, 207 Wh w/ 20% reserve → **≥ 230 Wh
   installed**). Using **three commercial packs of ~80–95 Wh each** (each strictly **< 100 Wh** for
   `L0-VEH-13`) provides **240–285 Wh** at **~1.3–1.5 kg** — saving ~0.4–0.5 kg vs. the old 4-pack
   VTOL concept and directly supporting the 2027 ≤ 10 lb weight tier.
2. **Parallel per-pack isolation:** Connecting 3 packs in parallel through ideal-diode/FET isolation
   allows connecting packs in any order under the 45-min clock without inter-pack surge currents
   and keeps the plane flying if a single pack drops out.
3. **Avionics bus isolation is critical for RPi 5 / SBC reliability:** High-throttle climb draws
   ~30–55 A on the propulsion bus. A dedicated, filtered **5 V / ≥ 5 A BEC** (separate from the ESC
   BEC) prevents voltage-sag reboots of the SBC (which would wipe out Area Recon + Drop) or Pixhawk.

---

## L2 — Subsystem requirements

| ID | Requirement | Parents | Rationale |
|---|---|---|---|
| MAST-L2-PWR-01 | Provide **≥ 240 Wh** installed capacity (scaled up if finalized CAD MTOW > 13 lb loaded) using high-specific-energy commercial cells (≥ 180 Wh/kg) to keep total battery mass ≤ 1.50 kg. | L1-05, L1-21, L1-01 | Closes fixed-wing L1 Appendix B energy budget + 20% reserve while chasing 10 lb weight tier. |
| MAST-L2-PWR-02 | Keep every individually packaged battery pack strictly **≤ 100 Wh** using commercial lithium chemistry (no exotic/experimental cells). | L0-VEH-13, L1-21, L0-VEH-01 | Required for Rapid Response battery points and safety approval. |
| MAST-L2-PWR-03 | Parallel-connect propulsion packs through ideal-diode/FET isolation so packs at slightly different voltages connect safely without surges and a single pack fault never cuts total propulsion. | L1-21, L0-MSN-01 | Eliminates manual voltage-matching delays on the 45-min clock. |
| MAST-L2-PWR-04 | Size conductors, connectors, and C-rating for peak climb current at end-of-discharge sagged voltage (≥ 1.5× peak climb current margin) with wire temperature rise ≤ 30 °C above 43.3 °C ambient. | L2-PRP-03, L1-12 | Ensures safe go-around climb at low SoC in 110 °F Tulsa heat. |
| MAST-L2-PWR-05 | Wrap or color all battery packs brightly for rapid crash identification. | L0-VEH-05 | Explicitly inspected rule. |
| MAST-L2-PWR-06 | Allow hand removal/installation of every pack without tools or structural disassembly in ≤ 15 s/pack using polarity-keyed connectors (e.g., XT60/XT90). | L0-VEH-05, L1-21, L1-03 | Fits inside 180 s tool-free assembly and satisfies non-embedded battery rule. |
| MAST-L2-PWR-07 | Isolate the avionics/compute power rail from propulsion bus transients, supplying clean **5 V / ≥ 5 A** (for SBC + camera + servos) plus dedicated Pixhawk power at ≥ 90% efficiency. | L1-12, L2-PER-20 | Prevents SBC (RPi 5 / Jetson) brownout resets during climbout or go-around. |
| MAST-L2-PWR-08 | Provide redundant power feed to the Pixhawk flight controller so no single regulator failure removes flight control or failsafe execution. | L0-SAF-01, L1-16 | Failsafes require uninterrupted flight-controller power. |
| MAST-L2-PWR-09 | Keep battery pack temperature within manufacturer limits during full discharge at 43.3 °C ambient; monitor and log pack temperature at ≥ 1 Hz. | L1-12, L0-SAF-08 | Early thermal warning and battery health tracking. |
| MAST-L2-PWR-10 | Measure and stream pack voltage, current, and consumed Wh to Pixhawk and GCS at ≥ 2 Hz with ≤ 1% accuracy. | L1-05, L2-GCS-04 | Drives accurate 20% lap-curtailment logic (`MAST-L2-ASW-17`). |
| MAST-L2-PWR-11 | Provide a tool-free, visually obvious physical propulsion power disconnect (arming plug) reachable from outside the propeller arc that cuts motor power while leaving avionics powered. | L1-24, L0-VEH-08 | Explicitly inspected; software disarm is insufficient. |
| MAST-L2-PWR-12 | Maintain hard-copy battery specs, MSDS, disposal procedures, and LiPo-safe bags on site for every pack. | L0-SAF-08 | Mandatory safety inspection gate. |
| MAST-L2-PWR-13 | Complete the entire mission on one battery load (no swapping or charging while on the Mission Clock). | L0-VEH-09 | Explicit rule. |
| MAST-L2-PWR-14 | Strain-relieve and retain all wiring harnesses and connectors so nothing can come loose or depart in flight. | L0-VEH-07, L1-23 | Prevents 10% FOD penalty and in-flight power loss. |

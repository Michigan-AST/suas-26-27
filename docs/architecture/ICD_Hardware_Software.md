# Hardware–Software Interface Control Document (ICD)

**System:** MAST SUAS 2027 Fixed-Wing Aircraft (HTOL) + Ground Control Station
**Purpose:** Single source of truth defining every electrical, mechanical, data, RF, and
operational boundary between Hardware and Software so subsystems integrate without surprises.

---

## 1. Onboard Avionics & Compute Interfaces

| Interface | Endpoints | Physical / Electrical | Protocol / Rate | Key Requirements & Notes |
|---|---|---|---|---|
| **Autopilot ↔ SBC** | Pixhawk (PX4 v1.17.0) ↔ Companion SBC (RPi 5 + AI HAT+ or Jetson Orin Nano) | UART (TELEM2) or USB-C serial | MAVLink v2, **921.6 kbps**, 20–50 Hz, CRC-16 + 13-byte SHA signing | Carries pose, GNSS, pitot wind, battery, mission commands (`MAVSDK v4.1.0`). Zero code changes between SITL (`udpin://`), HITL (`serial://`), and flight. |
| **Camera Data** | Fixed nadir camera (12 MP / 6 mm class) ↔ SBC | CSI ribbon or USB 3.0 | Raw/JPEG frames @ **≥ 2.0 Hz**, ≤ 1/1000 s shutter | Rigid belly nadir mount with passive vibration isolation (> 50 Hz); unobstructed optical cone (no gear/prop/bay door interference). |
| **Camera Time Sync** | Pixhawk AUX / Trigger ↔ Camera Trigger / Strobe | 3.3 V / 5 V GPIO pulse | `CAMERA_IMAGE_CAPTURED` MAVLink timestamp | **Must synchronize image capture to PX4 attitude/GPS within ≤ 20 ms** (`MAST-L2-PER-08`). Linux software timestamps alone are insufficient. |
| **Airspeed / Wind** | Pitot-Static Tube ↔ Pixhawk I2C/CAN | Wing-mounted pitot boom clear of nose prop wash | Differential pressure → PX4 EKF2 wind @ **≥ 5 Hz** | Load-bearing input to the fixed-wing ballistic drop solver (`MAST-L2-GNC-07`). |
| **Payload Release** | Pixhawk Isolated AUX ↔ Belly Payload Bay Latch/Servo | Separate PWM/GPIO output + limit-switch/feedback | Acknowledged release command; **fail-safe retained** on power/signal loss | Isolated from flight-surface/ESC mixer outputs + **ground mechanical safety pin/interlock** (`MAST-L2-PLD-11`). |
| **Remote ID** | Standalone FAA Remote ID Module | 5 V avionics rail + unobstructed sky view | FAA Broadcast (Wi-Fi/BLE) | Independent of Pixhawk firmware (`MAST-L2-GNC-15`). |

---

## 2. Power & Thermal Interface

| Rail / Bus | Supply Spec | Isolation & Protection | Thermal Requirement |
|---|---|---|---|
| **Propulsion Bus** | 3× parallel commercial LiPo packs (each **≤ 100 Wh**, brightly colored, toolless removable) | Per-pack ideal-diode/FET isolation + **physical external arming plug** outside nose prop arc | Conductors rated ≥ 1.5× peak climb current; ≤ 30 °C rise above 43.3 °C ambient |
| **Avionics / Compute Bus** | Dedicated regulated BEC: **5 V / ≥ 5 A** for SBC + camera + servos; redundant Pixhawk power feed | Electrically isolated from propulsion bus voltage transients (`MAST-L2-PWR-07`, `PER-20`) | Total avionics/compute budget **≤ 50 W** (RPi 5 + AI HAT+ ~10–15 W; Jetson ~15–25 W) |
| **Cooling & Structure** | Active SBC cooler + fuselage intake/exhaust ducting | Thermal separation between batteries, ESC, and SBC | Full operation at **43.3 °C (110 °F)** ambient with **zero thermal throttling** and **no load-bearing PLA** (`MAST-L2-AIR-16`) |

---

## 3. RF Band Plan & Communications Interface

| Link | Band | Hardware / Security | Purpose & Constraints |
|---|---|---|---|
| **Telemetry & Image Downlink** | **5.8 GHz** (or 915 MHz C2 backup) | OpenHD Wi-Fi adapter (5–20 Mbps, built-in keypair) + MAVLink v2 SHA signing; ≥ 6 dBi directional ground antenna | Streams ≥ 4 Hz telemetry + optional survey JPEGs to onsite GCS laptop; **image stream independently inhibitable** so C2 never starves. Hardwired from ground radio to GCS. |
| **Safety Pilot RC Radio** | **915 MHz or 2.4 GHz** *(strictly separate band from telemetry)* | Dedicated RC TX/RX with unique binding phrase | Independent manual override (< 200 ms), Safety Pilot RTL, and Flight Termination (`MAST-L2-COM-05`). |
| **Excluded Band** | **462 MHz** | **PROHIBITED** | Reserved for SUAS judge handheld radios (`L0-REG-04`). |
| **Antenna Clearances** | Airborne & Ground | Airborne: ≥ 150 mm from carbon rods & GNSS; Ground mast: **≤ 15 ft** tall | Prevents detuning, GNSS desensitization, and rule violation (`L0-GCS-04`). |

---

## 4. Payload Bay Mechanical–Software Interface (SUAS 2027)

- **Envelope:** Internal/belly bay must fit any undisclosed object up to **11 × 9 × 4 in** and **3.0 lb** inside a universal, toolless judge-separable carrier (`MAST-L2-PLD-02`, `PLD-12`), positioned at the aircraft CG (`MAST-L2-PLD-16`).
- **Ballistic Calibration Handshake:** Hardware characterizes the standardized carrier + ribbon/drag-skirt decelerator across **0.5, 1.5, and 3.0 lb** test weights and provides the empirical terminal velocity curve $V_t(m)$ and latch release delay $t_{\text{mech}}$ to Software's JSON mission config.
- **Setup Workflow:** At Mission Time start, operator weighs the competition object, secures it in the carrier (≤ 60 s), and enters mass $m$ into the GCS config so the drop solver selects the calibrated $V_t(m)$.

---

## 5. Ground Control Station & Deliverable Interface

- **Judge Display (`QGroundControl`):** ≥ 13" screen, **≥ 1000 nits + sun hood**, sleep/dimming disabled, offline basemap, displaying **ground speed in knots**, **altitude in feet AGL**, boundaries, and waypoint circles **< 50 ft** (`L0-GCS-01`–`03`).
- **Engineering Ops View (`Foxglove Studio`):** WebSocket `ws://localhost:8765` ([foxglove_layout.json](../../foxglove_layout.json)) for 3D terrain, planned vs. flown survey, frame footprints, live camera, orthomosaic, `/mission`, and `/targets/declared`.
- **Hybrid Compute Option:** Onboard SBC always retains raw JPEGs + runs raw-frame hiker/color/LZ detection + OpenCV orthomosaic fallback. Onsite GCS workstation (32+ GB RAM) runs **OpenDroneMap** on downlinked/transferred frames for Google-Maps-quality orthomosaics.
- **USB Deliverable Export (`FAT32` / `exFAT`):** 1-click export writing:
  1. `MAST_recon_map.png` (or `.jpg`)
  2. `MAST_recon_report.json` (hiker GPS, shirt/pants/suitcase colors, closest valid helicopter LZ — schema TBD in 2027 Handbook)
  - Verified with `os.fsync()` + read-back checksum + clean OS unmount in **≤ 30 s**.

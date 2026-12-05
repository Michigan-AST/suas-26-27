# SUB-COM — Communications Subsystem (L2, Fixed-Wing / SUAS 2027)

**Scope.** Bidirectional telemetry/image datalink (OpenHD 5.8 GHz or 915 MHz C2), independent
manual RC safety radio, antennas, link encryption/signing, RF band plan, and co-channel interference
resilience.

**Parent L1 requirements.** `MAST-L1-18`, `MAST-L1-16`, `MAST-L1-28`.

---

## Design-driving analysis

1. **Unmanaged RF spectrum is the core threat:** Free-space path loss across the ~1.6 km slant range
   is easy to close, but competitors transmit freely in the same ISM bands with identical hardware
   (`L0-REG-05`). A 15 s outage triggers automatic RTL; a cross-connection to another team's
   autopilot is catastrophic.
2. **Dual-band independence & security:** Our architecture separates the **Telemetry / Video Link**
   (e.g., **OpenHD 5.8 GHz**, 5–20 Mbps, built-in keypair + **MAVLink v2 13-byte SHA signing**)
   from the **Safety Pilot RC Radio** (**915 MHz / 2.4 GHz**, unique binding phrase), ensuring
   single-band jamming cannot simultaneously take out both RTL/FTS command paths. Note: verify
   5.8 GHz link margin over 1.6 km with directional ground antenna and keep any video feed
   independently inhibitable so high-bandwidth video never starves telemetry (`MAST-L2-COM-15`).
3. **Fixed-wing antenna simplicity:** Unlike a tailsitter that rotates 90° between hover and cruise,
   a fixed-wing stays roughly level (±54° bank in turns), making omnidirectional airborne polarization
   much cleaner to place clear of carbon rods and GNSS antennas.

---

## L2 — Subsystem requirements

| ID | Requirement | Parents | Rationale |
|---|---|---|---|
| MAST-L2-COM-01 | Maintain bidirectional C2/telemetry connectivity everywhere within the Flight Boundary (150–400 ft AGL) with no single outage > **5.0 s**. | L1-18, L0-SAF-03 | 3× margin against the 15 s automatic RTL trigger. |
| MAST-L2-COM-02 | Close the telemetry link with ≥ 15 dB margin at 1.6 km slant range (using a directional ground antenna ≥ 6 dBi where appropriate for 5.8 GHz / 915 MHz). | L1-18 | Covers 54° bank turns and rejects off-axis pit interference. |
| MAST-L2-COM-03 | Support frequency hopping or rapid channel selection to relocate away from an interferer discovered at the range. | L0-REG-05, L1-18 | No spectrum management is provided on site. |
| MAST-L2-COM-04 | Enforce unique, non-default network IDs and link-layer encryption / MAVLink v2 SHA signing so cross-connection to another team's aircraft or GCS is impossible. | L0-REG-05, L1-18 | Explicit competition warning. |
| MAST-L2-COM-05 | Keep the Safety Pilot manual RC link physically independent of the telemetry/video link and on a **different frequency band** (e.g., 915 MHz or 2.4 GHz RC vs. 5.8 GHz OpenHD). | L2-GNC-10, L1-16 | Required for independent dual-operator RTL and Flight Termination. |
| MAST-L2-COM-06 | Prohibit any transmission in the **462 MHz** band. | L0-REG-04 | Reserved for judge handheld radios. |
| MAST-L2-COM-07 | Operate all RF devices within FCC-permitted bands/power levels and maintain a printed RF Band Plan (frequency, bandwidth, power per transmitter) for safety inspection. | L0-REG-04, L0-SAF-07 | Mandatory regulatory compliance and self-interference check. |
| MAST-L2-COM-08 | Keep all ground station antennas and masts **≤ 15 ft (4.57 m)** tall. | L0-GCS-04, L1-18 | Explicit rule. |
| MAST-L2-COM-09 | Carry position, groundspeed, AGL altitude, battery, wind, mission phase, and declared hiker/LZ status at rates meeting GCS display specs (≥ 4 Hz). | L0-GCS-02, L2-GCS-02 | Feeds mandatory judge-viewable display. |
| MAST-L2-COM-10 | Display link RSSI and packet-loss rate continuously on the GCS and log onboard at ≥ 1 Hz. | L1-18, L1-14 | Early warning before a 15 s comms-loss RTL triggers. |
| MAST-L2-COM-11 | Ensure zero safety-critical function depends on the telemetry link, internet, or cloud. | L0-SAF-06, L1-28, L2-GNC-14 | All failsafes execute onboard the Pixhawk. |
| MAST-L2-COM-12 | Hardwire ground radio to the GCS console (USB/Ethernet) rather than using wireless ground hops. | L0-REG-05 | Reduces local spectrum congestion and link latency. |
| MAST-L2-COM-13 | Operate all RF transceivers at ambient temperatures up to **43.3 °C (110 °F)** without PA thermal derating or shutdown. | L1-12 | Preserves link margin in Oklahoma heat. |
| MAST-L2-COM-14 | Mount airborne antennas ≥ 150 mm from conductive carbon-fiber rods and GNSS antennas, verifying ≤ 10 dB pattern null across ±55° fixed-wing bank angles. | L2-COM-02, L2-GNC-01 | Prevents carbon shielding and GNSS desensitization. |
| MAST-L2-COM-15 | Verify coexistence with an identical competitor system transmitting within 50 m; make any video/image downlink independently inhibitable so it can never starve C2 telemetry. | L2-COM-03, L2-COM-04, L2-COM-05 | Protects 15 s RTL timer during heavy image transfers or crowded pits. |

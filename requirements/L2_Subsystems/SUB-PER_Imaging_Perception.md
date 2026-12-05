# SUB-PER — Imaging and Perception Subsystem (L2, Fixed-Wing / SUAS 2027)

**Scope.** Fixed downward camera, lens, vibration isolation, hardware trigger sync, onboard capture
storage, orthomosaic generation, stranded hiker detection + attribute classification (shirt, pants,
suitcase colors), medical helicopter LZ scouting, and JSON + map USB export.

**Parent L1 requirements.** `MAST-L1-19`, `MAST-L1-20`, `MAST-L1-12`, `MAST-L1-14`.

---

## Design-driving analysis

1. **Fixed nadir camera (no gimbal):** A conventional fixed-wing flies level along straight survey
   legs (with 40 m lead-ins so wings level out before entering the capture zone). Eliminating a
   gimbal saves **150–250 g** (vital for the 2027 ≤ 10 lb weight target) and removes a mechanical
   failure mode. Frames banked > 22° during turns are automatically skipped (`mapper.py`, `detector.py`).
2. **Resolution & survey geometry:** Over a ~10-acre Search Boundary (e.g., 147 × 262 m) at ≥ 45.7 m
   (150 ft) AGL with a 1/2.3" 12 MP sensor (4056×3040, 1.55 µm pitch) + 6 mm lens (~55.4° HFOV):
   - **GSD = 1.18 cm/px** (well inside 2.0 cm/px target; gives ~144×34 px across a 1.7 m mannequin
     and crisp shirt/pants/suitcase color regions).
   - 70% along-track overlap / 30% sidelap + 15 m edge buffer + 40 m lead-ins at **18 m/s** → ~5
     passes, ~113–150 s total, 1.67 Hz required (**2.0 Hz** capture rate with margin), ≤ 1/1000 s
     shutter (≤ 1.5 px motion smear).
3. **Hybrid onboard + onsite compute strategy:** Full-resolution OpenDroneMap (ODM) on 200×12 MP
   photos can exceed 8 GB RAM and take > 10 min on an onboard SBC (RPi 5 or Jetson Orin Nano).
   Because SUAS rules allow **onsite ground compute** (only internet/cloud is prohibited), raw
   frames are **always saved onboard** (link-loss resilient), onboard SBC (e.g., RPi 5 8 GB +
   Hailo-8L AI HAT+ or Jetson Orin Nano) runs **raw-frame hiker/color/LZ detection + OpenCV
   fallback stitcher**, and survey frames can be downlinked over 5.8 GHz OpenHD (or fast ground
   transfer) to a high-RAM onsite GCS laptop for Google-Maps-quality ODM orthomosaic generation.
4. **Geolocation error budget (≤ 2.2 m RSS vs. 5.0 m req):** Attitude 1° (0.80 m) + GNSS (1.50 m)
   + **< 20 ms hardware time sync** (0.36 m at 18 m/s) + DEM terrain uncertainty (1.50 m) +
   detection centroid (0.12 m) = **2.2 m RSS**. Hardware timestamping is mandatory because Linux
   software jitter (100–200 ms) alone adds 1.8–3.6 m of error.

---

## L2 — Subsystem requirements

| ID | Requirement | Parents | Rationale |
|---|---|---|---|
| MAST-L2-PER-01 | Achieve GSD ≤ 2.0 cm/px at 45.7 m AGL with calibrated lens intrinsics and Brown-Conrady distortion correction applied in the pipeline (`camera.py`). | L1-20, L1-19 | Drives map projection accuracy and clothing/suitcase color clarity. |
| MAST-L2-PER-02 | Mount camera rigidly in a fixed nadir orientation relative to cruise pitch with passive vibration isolation (> 50 Hz attenuation) and no gimbal. | L1-20, L1-01 | Saves 150–250 g toward 10 lb weight target and eliminates gimbal failures. |
| MAST-L2-PER-03 | Sustain **≥ 2.0 Hz** full-resolution capture throughout the survey without dropped frames or buffer overruns. | L1-20 | Covers 1.67 Hz survey trigger geometry with margin. |
| MAST-L2-PER-04 | Hold shutter speed **≤ 1/1000 s** throughout the survey (shutter-priority exposure). | L1-20 | Bounds motion blur to ≤ 1.5 px at 18 m/s for feature matching and stitching. |
| MAST-L2-PER-05 | Hold exposure consistent within **≤ 1/3 stop** across adjacent frames (lock/damp auto-exposure & white balance). | L1-20, L0-MAP-06 | Prevents mosaic brightness banding and stabilizes shirt/pants/suitcase color classification. |
| MAST-L2-PER-06 | Cap survey groundspeed at **≤ 18 m/s** (`fly_survey` via `DO_CHANGE_SPEED`). | L1-20, L2-PER-03 | Caps trigger rate and motion smear. |
| MAST-L2-PER-07 | Provide ≥ 70% along-track overlap and ≥ 30% sidelap over the entire Search Boundary + **15 m edge buffer**, with 40 m level-wing lead-ins and unobstructed camera FOV. | L1-20 | Prevents missing edge coverage and banked-wing distortion. |
| MAST-L2-PER-08 | Tag every frame with EXIF GPS and manifest pose/timestamp synced to PX4 within **≤ 20 ms** via hardware trigger (`CAMERA_IMAGE_CAPTURED`), not application-layer software clock alone. | L1-19, L1-20 | Controls dominant geolocation and projection error term. |
| MAST-L2-PER-09 | Generate the georeferenced orthomosaic strictly onboard or on onsite team hardware (ODM primary / OpenCV DEM-projected feather-blended fallback) with zero operator intervention and zero internet/cloud dependency. | L1-20, L1-14, L1-28 | Meets 2-operator autonomy and onsite independence rules. |
| MAST-L2-PER-10 | Complete orthomosaic and JSON report generation within **≤ 60 s of touchdown** so deliverables submit inside the 45-min clock. | L1-20, L0-MSN-02, L0-PEN-01 | Avoids 0.5%/s overtime penalty. |
| MAST-L2-PER-11 | Write the orthomosaic (`.png`/`.jpeg` with team name in filename) and **SUAS 2027 JSON report** to a judge USB drive (`FAT32`/`exFAT`) with `fsync` + read-back verification in **≤ 30 s**. | L0-MAP-01, L0-MAP-02 | Prevents silent corrupted/partial USB writes on a 30%-weight deliverable. |
| MAST-L2-PER-12 | Detect the **stranded hiker (mannequin)** and **nearby suitcase** within the Search Boundary on raw frames with ≥ 95% confidence on accepted declarations. | L1-19, L0-MAP-06 | Updated for SUAS 2027 (replaces 2026 mannequin + tent pair). |
| MAST-L2-PER-13 | Train and validate hiker detection across prone, supine, face-down, and seated poses with up to 50% occlusion by vegetation, vehicles, or debris at 1.0–2.5 cm/px. | L0-MAP-06, L0-SDD-10 | Pose and partial occlusion are the primary real-world detection failure modes. |
| MAST-L2-PER-14 | Reject debris false positives by requiring spatial association across **≥ 3 distinct frames** (within 8 m cluster radius) before declaring a target. | L1-19 | Cheap, high-reliability false-positive filter; refines centroid geolocation. |
| MAST-L2-PER-15 | Geolocate the declared hiker and selected helicopter LZ to **≤ 5.0 m** in WGS-84 via DEM-aware ray projection (`geo.py`) and publish at ≥ 1 Hz. | L1-19, L1-17 | Feeds both the 2027 JSON report and the fixed-wing ballistic drop solver. |
| MAST-L2-PER-16 | Complete raw-frame detection, attribute classification, and geolocation within **≤ 30 s** after survey completion using local model weights only (no runtime network). | L1-14, L1-28, L0-MSN-01 | Supplies hiker GPS in time for immediate delivery pass without burning schedule margin. |
| MAST-L2-PER-17 | Retain all raw captured frames and `manifest.jsonl` in onboard non-volatile storage so an RF link failure can never lose the Area Reconnaissance deliverable. | L1-18, L1-20 | Decouples 30% of mission score from RF link reliability. |
| MAST-L2-PER-18 | Sustain capture, detection, and background workload at **43.3 °C (110 °F)** ambient with active cooling/airflow and zero thermal throttling, logging SoC junction temperature. | L1-12 | Prevents silent compute slowdowns during Recon or Drop. |
| MAST-L2-PER-19 | Use airborne imaging sensors only; no ground-based camera substitution. | L0-MAP-05 | Explicit rule. |
| MAST-L2-PER-20 | Power camera and SBC from an electrically isolated avionics BEC (e.g., 5 V/5 A dedicated rail), protected against propulsion transients. | L1-12, L2-PWR-07 | Prevents mid-flight SBC brownout resets during high-throttle climbs. |
| MAST-L2-PER-21 | **NEW (2027):** Classify the stranded hiker's **shirt color**, **pants color**, and **nearby suitcase color** across multi-frame crops under outdoor lighting variations, with white-balance normalization. | L1-19, L0-MAP-06 | Required fields in the 2027 Area Reconnaissance JSON report. |
| MAST-L2-PER-22 | **NEW (2027):** Identify valid medical helicopter landing zones (clear of trees, vehicles, debris, steep DEM slopes, and boundary edges) and automatically select the **valid LZ closest to the declared hiker**, outputting a schema-validated JSON report. | L1-19, L1-20, L0-MAP-07 | Core new 2027 Area Reconnaissance scoring requirement (verify exact LZ clearance radius/slope rules in 2027 Handbook). |

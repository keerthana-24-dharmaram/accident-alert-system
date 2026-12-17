# AI-Based Road Accident Detection & Emergency Alert System — live demo

This repository is the **deployment package** (Render, free plan). The full source code, training
notebook and documentation are in the project folder `AccidentAlertSystem/`.

* **Admin console** (`/console/`) – upload a CCTV video; the optical-flow motion model decides whether it
  shows an accident and alerts the nearest police station and hospital.
* **Alert app** (`/app/`) – police / hospital receive the alert **instantly** (WebSocket) with the evidence
  frame, time and distance, and update its status (acknowledged → en route → on scene → resolved).
* Sample CCTV clips to try are linked on the home page (`/`). API docs: `/docs`.

| App | Login |
|---|---|
| Admin console | `admin` / `SAKE_4EVER` |
| Alert app – police | `police1` / `SAKE_4EVER` |
| Alert app – hospital | `hospital1` / `SAKE_4EVER` |

**Free-plan notes:** 512 MB RAM is too small for PyTorch, so this deployment runs the motion-only model
(camera-held-out CV ROC-AUC 0.76). The full YOLOv8 + Random Forest model (0.80) runs in the Colab notebook.
The service sleeps after 15 minutes without visitors (first visit then takes about a minute) and the demo
database resets on every restart.

Demo data only (Hyderabad locations, demo passwords). All alerts are automated detections and require human
verification.

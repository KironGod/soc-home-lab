# SOC Home Lab — Linux Detection and Incident Investigation

A VMware-based SOC home lab using Kali Linux, Ubuntu, Splunk Enterprise, UFW, and auditd to generate, ingest, detect, and investigate security events.

## Environment

- **Kali Linux attacker:** `192.168.40.129`
- **Ubuntu monitored host / Splunk server:** `192.168.40.128`
- **Splunk indexes:** `linux_auth`, `linux_system`, `linux_audit`, `linux_network`
- **Network telemetry:** UFW
- **Host audit telemetry:** auditd

## What This Project Demonstrates

- Linux log onboarding and Splunk index design
- UFW and auditd telemetry collection
- SPL field extraction, aggregation, thresholding, and correlation
- SSH brute-force detection
- Authentication failure-to-success correlation
- Network-service discovery / port-scan detection
- Cron persistence monitoring
- Multi-source incident reconstruction
- MITRE ATT&CK mapping and SOC-style incident documentation

## SOC-LAB-001

The primary case study reconstructs an authorized lab simulation:

**Network reconnaissance → SSH brute force → successful authentication → post-login activity → privilege-related activity → cron persistence**

Mapped ATT&CK techniques:

- **T1046 — Network Service Discovery**
- **T1110 — Brute Force**
- **T1053.003 — Scheduled Task/Job: Cron**

See [`docs/SOC-LAB-001.md`](docs/SOC-LAB-001.md) for the incident report.

## Detection Content

The `detections/` directory contains the SPL used for the main detections and investigation timeline. Thresholds are intentionally lab-tuned and should be baselined before production use.

## Evidence

- `screenshots/` contains a curated set of visual evidence.
- `evidence/raw/` contains selected command and configuration outputs supporting the build and validation process.
- `configs/` contains the Splunk/UFW configuration used to onboard telemetry.

## Safety / Scope

All attack simulation was performed against systems owned and controlled inside an isolated VMware lab. The project is intended for defensive monitoring, detection engineering, and incident-response practice.

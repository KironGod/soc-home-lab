# Project Phase Overview

## Phase 1 — Lab Baseline and Networking
Established the Kali Linux attacker VM and Ubuntu monitored/Splunk VM, verified addressing, routing, connectivity, and time synchronization.

## Phase 2 — Splunk Deployment
Validated Splunk Enterprise access and created the Linux-focused indexes used by the lab.

## Phase 3A — Core Linux Log Ingestion
Ingested `/var/log/auth.log` and `/var/log/syslog` into `linux_auth` and `linux_system` and validated SSH, sudo, and custom log events.

## Phase 3B — Linux Audit Monitoring
Added auditd telemetry for identity changes, privilege activity, permission changes, SSH-related execution, cron persistence, and other security-relevant activity.

## Phase 3C — UFW Network Telemetry
Enabled and validated UFW logging, restricted inbound lab services to the SOC subnet, and ingested `/var/log/ufw.log` into `linux_network`.

## Phase 4 — Detection and Investigation
Built and validated detections for SSH brute force, authentication failure followed by success, port scanning, and cron-based persistence. Correlated network, authentication, audit, and system telemetry into SOC-LAB-001.

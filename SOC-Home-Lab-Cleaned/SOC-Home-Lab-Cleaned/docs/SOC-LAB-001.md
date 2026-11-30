# INCIDENT REPORT — SOC-LAB-001

**Title:** SSH Brute Force Followed by Successful Authentication  
**Severity:** High (Simulated)  
**Source IP:** 192.168.40.129  
**Destination IP:** 192.168.40.128  
**Service:** SSH / TCP 22  
**Target Account:** soc-test  

## Summary

Network reconnaissance originating from `192.168.40.129` was observed against the Ubuntu server at `192.168.40.128`. The source contacted multiple TCP destination ports within a short period, satisfying the lab-defined detection threshold for possible port scanning.

The reconnaissance included TCP/22, corresponding to the SSH service that was subsequently targeted, as well as TCP/8000 and TCP/8089, which were associated with Splunk services in the lab environment.

Following reconnaissance, multiple failed SSH authentication attempts were detected from `192.168.40.129` against the `soc-test` account. The authentication activity exceeded the configured brute-force detection threshold of 10 failed attempts within five minutes.

A successful SSH authentication was subsequently observed from the same source IP against the same account.

Post-authentication investigation identified account activity, privilege-related activity, and creation of a scheduled cron job used to simulate persistence.

Correlation of UFW network telemetry, Linux authentication logs, auditd telemetry, and Linux system logs established the following sequence:

**Network reconnaissance → SSH brute-force attempts → successful SSH authentication → post-login activity → privilege-related activity → simulated scheduled-task persistence**

## Reconnaissance Analysis

UFW network telemetry showed activity from `192.168.40.129` targeting multiple destination ports on `192.168.40.128`.

The activity included probes against:

- TCP/22 — SSH
- TCP/8000 — Splunk Web
- TCP/8089 — Splunk management service
- Additional TCP ports observed during the reconnaissance scan

The reconnaissance activity occurred before the SSH password attack and included the SSH service that was later targeted by repeated authentication attempts.

This activity was mapped to **MITRE ATT&CK T1046 — Network Service Discovery**.

## Authentication Analysis

Linux authentication telemetry showed repeated failed SSH login attempts targeting the `soc-test` account from `192.168.40.129`.

The number of failures exceeded the lab detection threshold of:

**10 failed authentication attempts within five minutes**

A successful SSH authentication was later observed from the same source IP against the same account.

This sequence increased the severity of the activity from a suspected brute-force attempt to a simulated potential account compromise.

The authentication activity was mapped to **MITRE ATT&CK T1110 — Brute Force**.

## Post-Authentication Activity

Following the successful SSH login, additional activity associated with the test account was investigated.

Observed activity included:

- SSH session establishment
- Normal post-login commands
- Privilege-related activity involving `sudo`
- Creation of a scheduled cron job
- Execution of the `SOC_LAB_PERSISTENCE_TEST` logging event

The cron job was intentionally created as part of the authorized lab simulation and did not execute a malicious payload.

The scheduled-task activity was mapped to **MITRE ATT&CK T1053.003 — Scheduled Task/Job: Cron**.

## Evidence Sources

- UFW network telemetry
- Linux SSH authentication logs
- auditd telemetry
- Linux system logs
- Splunk searches and correlation reports
- Port-scan detection results
- SSH brute-force detection results
- Authentication failure-to-success correlation
- Incident timeline correlation search

## MITRE ATT&CK Mapping

| Technique | Description | Observed Activity |
|---|---|---|
| **T1046** | Network Service Discovery | Multiple TCP destination ports probed during reconnaissance |
| **T1110** | Brute Force | Repeated SSH authentication failures |
| **T1053.003** | Scheduled Task/Job: Cron | Cron job created during simulated post-compromise activity |

## Incident Timeline

The correlated telemetry established the following attack sequence:

1. `192.168.40.129` initiated network reconnaissance against `192.168.40.128`.
2. Multiple TCP services were identified or probed, including SSH on TCP/22.
3. Repeated SSH authentication failures were observed against the `soc-test` account.
4. The configured brute-force detection threshold was exceeded.
5. A successful SSH authentication occurred from the same source IP.
6. An SSH session was established.
7. Post-login and privilege-related activity was observed.
8. A cron job was created to simulate persistence.
9. The scheduled job generated the `SOC_LAB_PERSISTENCE_TEST` event.

## Disposition

**Confirmed simulated malicious activity — authorized SOC lab exercise.**

The activity was intentionally generated in an isolated VMware lab environment for detection engineering, security monitoring, and incident-response training.

## Recommended Response

In a production environment, recommended response actions would include:

- Disable or temporarily lock the affected account.
- Reset affected account credentials.
- Terminate suspicious active SSH sessions.
- Investigate all activity associated with the source IP.
- Determine whether other user accounts were targeted.
- Review privilege-related activity following authentication.
- Investigate potential persistence mechanisms.
- Remove unauthorized scheduled tasks.
- Review affected systems for additional indicators of compromise.
- Search other monitored systems for activity associated with the same source IP.
- Preserve relevant authentication, network, audit, and system telemetry for further investigation.

## Conclusion

The simulated incident demonstrated the ability to correlate multiple Linux telemetry sources within Splunk to reconstruct an intrusion sequence.

The investigation identified reconnaissance activity, repeated SSH authentication failures, successful authentication, post-login activity, privilege-related events, and scheduled-task persistence.

The exercise demonstrated practical experience with log ingestion, SPL detection development, network and authentication analysis, event correlation, MITRE ATT&CK mapping, incident reconstruction, and SOC-style documentation.
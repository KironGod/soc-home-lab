# Cleanup and Portfolio Review

## What was changed

The uploaded archives were consolidated into one portfolio-oriented project. The original uploads were not modified.

### Removed from the cleaned copy

- Empty `Lab Writeup1.txt`.
- Vim swap file `.SOC-Lab-Phase-3B-Linux-Audit-Monitoring.md.swp`.
- Empty evidence files.
- Exact duplicate UFW status/rule/event exports.
- Exact duplicate screenshots (`group_changes.png` and `user_del_user_add.png`).
- Splunk login-screen screenshot and repetitive early search screenshots that did not demonstrate a unique capability.
- Multiple redundant SSH, sudo, marker, and test screenshots superseded by stronger Phase 3B/3C and investigation evidence.
- MITRE website screenshots; ATT&CK mappings are documented as text instead.

### Naming fixes

- Corrected the Phase 3B document heading from `Phase 2B` to `Phase 3B`.
- Renamed screenshots to lowercase/consistent descriptive portfolio names.
- Replaced ambiguous names such as `Timelien.png`, `Screenshot 2026-11-15 225025.png`, and `FailedPWDCHeck.png` with purpose-based names in the cleaned structure.

## Strongest evidence retained

- Kali and Ubuntu network configuration and connectivity.
- Splunk Linux index configuration.
- auditd rules/keys and validated identity/privilege activity.
- Hydra SSH simulation.
- SSH brute-force detection.
- Port-scan detection.
- Failure-to-success correlation.
- UFW network telemetry.
- Cron persistence simulation and detection.
- SSH session reconstruction.
- SOC-LAB-001 incident report.

## Still worth adding

Two screenshots would materially improve the public portfolio:

1. **A clean Nmap terminal screenshot** showing the controlled scan against `192.168.40.128` before the Splunk port-scan detection.
2. **A final SOC dashboard screenshot** with the strongest panels arranged cleanly.

A separate screenshot merely showing VMware with both VMs powered on is optional; the existing Kali/Ubuntu/network screenshots already prove the environment. If you add one, keep only one clean overview image.

## Public-release review

Before publishing, review screenshots and raw evidence for personal hostnames/usernames you may not want public. The private RFC1918 IP addresses are not sensitive by themselves. Avoid publishing credentials, tokens, browser autofill, real external account data, or unrelated desktop notifications.

## Recommended GitHub presentation order

1. README overview
2. Architecture/environment
3. Telemetry onboarding
4. Detection content
5. SOC-LAB-001 case study
6. Curated screenshots
7. Raw supporting evidence/configuration

The cleaned copy intentionally favors evidence that proves a distinct skill instead of preserving every development screenshot.

# Phase 3B — Linux Audit Monitoring

## Objective

Implement Linux audit telemetry for identity changes, privilege
activity, persistence mechanisms, configuration changes and
permission modifications.

## Environment

- VMware Workstation Pro
- Kali Linux attacker VM
- Ubuntu monitored VM
- Ubuntu IP: 192.168.40.128
- Splunk Enterprise
- Splunk service account: splunk
- Audit service: auditd

## Splunk Index

linux_audit

## Log Source

/var/log/audit/audit.log

## Monitored Activity

- Identity files
- User and group management
- Sudo configuration
- SSH configuration
- Cron persistence
- Systemd changes
- Privilege commands
- chmod execution
- chown execution

## Technical Decisions

- Splunk runs as a dedicated account.
- The splunk account uses adm group membership for log access.
- Audit rules are stored in /etc/audit/rules.d/.
- Lab-specific Splunk configuration is stored in a custom app.
- Executable paths were resolved before rules were finalized.
- The noisy Rust coreutils chgrp rule was removed.

## Validation

Describe each generated event and the corresponding audit key.

## Troubleshooting

Document:
- Splunk disk threshold
- Virtual-disk expansion
- sudo-rs executable resolution
- GNU chmod and chown executable paths
- Rust coreutils inode sharing
- chgrp false positives
- Historical events remaining after rule removal

## Detection Engineering Lessons

- Validate platform-specific command paths.
- Correlate Linux Audit records by shared event ID.
- Use auid to identify the original logged-in user.
- Tune rules based on false-positive behavior.
- Separate current validation from historical indexed noise.

## Evidence

List each screenshot and saved command output.

## Final Status

Phase 3B completed and validated.

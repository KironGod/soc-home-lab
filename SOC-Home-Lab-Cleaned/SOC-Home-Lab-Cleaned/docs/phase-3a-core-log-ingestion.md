# Phase 3A — Core Linux Log Ingestion

## Objective

Configure Splunk Enterprise to ingest Ubuntu authentication and system logs.

## Data Sources

- /var/log/auth.log
- /var/log/syslog

## Splunk Indexes

- linux_auth
- linux_system
- linux_audit
- linux_network

## Validation Activities

- Successful SSH login
- Failed SSH login
- Invalid-user SSH attempt
- sudo command execution
- Custom syslog marker

## Results

Splunk successfully ingested Ubuntu authentication and system events. Events contained accurate timestamps, host values, source paths, sourcetypes, usernames, and remote source IP addresses where applicable.

## Lessons Learned

- Splunk stops searches when free disk space falls below its safety threshold.
- The Ubuntu VM disk was expanded from 20 GB to 80 GB.
- Linux log permissions were handled through the adm group instead of running Splunk as root.
- TCP connection attempts are not automatically visible without firewall or network telemetry.

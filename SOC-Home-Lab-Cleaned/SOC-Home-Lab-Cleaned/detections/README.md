# Detection Notes

These SPL searches were validated in the lab and are intentionally tuned to the available telemetry.

- `ssh-brute-force.spl`: 10 or more failed SSH attempts within 5 minutes.
- `failure-followed-by-success.spl`: 10 or more failures plus at least one successful authentication for the same source/user pair.
- `port-scan.spl`: 5 or more distinct destination ports within 1 minute. This threshold was lowered during validation because UFW did not record every generated probe; it is a **lab-tuned threshold**, not a production recommendation.
- `cron-persistence.spl`: searches auditd data for the lab's cron/persistence audit keys and crontab activity.
- `incident-timeline.spl`: correlates network, authentication, audit, and system events for SOC-LAB-001.

Production use would require baselining, false-positive analysis, and environment-specific tuning.

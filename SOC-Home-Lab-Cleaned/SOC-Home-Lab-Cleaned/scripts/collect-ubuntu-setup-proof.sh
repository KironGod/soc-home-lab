#!/usr/bin/env bash

# SOC Home Lab - Ubuntu Setup Proof Collector
# Collects environment, network, SSH, firewall, and Splunk evidence.
# This script does not intentionally modify system configuration.

set -u

TIMESTAMP="$(date +'%Y-%m-%d_%H-%M-%S')"
EVIDENCE_DIR="$HOME/soc-home-lab/evidence"
OUTPUT_FILE="$EVIDENCE_DIR/ubuntu-setup-proof-$TIMESTAMP.txt"

mkdir -p "$EVIDENCE_DIR"

# Preserve normal output on the terminal while also saving it.
exec > >(tee "$OUTPUT_FILE") 2>&1

section() {
    printf '\n'
    printf '%*s\n' 78 '' | tr ' ' '='
    printf ' %s\n' "$1"
    printf '%*s\n' 78 '' | tr ' ' '='
}

run_check() {
    local description="$1"
    shift

    echo
    echo "[CHECK] $description"
    echo "[COMMAND] $*"
    echo

    "$@"
    local result=$?

    if [[ $result -eq 0 ]]; then
        echo
        echo "[PASS] Command completed successfully."
    else
        echo
        echo "[INFO] Command exited with status $result."
        echo "       This may be normal if the service or file is not configured."
    fi

    return 0
}

section "SOC ANALYST HOME LAB — UBUNTU SETUP PROOF"

echo "Collection time: $(date --iso-8601=seconds)"
echo "Evidence file: $OUTPUT_FILE"
echo "Current user: $(whoami)"

section "1. SYSTEM IDENTITY"

run_check "Hostname" hostname
run_check "Hostname and operating-system information" hostnamectl
run_check "Linux distribution information" cat /etc/os-release
run_check "Kernel version" uname -a
run_check "System architecture" uname -m

section "2. SYSTEM RESOURCES"

run_check "CPU core count" nproc
run_check "Memory availability" free -h
run_check "Root filesystem capacity" df -h /
run_check "All mounted filesystems" df -h

section "3. NETWORK CONFIGURATION"

run_check "Brief interface and IP-address listing" ip -br addr
run_check "Routing table" ip route
run_check "DNS resolver configuration" cat /etc/resolv.conf

DEFAULT_GATEWAY="$(ip route 2>/dev/null | awk '/default/ {print $3; exit}')"

if [[ -n "${DEFAULT_GATEWAY:-}" ]]; then
    run_check "Default-gateway connectivity ($DEFAULT_GATEWAY)" \
        ping -c 4 "$DEFAULT_GATEWAY"
else
    echo "[INFO] No default gateway was detected."
fi

run_check "Internet routing test using 1.1.1.1" ping -c 4 1.1.1.1
run_check "Internet and DNS test using google.com" ping -c 4 google.com

section "4. TIME SYNCHRONIZATION"

run_check "System time and NTP state" timedatectl
run_check "Current system date" date

section "5. SSH SERVICE"

if systemctl list-unit-files 2>/dev/null | grep -q '^ssh\.service'; then
    run_check "SSH service state" systemctl status ssh --no-pager
    run_check "SSH enablement state" systemctl is-enabled ssh
    run_check "SSH active state" systemctl is-active ssh
else
    echo "[INFO] ssh.service was not found."
fi

run_check "TCP port 22 listening state" \
    bash -c "sudo ss -tulpn | grep ':22' || true"

section "6. LISTENING PORTS AND RUNNING SERVICES"

run_check "All listening network sockets" sudo ss -tulpn
run_check "Running systemd services" \
    systemctl --type=service --state=running --no-pager

section "7. FIREWALL STATUS"

if command -v ufw >/dev/null 2>&1; then
    run_check "UFW firewall status" sudo ufw status verbose
else
    echo "[INFO] UFW is not installed."
fi

section "8. SPLUNK INSTALLATION"

if dpkg-query -W -f='${Status}\n' splunk 2>/dev/null \
    | grep -q "install ok installed"; then
    run_check "Splunk package status" dpkg --status splunk
else
    echo "[INFO] The Splunk Debian package was not detected by dpkg."
fi

if id splunk >/dev/null 2>&1; then
    run_check "Splunk service account" id splunk
else
    echo "[INFO] The splunk operating-system account does not exist."
fi

if [[ -d /opt/splunk ]]; then
    run_check "Splunk installation-directory ownership" \
        sudo ls -ld /opt/splunk

    if [[ -x /opt/splunk/bin/splunk ]]; then
        run_check "Splunk version" sudo /opt/splunk/bin/splunk version
        run_check "Splunk process status" sudo /opt/splunk/bin/splunk status
    else
        echo "[INFO] /opt/splunk/bin/splunk is not executable."
    fi
else
    echo "[INFO] /opt/splunk was not found."
fi

section "9. SPLUNK SYSTEMD SERVICE"

if systemctl list-unit-files 2>/dev/null | grep -qi '^Splunkd\.service'; then
    run_check "Splunk boot enablement" systemctl is-enabled Splunkd
    run_check "Splunk active state" systemctl is-active Splunkd
    run_check "Splunk service identity" \
        systemctl show Splunkd -p User -p Group
    run_check "Splunk systemd status" \
        systemctl status Splunkd --no-pager
else
    echo "[INFO] Splunkd.service is not currently registered with systemd."
fi

section "10. SPLUNK NETWORK SERVICES"

run_check "Splunk Web and management ports" \
    bash -c "sudo ss -tulpn | grep -E ':8000|:8089' || true"

if command -v curl >/dev/null 2>&1; then
    run_check "Local Splunk Web HTTP response" \
        curl --max-time 10 -I http://127.0.0.1:8000
else
    echo "[INFO] curl is not installed."
fi

section "11. PROJECT DIRECTORY"

run_check "SOC home-lab directory structure" \
    bash -c "find '$HOME/soc-home-lab' -maxdepth 2 -type d | sort"

section "12. RECENT AUTHENTICATION ACTIVITY"

if [[ -r /var/log/auth.log ]]; then
    run_check "Last 25 authentication-log entries" \
        tail -n 25 /var/log/auth.log
else
    echo "[INFO] /var/log/auth.log is not readable by the current user."
    echo "       Attempting access through sudo..."
    run_check "Last 25 authentication-log entries using sudo" \
        sudo tail -n 25 /var/log/auth.log
fi

section "COLLECTION COMPLETE"

echo "Ubuntu proof collection completed at: $(date --iso-8601=seconds)"
echo
echo "Saved evidence:"
echo "$OUTPUT_FILE"
echo
echo "Review the file before uploading it to GitHub."
echo "Check for usernames, IP addresses, or other information you prefer to redact."

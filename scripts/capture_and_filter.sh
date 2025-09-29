#!/bin/bash
# Safe Wireshark capture & filter script (writes inside project root)

# Get project root (one level above scripts folder)
SCRIPT_DIR="$(dirname "$(readlink -f "$0")")"
PROJECT_ROOT="$(dirname "$SCRIPT_DIR")"

IFACE="eth0"   # change if your active interface is different (check with: tshark -D)

echo "[*] Project root: $PROJECT_ROOT"
echo "[*] Capturing 60 seconds of traffic on $IFACE..."
tshark -i "$IFACE" -a duration:60 -w "$PROJECT_ROOT/capture.pcap"

echo "[*] Exporting HTTP packets..."
tshark -r "$PROJECT_ROOT/capture.pcap" -Y "http" -w "$PROJECT_ROOT/http_only.pcap"

echo "[*] Exporting DNS packets..."
tshark -r "$PROJECT_ROOT/capture.pcap" -Y "dns" -w "$PROJECT_ROOT/dns_only.pcap"

echo "[*] Exporting TCP packets..."
tshark -r "$PROJECT_ROOT/capture.pcap" -Y "tcp" -w "$PROJECT_ROOT/tcp_only.pcap"

echo "[*] Protocol Summary:"
tshark -r "$PROJECT_ROOT/capture.pcap" -q -z io,phs

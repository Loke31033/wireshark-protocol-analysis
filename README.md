# Wireshark Protocol Analysis Lab

This project demonstrates how to capture live network traffic using **Wireshark / tshark**, filter by protocol, export `.pcap` files, and summarize findings.  
Completed on **Kali Linux** as part of a networking & cybersecurity lab.

---

## 📌 Steps Performed

1. Installed Wireshark & tshark  
2. Captured traffic for 60 seconds  
3. Filtered packets by protocol (HTTP, DNS, TCP)  
4. Exported filtered packets  
5. Verified protocols via statistics  

---

## 📂 Files

- `capture.pcap` → full 60s capture  
- `http_only.pcap` → only HTTP packets  
- `dns_only.pcap` → only DNS packets  
- `tcp_only.pcap` → only TCP packets  
- `summary.md` → lab report  
- `scripts/capture_and_filter.sh` → automation script

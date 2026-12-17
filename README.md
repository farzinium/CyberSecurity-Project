# CyberSecurity — SBU Fall 2026

Course project for the Cybersecurity class at Shahid Beheshti University (SBU), Fall 2026.

This repository contains practical cybersecurity experiments focused on network reconnaissance, host discovery, port scanning, and network traffic analysis.

## Project Overview

The project explores different network scanning techniques in a controlled laboratory environment. The primary goal is to understand how scanning tools interact with network hosts and how their traffic patterns can be identified and analyzed using Wireshark.

The experiments are conducted using Nmap and Wireshark on an isolated, authorized test network.

## Laboratory Environment

| Component | Configuration |
|---|---|
| Attacker Machine | Ubuntu Linux |
| Target Machine | Windows |
| Attacker IP | `192.168.1.197` |
| Target IP | `192.168.1.199` |
| Network | `192.168.1.0/24` |
| Network Interface | `wlo1` |
| Scanning Tool | Nmap |
| Traffic Analyzer | Wireshark |

### Tools

- **Nmap:** Network discovery and port scanning.
- **Wireshark:** Packet capture and network traffic analysis.
- **Ubuntu:** Scanning environment.
- **Windows:** Target machine.

## Project Phases

### Phase 1 — ICMP Ping Scan

**Objective:** Discover active hosts on the network using ICMP Echo Requests.

This phase focuses on host discovery and understanding ICMP request/response behavior.

Topics covered:
- ICMP Echo Request and Echo Reply.
- Host availability detection.
- Packet inspection using Wireshark.

Wireshark display filter:

```text
icmp
```

### Phase 2 — TCP SYN Scan

**Objective:** Investigate TCP ports and understand the behavior of SYN-based scanning.

This phase examines TCP connection establishment and the differences between open, closed, and filtered ports.

Topics covered:
- TCP SYN scanning.
- TCP flags and connection behavior.
- Port state identification.
- Packet analysis using Wireshark.

Wireshark display filter:

```text
tcp
```

### Phase 3 — TCP Connect Scan

**Objective:** Analyze TCP Connect scanning and compare its behavior with TCP SYN scanning.

Topics covered:
- TCP three-way handshake.
- Full TCP connection establishment.
- Differences between SYN and Connect scans.
- Comparison of network traffic patterns.

Wireshark display filter:

```text
tcp.port == 8000
```

## Initial Observations

During the initial network discovery and TCP scanning experiments, the following results were observed on the Windows target:

| Port | State | Service |
|---|---|---|
| 5357/tcp | Open | wsdapi |
| 8000/tcp | Open | http-alt |
| Other scanned ports | Filtered | — |

A temporary HTTP server was used on port `8000` to provide a controlled service for the scanning experiments.

## Repository Structure

```text
CyberSecurity-Project/
│
├── README.md
│
├── phase1/
│   └── ...
│
├── phase2/
│   └── ...
│
└── phase3/
    └── ...
```

Each phase is maintained in its corresponding Git branch:

- `phase1`
- `phase2`
- `phase3`

The `main` branch serves as the primary project branch.

## Safety Notice

All experiments are conducted exclusively in an authorized and controlled laboratory environment.

The project is intended for educational purposes, focusing on understanding network protocols, scanning techniques, and traffic analysis.

No unauthorized systems are targeted, and no destructive or malicious activities are intended.

## Author

**Farzin**

Shahid Beheshti University  
Cybersecurity — Fall 2026

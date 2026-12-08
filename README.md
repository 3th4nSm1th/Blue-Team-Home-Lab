# Blue Team Home Lab

A segmented blue team lab built on Proxmox, OPNsense and open-source security tooling. I use it for four kinds of work: detection engineering, purple teaming, threat hunting and incident response.

| Discipline | What I do in the lab | Where it lives |
| --- | --- | --- |
| Detection engineering | Write Sigma, Wazuh and Suricata detections, map them to MITRE ATT&CK, and prove each one fires against a real attack | [detections](detections) |
| Purple teaming | Emulate adversary techniques with Kali, Caldera and Atomic Red Team, then measure what the defenses caught and missed | [purple-team](purple-team) |
| Threat hunting | Run hypothesis-driven hunts across endpoints and network traffic with Velociraptor, Security Onion and Wazuh | [threat-hunting](threat-hunting) |
| Incident response | Work incidents end to end, from first alert through scoping, evidence collection, containment and recovery | [incident-response](incident-response) |

![Architecture](docs/img/architecture.png)

## Status

**Initial build, December 2026.** The network, compute and security stack are in place. Detections, exercises and hunts are added over time; the [build log](docs/build-log.md) records each step with dates.

### Built

- [x] Omada VLANs, switch trunks, mirror session and lab-to-home isolation
- [x] Proxmox VE on the HP EliteDesk and the i3
- [x] OPNsense firewall with Suricata routing the SEC, CORP and ATTACK segments
- [x] Active Directory domain with Windows 11 endpoints, Sysmon and audit logging
- [x] Wazuh and Velociraptor on i5 #2
- [x] Security Onion on i5 #1 receiving mirrored traffic
- [x] Kali on the ThinkPad and Caldera on the i3

### Roadmap

- [ ] First detections in [detections](detections)
- [ ] First purple-team exercise written up in [purple-team](purple-team)
- [ ] Threat-hunting playbooks and custom Velociraptor artifacts in [threat-hunting](threat-hunting)
- [ ] Incident response playbooks and case write-ups in [incident-response](incident-response)

## What's in the lab

| Layer | Components |
| --- | --- |
| Internet and home network | ISP internet connection, TP-Link Omada gateway, Omada switch and two Omada access points |
| Lab network | Lab isolated on VLAN 50 behind an OPNsense firewall with Suricata, segmented into SEC, CORP and ATTACK |
| Compute | Two Proxmox VE nodes: HP EliteDesk (4 CPU, 32 GB, 1 TB) and an i3 mini PC (16 GB) |
| Security boxes | Two i5 mini PCs (16 GB each): Security Onion with a USB sniffing NIC, and Wazuh + Velociraptor |
| Attacker | ThinkPad running Kali Linux |
| Victims | Windows Server 2025 domain controller, three Windows 11 endpoints, Ubuntu web server, vulnerable Linux host |
| Host telemetry | Sysmon, advanced audit policy, PowerShell logging, Wazuh SIEM/XDR, Velociraptor |
| Network telemetry | Security Onion (Zeek, Suricata, full packet capture) fed by a switch mirror port |
| Adversary emulation | Kali Linux (physical ThinkPad), MITRE Caldera, Atomic Red Team |

## Incident response workflow

The lab is set up to work an incident end to end, following the NIST SP 800-61 lifecycle: detect, scope, collect evidence, contain, eradicate and recover.

| IR phase | How it's done in the lab |
| --- | --- |
| Detection and triage | Wazuh alerts, Suricata alerts on OPNsense and in Security Onion, Sysmon telemetry |
| Scoping | Velociraptor hunts across every Windows endpoint; Zeek connection logs show which hosts talked to the attacker |
| Evidence collection | Velociraptor triage collections (event logs, registry, prefetch, browser artifacts), memory capture, and full packet capture in Security Onion |
| Containment | OPNsense rules to block a host or IP; Velociraptor to quarantine an endpoint |
| Eradication and recovery | Remove persistence found during scoping, then rebuild the victim from a clean Proxmox snapshot |
| Documentation | Security Onion Cases during the response; a written report afterward with timeline, IOCs and lessons learned |

Each purple-team exercise doubles as an IR drill: the attack is run blind where possible, then worked like a real case.

## Segments

| VLAN | Segment | Purpose |
| --- | --- | --- |
| 50 | LAB-WAN | Transit between the home gateway and OPNsense |
| 60 | SEC | Detection and response tooling |
| 70 | CORP | Active Directory domain and victims |
| 80 | ATTACK | Attacker infrastructure |

Full IP plan, physical topology and firewall policy: [docs/network.md](docs/network.md)

Every device and VM with specs and addresses: [docs/hardware.md](docs/hardware.md)

## Why it's built this way

The short version: the attacker sits on separate hardware so attacks cross the switch where Security Onion can see them, the detection stack runs on its own boxes so a compromised victim can't take the evidence with it, and the lab can never initiate a connection to the home network. The reasoning behind each choice is in [docs/design-decisions.md](docs/design-decisions.md).

<!-- Evidence section: uncomment once the screenshots are in docs/img/
## Evidence

Screenshots from the running lab, grouped by component.

| Component | Screenshot |
| --- | --- |
| Hardware | ![Lab hardware](docs/img/hardware.jpg) |
| Proxmox nodes and VMs | ![Proxmox](docs/img/proxmox.png) |
| OPNsense interfaces and rules | ![OPNsense](docs/img/opnsense.png) |
| Wazuh agents online | ![Wazuh](docs/img/wazuh-agents.png) |
| Security Onion with Zeek and Suricata data | ![Security Onion](docs/img/security-onion.png) |
| Velociraptor clients | ![Velociraptor](docs/img/velociraptor.png) |
| Caldera operation | ![Caldera](docs/img/caldera.png) |
-->

## Scripts

Small helpers I used during the build: [scripts/New-LabForest.ps1](scripts/New-LabForest.ps1) creates the AD forest, and [scripts/sysmon.yml](scripts/sysmon.yml) deploys Sysmon to the Windows hosts.

## Repository layout

| Folder | What's in it |
| --- | --- |
| [docs](docs) | Architecture diagram, hardware inventory, network, design decisions, build log |
| [detections](detections) | Sigma, Wazuh and Suricata detections mapped to MITRE ATT&CK |
| [purple-team](purple-team) | Adversary emulation exercises written up as reports |
| [threat-hunting](threat-hunting) | Hypothesis-driven hunts and custom Velociraptor artifacts |
| [incident-response](incident-response) | IR playbooks and case write-ups |
| [scripts](scripts) | Helpers used during the build |

## Build log

Dated progress notes: [docs/build-log.md](docs/build-log.md)

## Disclaimer

Everything here was built and tested in an isolated personal lab. No employer data, detections or configurations are included.

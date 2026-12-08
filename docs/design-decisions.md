# Design decisions

Each entry records a choice, the alternatives considered, and why I went the way I did.

## DD-001: Keep the Omada gateway as the home router; isolate the lab behind OPNsense

- **Decision:** The lab connects to the home network only through a transit VLAN (50). OPNsense, running as a VM, routes and firewalls every lab segment.
- **Alternatives:** Replace the Omada gateway with OPNsense for the whole house; flat lab VLANs routed by Omada.
- **Why:** Lab mistakes never take down the household internet, and firewall policy for the lab lives in one place that I can break and rebuild freely. An Omada gateway ACL and an OPNsense floating rule both block lab-to-home traffic, so one misconfiguration isn't enough to expose the home network.

## DD-002: Run the attacker on physical hardware

- **Decision:** Kali runs on a ThinkPad, not as a VM on the victim host.
- **Alternatives:** Kali as a Proxmox VM.
- **Why:** Traffic between two VMs on the same Proxmox bridge never touches the switch, so Security Onion can't see it. Physical attacker traffic crosses the mirrored port and is captured with real source addresses.

## DD-003: Mirror both Proxmox trunk ports

- **Decision:** The Omada switch mirrors both Proxmox nodes' ports to the Security Onion sniffing interface.
- **Why:** Lateral movement between victims on different nodes crosses the wire and becomes visible. Same-node traffic is covered by Sysmon and Wazuh, and inter-segment traffic by Suricata on OPNsense.

## DD-004: Security Onion in Eval mode

- **Decision:** Eval mode on a 16 GB mini PC.
- **Alternatives:** Standalone mode (needs 24 GB minimum).
- **Why:** The hardware available tops out at 16 GB. Eval mode drops Logstash and Redis to save memory and is intended for home labs. Trade-off: not representative of a production deployment's scale.

## DD-005: Separate host and network telemetry stacks

- **Decision:** Wazuh (host) and Security Onion (network) on separate machines.
- **Why:** Each fits its RAM budget, and the comparison between what each one catches is itself a useful exercise.

## DD-006: Lab administration through a jump VM

- **Decision:** All tool UIs are reached from an analyst VM on the SEC segment, or via a narrow route that allows one admin host into SEC only.
- **Why:** The everyday home PC never has a direct path into the victim or attacker segments.

# Build log

Newest first. Each entry records what changed, what broke and how it was fixed.

## December 2026: Initial build

- Designed the architecture, IP plan and firewall policy (see [network.md](network.md) and [design-decisions.md](design-decisions.md)).
- Built the lab network on the Omada gateway and switch: a transit VLAN for the lab, layer-2 VLANs for SEC, CORP and ATTACK, trunks to both Proxmox nodes, and a mirror session to Security Onion.
- Installed Proxmox VE on the HP EliteDesk and the i3, with OPNsense routing and firewalling the lab segments.
- Stood up the Active Directory domain, Windows 11 endpoints, Sysmon and audit logging.
- Deployed Wazuh and Velociraptor on one i5 and Security Onion on the other, with Kali on the ThinkPad and Caldera on the i3.

# Hardware inventory

Every physical device in the lab and the home network it hangs off.

| Device | Specs / OS | Role | Network | IP |
| --- | --- | --- | --- | --- |
| Internet connection | ISP-provided modem | Internet uplink | Feeds the Omada gateway WAN | ISP-assigned |
| TP-Link Omada gateway | Omada router with built-in VPN | Home router, VLAN 50 gateway, ACL blocking lab-to-home traffic | Home LAN + VLAN 50 | 10.50.0.1 on VLAN 50 |
| TP-Link Omada switch | Managed, VLAN-capable | Trunks to both Proxmox nodes, access ports for the other boxes, mirror session to Security Onion | VLANs 50, 60, 70, 80 | Home LAN |
| 2 × TP-Link Omada access points | Omada APs | Home Wi-Fi (optional lab SSID on VLAN 80) | Home LAN | Home LAN |
| HP EliteDesk | 4 CPU, 32 GB RAM, 1 TB · Proxmox VE | Node 1: OPNsense, DC01, WS01, WS02, WEB01, analyst VM | Trunk | Home LAN (management) |
| i3 mini PC | 16 GB RAM · Proxmox VE | Node 2: Caldera, WS03, LIN02 | Trunk | Home LAN (management) |
| i5 mini PC #1 | 16 GB RAM + USB 3.0 gigabit NIC · Security Onion (Eval) | Network sensor: Zeek, Suricata, full packet capture | SEC (management) + mirror port (sniff) | 10.60.0.20 |
| i5 mini PC #2 | 16 GB RAM · Ubuntu Server 24.04 | Wazuh SIEM/XDR + Velociraptor server | SEC | 10.60.0.10 |
| ThinkPad | Kali Linux | Attacker | ATTACK | 10.80.0.10 |
| Everyday PC | Personal workstation | Admin access to Proxmox and the SEC tools | Home LAN | DHCP reservation |

## Virtual machines

| VM | Node | vCPU | RAM | Segment | IP |
| --- | --- | --- | --- | --- | --- |
| OPNsense | EliteDesk | 2 | 2 GB | WAN 50, SEC, CORP, ATTACK | 10.50.0.2 / .1 on each lab segment |
| Analyst VM | EliteDesk | 2 | 4 GB | SEC | 10.60.0.50 |
| DC01 (Windows Server 2025) | EliteDesk | 2 | 4 GB | CORP | 10.70.0.10 |
| WS01 (Windows 11) | EliteDesk | 2 | 5 GB | CORP | 10.70.0.21 |
| WS02 (Windows 11) | EliteDesk | 2 | 5 GB | CORP | 10.70.0.22 |
| WEB01 (Ubuntu, DVWA) | EliteDesk | 1 | 2 GB | CORP | 10.70.0.30 |
| CALDERA (Ubuntu) | i3 | 2 | 2 GB | ATTACK | 10.80.0.20 |
| WS03 (Windows 11) | i3 | 2 | 5 GB | CORP | 10.70.0.23 |
| LIN02 (vulnerable Linux) | i3 | 1 | 2 GB | CORP | 10.70.0.31 |

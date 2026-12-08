# Network

## Physical topology

ISP internet connection → TP-Link Omada gateway → TP-Link Omada switch. The switch carries the home LAN and two Omada access points, trunks VLANs 50, 60, 70 and 80 to both Proxmox nodes (HP EliteDesk and i3), and gives access ports to the two i5 mini PCs (SEC) and the ThinkPad (ATTACK). A mirror session copies both Proxmox ports to the USB sniffing NIC on the Security Onion box. Full device list: [hardware.md](hardware.md).

## IP plan

| VLAN | Segment | Subnet | Gateway | Hosts |
| --- | --- | --- | --- | --- |
| Native | Home LAN | Home subnet | Omada gateway | Everyday PC, Omada APs, both Proxmox management IPs |
| 50 | LAB-WAN | 10.50.0.0/24 | 10.50.0.1 (Omada) | OPNsense WAN 10.50.0.2 |
| 60 | SEC | 10.60.0.0/24 | 10.60.0.1 (OPNsense) | Wazuh + Velociraptor .10, Security Onion .20, analyst VM .50 |
| 70 | CORP | 10.70.0.0/24 | 10.70.0.1 (OPNsense) | DC01 .10, WS01 .21, WS02 .22, WS03 .23, WEB01 .30, LIN02 .31 |
| 80 | ATTACK | 10.80.0.0/24 | 10.80.0.1 (OPNsense) | Kali .10, Caldera .20 |

Domain: `lab.home.arpa`

## Firewall policy (OPNsense)

| Source | Destination | Allowed | Reason |
| --- | --- | --- | --- |
| SEC | Any | Any | Analysts and tools need full reach |
| CORP | SEC | TCP/UDP 1514-1515, TCP 8000 | Wazuh agent and Velociraptor client |
| CORP | ATTACK | Any | Reverse shells and C2 for emulation |
| CORP | Internet | Any | Updates |
| ATTACK | CORP | Any | Attacks |
| ATTACK | SEC | Denied | The attacker can't tamper with the SIEM |
| Any lab segment | Home LAN | Denied | Floating rule, backed by an Omada gateway ACL |

## Visibility

| Traffic path | Seen by |
| --- | --- |
| ATTACK to CORP | Security Onion (mirror), Suricata on OPNsense, host logs |
| CORP node 1 to CORP node 2 | Security Onion (mirror), host logs |
| CORP to CORP on the same node | Host logs only (Sysmon, Wazuh, Velociraptor) |
| Lab to internet | Security Onion (shows OPNsense WAN as source because of NAT), Suricata |

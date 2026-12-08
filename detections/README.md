# Detections

Detections built and tested in this lab. Each one is written in Sigma for portability, implemented in Wazuh or Suricata, mapped to MITRE ATT&CK, and proven against a repeatable Atomic Red Team or Kali test.

## Index

| ID | Technique | ATT&CK | Formats | Validated with | Status |
| --- | --- | --- | --- | --- | --- |

## Layout

```
detections/<ATT&CK ID>-<name>/
  README.md        what it catches, how it was tested, false positives, screenshots
  sigma.yml        vendor-neutral rule
  wazuh.xml        lab implementation
  suricata.rules   when there's a network angle
```

New detections start from [_template.md](_template.md).

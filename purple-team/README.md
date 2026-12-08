# Purple team exercises

Adversary emulation exercises run in this lab, each written up the way a real incident would be documented: what happened, what was detected, what was missed, and what changed afterward.

## Reports

| ID | Date | Scenario | ATT&CK techniques | Detected? | Detection built |
| --- | --- | --- | --- | --- | --- |

## Method

1. **Plan:** choose a technique and predict which tool should catch it.
2. **Execute:** run it from Kali, Caldera or Atomic Red Team, recording exact times and commands.
3. **Detect:** hunt across Wazuh, Security Onion and Velociraptor.
4. **Close the gap:** build or tune a detection in [detections](../detections) and re-run until it fires.
5. **Report:** write it up from [_template.md](_template.md).

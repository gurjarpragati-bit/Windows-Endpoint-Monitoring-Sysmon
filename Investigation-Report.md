# SOC Investigation Report

## 1. Incident Overview

- Incident Name: PowerShell-Based User Account Discovery
- Investigation Date: 04 December 2026
- Detection Source: Microsoft Sysmon
- Event ID: 1
- Event Category: Process Creation
- Severity: Low
- Status: Closed
- Classification: Benign Simulated Activity

## 2. Investigation Environment

- Operating System: Windows 11
- Virtualization: VMware Workstation
- Monitoring Tool: Microsoft Sysmon
- Analysis Tool: Windows Event Viewer
- Hostname: Tina
- User Account: Agent1

## 3. Activity Simulation

The following PowerShell command was executed in a controlled lab environment:

```powershell
powershell.exe -NoProfile -Command "whoami"
```

The command launched a PowerShell process that executed whoami.exe to identify the current user account.

## 4. Evidence Collected

| Parameter | Finding |
|---|---|
| Event ID | 1 |
| Local Time | 18:11:33 |
| UTC Time | 12:41:33 |
| Process Name | whoami.exe |
| Process ID | 6092 |
| Parent Process | powershell.exe |
| Parent Process ID | 1856 |
| User | Tina\Agent1 |
| Integrity Level | Medium |
| Hash Algorithm | SHA256 |

### SHA256 Hash

23240EF9F8B0A9A324110B1C2331DE31DC1B0E08F5359CB707E51A939AF56CD3

### Parent Command Line

powershell.exe -NoProfile -Command whoami

## 5. Process Relationship

PowerShell.exe
    |
    +-- whoami.exe
            |
            +-- User Account Discovery

## 6. MITRE ATT&CK Mapping

| Technique ID | Technique |
|---|---|
| T1059.001 | PowerShell |
| T1033 | System Owner/User Discovery |

## 7. Investigation Analysis

PowerShell is a legitimate Windows administrative tool that can also be abused by threat actors.

The whoami command can be used during reconnaissance to identify the current user account.

The investigation examined process execution, parent-child relationships, command-line arguments, user context, integrity level, and executable hash.

The observed activity was intentionally generated within an authorized lab environment. The command alone does not establish malicious intent.

## 8. Supporting Evidence

![PowerShell Investigation](Screenshots/07-Suspicious-PowerShell-Activity.png)

## 9. Recommended SOC Response

In a real-world environment, an analyst should:

- Verify the user and execution context.
- Review related process creation events.
- Investigate unusual parent-child process relationships.
- Correlate network connections and DNS queries.
- Check for additional suspicious command execution.
- Escalate if supporting evidence indicates malicious activity.

## 10. Final Verdict

Classification: Benign Simulated Activity

Severity: Low

Containment Required: No

The activity was confirmed as an authorized security lab exercise. No remediation was required.

## 11. Skills Demonstrated

- Security event triage
- Endpoint log analysis
- Process investigation
- Parent-child process analysis
- Command-line analysis
- MITRE ATT&CK mapping
- Incident documentation
- Threat assessment

# Windows Endpoint Monitoring Using Sysmon

## Project Overview
This project demonstrates Windows endpoint security monitoring and SOC Level 1 investigation techniques using Sysmon, Windows Event Viewer, and PowerShell.

The objective is to monitor system activities, analyze security events, investigate process execution, and identify potentially suspicious behavior in a controlled lab environment.

## Lab Environment
- Windows 11 Virtual Machine
- VMware Workstation
- Microsoft Sysmon
- Windows Event Viewer
- Windows PowerShell
  ## Project Structure

```text
Windows-Endpoint-Monitoring-Sysmon/
│
├── README.md
├── sysmon-config.xml
├── Investigation-Report.md
│
├── Scripts/
│   ├── 01-Sysmon-Installation.ps1
│   ├── 02-Sysmon-Configuration.ps1
│   ├── 03-Process-Creation.ps1
│   ├── 04-Network-Connection.ps1
│   ├── 05-File-Creation.ps1
│   ├── 06-DNS-Query.ps1
│   └── 07-PowerShell-Investigation.ps1
│
└── Screenshots/
    ├── 01-Sysmon-Installation.png
    ├── 02-Sysmon-Configuration.png
    ├── 03-Process-Creation-EventID1.png
    ├── 04-Network-Connection-EventID3.png
    ├── 05-File-Creation-EventID11.png
    ├── 06-DNS-Query-EventID22.png
    └── 07-Suspicious-PowerShell-Activity.png
```


## Project Objectives
- Install and configure Sysmon.
- Monitor process creation and execution.
- Investigate outbound network connections.
- Monitor file creation activities.
- Analyze DNS queries.
- Investigate PowerShell execution and parent-child process relationships.
- Map observed activities to MITRE ATT&CK techniques.

## Events Investigated

| Event ID | Event Type | Test Activity |
|---|---|---|
| 1 | Process Creation | whoami |
| 3 | Network Connection | TCP connection to google.com |
| 11 | File Creation | Creation of test.txt |
| 22 | DNS Query | DNS resolution of google.com |
| 1 | PowerShell Execution | PowerShell-based user discovery |

## MITRE ATT&CK Mapping
- T1033 - System Owner/User Discovery
- T1059.001 - PowerShell

## Investigation Summary
A simulated PowerShell user discovery activity was investigated using Sysmon Event ID 1. The investigation identified the parent process, child process, command-line arguments, process IDs, user account, and SHA256 hash.

The activity was classified as benign because it was intentionally generated within a controlled lab environment.

## Skills Demonstrated
- Endpoint security monitoring
- Windows log analysis
- Sysmon configuration
- Security event investigation
- Network traffic analysis
- Process relationship analysis
- PowerShell fundamentals
- MITRE ATT&CK mapping
- SOC alert triage fundamentals
- Security investigation documentation

## Conclusion
This project demonstrates practical foundational skills required for an entry-level SOC analyst, including endpoint monitoring, event analysis, and investigation of potentially suspicious system activities.

## Disclaimer
All activities were performed in an authorized virtual lab environment for educational purposes.

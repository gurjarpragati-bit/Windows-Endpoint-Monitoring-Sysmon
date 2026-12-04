# Simulate PowerShell-based user account discovery
powershell.exe -NoProfile -Command "whoami"

# Open Windows Event Viewer
eventvwr.msc

# Investigation:
# Log: Microsoft-Windows-Sysmon/Operational
# Event ID: 1
# Search for: -NoProfile -Command whoami

# Analyze parent and child process relationships
# Parent Process: powershell.exe
# Child Process: whoami.exe
# Parent Process ID: 1856
# Child Process ID: 6092
# Integrity Level: Medium

# MITRE ATT&CK Mapping:
# T1059.001 - PowerShell
# T1033 - System Owner/User Discovery

# Severity: Low
# Verdict: Benign simulated activity

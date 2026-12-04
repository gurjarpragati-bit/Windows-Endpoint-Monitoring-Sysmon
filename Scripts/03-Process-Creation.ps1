# Generate a user account discovery event
whoami

# Open Windows Event Viewer
eventvwr.msc

# Investigation:
# Log: Microsoft-Windows-Sysmon/Operational
# Event ID: 1
# Search for: whoami.exe

# MITRE ATT&CK: T1033
# System Owner/User Discovery

# Verdict: Benign simulated activity

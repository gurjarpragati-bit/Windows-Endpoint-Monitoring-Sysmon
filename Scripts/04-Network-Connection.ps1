# Generate an outbound TCP connection
Test-NetConnection google.com -Port 443

# Open Windows Event Viewer
eventvwr.msc

# Investigation:
# Log: Microsoft-Windows-Sysmon/Operational
# Event ID: 3
# Search for: powershell.exe

# Analyze source IP, destination IP,
# destination port and originating process

# Verdict: Benign network activity

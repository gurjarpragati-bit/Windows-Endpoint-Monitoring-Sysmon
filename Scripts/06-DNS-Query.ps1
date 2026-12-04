# Generate a DNS query
Resolve-DnsName google.com

# Open Windows Event Viewer
eventvwr.msc

# Investigation:
# Log: Microsoft-Windows-Sysmon/Operational
# Event ID: 22
# Search for: google.com

# Analyze the originating process,
# query name, query status and resolved IP addresses

# Verdict: Benign simulated DNS activity

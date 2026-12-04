# Navigate to the Downloads folder
cd $HOME\Downloads

# Generate a file creation event
New-Item test.txt

# Open Windows Event Viewer
eventvwr.msc

# Investigation:
# Log: Microsoft-Windows-Sysmon/Operational
# Event ID: 11
# Search for: test.txt

# Analyze the originating process,
# target filename and creation timestamp

# Verdict: Benign simulated file creation

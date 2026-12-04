# Navigate to the Sysmon directory
cd "$env:USERPROFILE\Downloads\Sysmon"

# Install Sysmon
.\Sysmon64.exe -accepteula -i

# Verify Sysmon service status
Get-Service *Sysmon*

# Display current Sysmon configuration
.\Sysmon64.exe -c

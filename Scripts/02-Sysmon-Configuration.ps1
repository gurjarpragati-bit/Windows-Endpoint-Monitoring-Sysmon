# Navigate to the Sysmon directory
cd "$env:USERPROFILE\Downloads\Sysmon"

# Create custom Sysmon XML configuration
@'
<Sysmon schemaversion="4.50">
  <HashAlgorithms>SHA256</HashAlgorithms>
  <EventFiltering>
    <ProcessCreate onmatch="exclude" />
    <NetworkConnect onmatch="exclude" />
    <FileCreate onmatch="exclude" />
    <DnsQuery onmatch="exclude" />
  </EventFiltering>
</Sysmon>
'@ | Set-Content -Path .\sysmon-config.xml

# Verify configuration file exists
Test-Path .\sysmon-config.xml

# Apply the configuration
.\Sysmon64.exe -c .\sysmon-config.xml

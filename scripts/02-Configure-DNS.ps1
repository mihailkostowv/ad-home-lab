# DNS forwarder to Azure DNS and a reverse lookup zone

# Names outside lab.local are sent to Azure's DNS service
Set-DnsServerForwarder -IPAddress 168.63.129.16

# Reverse lookup zone (IP address -> name)
Add-DnsServerPrimaryZone -NetworkId "10.0.0.0/24" -ReplicationScope domain

Get-DnsServerForwarder

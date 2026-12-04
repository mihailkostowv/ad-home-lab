# Installs Active Directory and creates the lab.local domain

Install-WindowsFeature AD-Domain-Services -IncludeManagementTools

$dsrm = Read-Host "DSRM password" -AsSecureString

Install-ADDSForest -DomainName "lab.local" -DomainNetbiosName "LAB" -InstallDns -SafeModeAdministratorPassword $dsrm -Force

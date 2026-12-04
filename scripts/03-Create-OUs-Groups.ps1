# OU structure and security groups

$domain = "DC=lab,DC=local"
$company = "OU=Company,$domain"

New-ADOrganizationalUnit -Name "Company" -Path $domain
New-ADOrganizationalUnit -Name "Users" -Path $company
New-ADOrganizationalUnit -Name "Computers" -Path $company
New-ADOrganizationalUnit -Name "Groups" -Path $company
New-ADOrganizationalUnit -Name "Disabled Users" -Path $company
New-ADOrganizationalUnit -Name "Workstations" -Path "OU=Computers,$company"

foreach ($dept in "IT", "Sales", "HR", "Finance") {
    New-ADOrganizationalUnit -Name $dept -Path "OU=Users,$company"
    New-ADGroup -Name "SG-$dept" -GroupScope Global -GroupCategory Security -Path "OU=Groups,$company"
    Write-Host "Created OU and group for $dept"
}

New-ADGroup -Name "SG-Helpdesk" -GroupScope Global -GroupCategory Security -Path "OU=Groups,$company"

# New computers that join, go to Workstations
redircmp "OU=Workstations,OU=Computers,$company"

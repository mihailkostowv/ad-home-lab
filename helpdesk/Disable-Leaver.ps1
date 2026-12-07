# Offboarding: disable, remove groups, move to Disabled Users
param(
    [Parameter(Mandatory)][string]$Username,
    [string]$Ticket
)

$user = Get-ADUser $Username -Properties MemberOf

Disable-ADAccount $user
foreach ($group in $user.MemberOf) {
    Remove-ADGroupMember -Identity $group -Members $user -Confirm:$false
}
Set-ADUser $user -Description "Disabled $(Get-Date -Format yyyy-MM-dd) $Ticket"
Move-ADObject $user.DistinguishedName -TargetPath "OU=Disabled Users,OU=Company,DC=lab,DC=local"

Write-Host "$Username disabled, removed from $($user.MemberOf.Count) groups and moved to Disabled Users" -ForegroundColor Yellow
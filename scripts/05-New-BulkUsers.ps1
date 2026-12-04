# Creates users from data\users.csv

$password = Read-Host "Initial password for all users" -AsSecureString
$users = Import-Csv "$PSScriptRoot\..\data\users.csv"

foreach ($u in $users) {
    $username = ($u.FirstName + "." + $u.LastName).ToLower()
    $ou = "OU=$($u.Department),OU=Users,OU=Company,DC=lab,DC=local"

    if (Get-ADUser -Filter "SamAccountName -eq '$username'") {
        Write-Host "$username already exists, skipping" -ForegroundColor Yellow
        continue
    }

    New-ADUser -Name "$($u.FirstName) $($u.LastName)" `
        -GivenName $u.FirstName `
        -Surname $u.LastName `
        -SamAccountName $username `
        -UserPrincipalName "$username@lab.local" `
        -Department $u.Department `
        -Title $u.Title `
        -Path $ou `
        -AccountPassword $password `
        -ChangePasswordAtLogon $true `
        -Enabled $true

    Add-ADGroupMember -Identity "SG-$($u.Department)" -Members $username
    Write-Host "Created $username" -ForegroundColor Green
}
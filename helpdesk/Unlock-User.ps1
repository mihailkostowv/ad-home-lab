# Shows account status, unlocks the account and can reset the password
param(
    [Parameter(Mandatory)][string]$Username,
    [switch]$ResetPassword
)

$user = Get-ADUser $Username -Properties Enabled, LockedOut, BadLogonCount, LastLogonDate, PasswordLastSet
$user | Select-Object Name, Enabled, LockedOut, BadLogonCount, LastLogonDate, PasswordLastSet

if ($user.LockedOut) {
    Unlock-ADAccount $user
    Write-Host "Account unlocked" -ForegroundColor Green
} else {
    Write-Host "Account is not locked"
}

if ($ResetPassword) {
    $newPassword = Read-Host "New temporary password" -AsSecureString
    Set-ADAccountPassword $user -Reset -NewPassword $newPassword
    Set-ADUser $user -ChangePasswordAtLogon $true
    Write-Host "Password reset, user must change it at next logon" -ForegroundColor Green
}
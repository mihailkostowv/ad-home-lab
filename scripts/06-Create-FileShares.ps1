# Department shares (each department sees only its own folder) and a public share

New-Item -ItemType Directory -Path "C:\Shares\Departments", "C:\Shares\Public" -Force


icacls "C:\Shares\Departments" /inheritance:r /grant:r "SYSTEM:(OI)(CI)F" "Administrators:(OI)(CI)F" "Authenticated Users:(RX)"

foreach ($dept in "IT", "Sales", "HR", "Finance") {
    $path = "C:\Shares\Departments\$dept"
    New-Item -ItemType Directory -Path $path -Force
    icacls $path /inheritance:r /grant:r "SYSTEM:(OI)(CI)F" "Administrators:(OI)(CI)F" "LAB\SG-${dept}:(OI)(CI)M"
}

icacls "C:\Shares\Public" /inheritance:r /grant:r "SYSTEM:(OI)(CI)F" "Administrators:(OI)(CI)F" "Authenticated Users:(OI)(CI)M"


New-SmbShare -Name "Departments" -Path "C:\Shares\Departments" -FullAccess "Administrators" -ChangeAccess "Authenticated Users" -FolderEnumerationMode AccessBased
New-SmbShare -Name "Public" -Path "C:\Shares\Public" -FullAccess "Administrators" -ChangeAccess "Authenticated Users"
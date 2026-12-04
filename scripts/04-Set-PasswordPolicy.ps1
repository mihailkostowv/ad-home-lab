# Password and account lockout policy for the domain

Set-ADDefaultDomainPasswordPolicy -Identity "lab.local" `
    -MinPasswordLength 12 `
    -ComplexityEnabled $true `
    -PasswordHistoryCount 10 `
    -MaxPasswordAge "90.00:00:00" `
    -LockoutThreshold 5 `
    -LockoutDuration "00:15:00" `
    -LockoutObservationWindow "00:15:00"

Get-ADDefaultDomainPasswordPolicy
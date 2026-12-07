# Lists locked users and the computer that caused the lockout 

Search-ADAccount -LockedOut -UsersOnly | Select-Object Name, SamAccountName

Get-WinEvent -FilterHashtable @{ LogName = "Security"; Id = 4740 } -MaxEvents 10 |
    Select-Object TimeCreated,
        @{ Name = "User"; Expression = { $_.Properties[0].Value } },
        @{ Name = "Computer"; Expression = { $_.Properties[1].Value } }
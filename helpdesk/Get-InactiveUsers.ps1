# Users who have not logged in for X days 
param([int]$Days = 30)

Search-ADAccount -AccountInactive -UsersOnly -TimeSpan "$Days.00:00:00" -SearchBase "OU=Users,OU=Company,DC=lab,DC=local" |
    Where-Object Enabled |
    Select-Object Name, SamAccountName, LastLogonDate
$folder = "$PSScriptRoot\..\gpo-reports"
New-Item -ItemType Directory -Path $folder -Force

foreach ($gpo in Get-GPO -All) {
    Get-GPOReport -Guid $gpo.Id -ReportType Html -Path "$folder\$($gpo.DisplayName).html"
    Write-Host "Saved report for $($gpo.DisplayName)"
}
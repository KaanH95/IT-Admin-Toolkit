
Write-Host "`n=== SERVICE MONITORING ===" -ForegroundColor Cyan

# Relevante Windows-Dienste
$services = @(
    "Spooler",
    "wuauserv",
    "BITS",
    "Winmgmt",
    "Dnscache",
    "Dhcp",
    "EventLog",
    "LanmanWorkstation",
    "WinDefend"
)

foreach ($name in $services) {

    $service = Get-Service -Name $name -ErrorAction SilentlyContinue

    if (-not $service) {
        Write-Host "${name}: Nicht vorhanden" -ForegroundColor Gray
        continue
    }

    if ($service.Status -eq "Running") {
        Write-Host "${name}: Running" -ForegroundColor Green
    } else {
        Write-Host "${name}: $($service.Status)" -ForegroundColor Yellow
    }
}

Write-Host "`n--- Automatische Dienste, die nicht laufen ---"

Get-CimInstance Win32_Service |
    Where-Object {
        $_.StartMode -eq "Auto" -and $_.State -ne "Running"
    } |
    Select-Object Name, DisplayName, State |
    Format-Table -AutoSize


Write-Host "`n=== SYSTEM HEALTH CHECK ===" -ForegroundColor Cyan

# Systeminformationen
$os = Get-CimInstance Win32_OperatingSystem

Write-Host "`nComputername: $env:COMPUTERNAME"
Write-Host "Betriebssystem: $($os.Caption)"
Write-Host "Letzter Neustart: $($os.LastBootUpTime)"

# CPU-Auslastung
$cpu = (Get-CimInstance Win32_Processor |
    Measure-Object LoadPercentage -Average).Average

# RAM-Auslastung
$ram = [math]::Round(
    (1 - $os.FreePhysicalMemory / $os.TotalVisibleMemorySize) * 100, 1
)

function Show-Status {
    param($Name, $Value)

    $color = if ($Value -ge 90) {
        "Red"
    } elseif ($Value -ge 75) {
        "Yellow"
    } else {
        "Green"
    }

    Write-Host "${Name}: $Value %" -ForegroundColor $color
}

Write-Host "`n--- Ressourcenauslastung ---"

Show-Status "CPU" $cpu
Show-Status "RAM" $ram

# Festplatten
Get-CimInstance Win32_LogicalDisk -Filter "DriveType=3" |
    Where-Object { $_.Size -gt 0 } |
    ForEach-Object {
        $used = [math]::Round(
            (1 - $_.FreeSpace / $_.Size) * 100, 1
        )

        Show-Status "Festplatte $($_.DeviceID)" $used
    }

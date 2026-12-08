
Write-Host "`n=== SCCM CLIENT DIAGNOSE ===" -ForegroundColor Cyan

# SCCM Client Service
Write-Host "`n--- Client Service ---"

$service = Get-Service -Name CcmExec -ErrorAction SilentlyContinue

if ($service) {
    Write-Host "SMS Agent Host: $($service.Status)" -ForegroundColor Cyan
} else {
    Write-Host "SCCM Client nicht installiert." -ForegroundColor Yellow
}

# Clientinformationen
Write-Host "`n--- Clientinformationen ---"

try {
    Get-CimInstance -Namespace root\ccm `
        -ClassName SMS_Client -ErrorAction Stop |
        Select-Object ClientVersion |
        Format-List
} catch {
    Write-Host "SCCM WMI-Abfrage nicht verfuegbar." -ForegroundColor Yellow
}

# Log-Dateien
Write-Host "`n--- SCCM Log-Dateien ---"

$path = "$env:windir\CCM\Logs"

$logs = @(
    "CCMExec.log",
    "ClientIDManagerStartup.log",
    "LocationServices.log",
    "PolicyAgent.log",
    "AppEnforce.log",
    "UpdatesDeployment.log",
    "WUAHandler.log"
)

if (Test-Path $path) {
    foreach ($log in $logs) {
        $file = Join-Path $path $log

        if (Test-Path $file) {
            Write-Host "${log}: Vorhanden" -ForegroundColor Green
        } else {
            Write-Host "${log}: Nicht vorhanden" -ForegroundColor Yellow
        }
    }
} else {
    Write-Host "SCCM Log-Ordner nicht vorhanden." -ForegroundColor Yellow
}

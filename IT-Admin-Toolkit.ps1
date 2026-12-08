
do {
    Clear-Host

    Write-Host "======================================" -ForegroundColor Cyan
    Write-Host "          IT ADMIN TOOLKIT" -ForegroundColor Cyan
    Write-Host "       IT-Administration & Support"
    Write-Host "======================================" -ForegroundColor Cyan

    Write-Host ""
    Write-Host "[1] System Health Check"
    Write-Host "[2] Event Log Analyse"
    Write-Host "[3] Netzwerkdiagnose"
    Write-Host "[4] Windows-Dienste"
    Write-Host "[5] Active Directory"
    Write-Host "[6] Intune Diagnose"
    Write-Host "[7] SCCM Diagnose"
    Write-Host "[0] Beenden"
    Write-Host ""

    $auswahl = Read-Host "Bitte eine Option auswählen"

    $script = switch ($auswahl) {
        "1" { "System-HealthCheck.ps1" }
        "2" { "EventLog-Analyse.ps1" }
        "3" { "Netzwerk-Diagnose.ps1" }
        "4" { "Service-Monitor.ps1" }
        "5" { "AD-Diagnose.ps1" }
        "6" { "Intune-Diagnose.ps1" }
        "7" { "SCCM-Diagnose.ps1" }
    }

    if ($auswahl -ne "0") {
        if ($script) {
            $pfad = Join-Path $PSScriptRoot $script

            if (Test-Path $pfad) {
                & $pfad
            } else {
                Write-Host "Modul noch nicht vorhanden." -ForegroundColor Yellow
            }
        } else {
            Write-Host "Ungültige Auswahl." -ForegroundColor Red
        }

        Read-Host "Enter drücken, um fortzufahren"
    }

} while ($auswahl -ne "0")

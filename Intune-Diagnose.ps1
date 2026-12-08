
Write-Host "`n=== INTUNE DIAGNOSE ===" -ForegroundColor Cyan

# Entra ID Join Status
Write-Host "`n--- Device Join Status ---"

dsregcmd /status |
    Select-String "AzureAdJoined|DomainJoined|WorkplaceJoined|MdmUrl"

# Intune Management Extension
Write-Host "`n--- Intune Management Extension ---"

$ime = Get-Service -Name IntuneManagementExtension `
    -ErrorAction SilentlyContinue

if ($ime) {
    Write-Host "IME Status: $($ime.Status)" -ForegroundColor Cyan
} else {
    Write-Host "IME nicht installiert." -ForegroundColor Yellow
}

# MDM Event Logs
Write-Host "`n--- MDM Event Logs ---"

$log = "Microsoft-Windows-DeviceManagement-Enterprise-Diagnostics-Provider/Admin"

$events = Get-WinEvent -FilterHashtable @{
    LogName = $log
    Level = 1, 2
    StartTime = (Get-Date).AddDays(-1)
} -MaxEvents 10 -ErrorAction SilentlyContinue

if ($events) {
    $events |
        Select-Object TimeCreated, Id, Message |
        Format-List
} else {
    Write-Host "Keine Fehler gefunden oder Log nicht lesbar." -ForegroundColor Yellow
}

# Intune Log-Dateien
Write-Host "`n--- Intune Log-Dateien ---"

$path = "C:\ProgramData\Microsoft\IntuneManagementExtension\Logs"

if (Test-Path $path) {
    Get-ChildItem $path -Filter "*.log" |
        Select-Object Name, LastWriteTime |
        Format-Table -AutoSize
} else {
    Write-Host "Intune Log-Ordner nicht vorhanden." -ForegroundColor Yellow
}

Write-Host "`n=== EVENT LOG ANALYSE ===" -ForegroundColor Cyan

$start = (Get-Date).AddHours(-24)

foreach ($log in @("System", "Application")) {

    Write-Host "`n--- $log ---" -ForegroundColor Cyan

    $events = Get-WinEvent -FilterHashtable @{
        LogName   = $log
        Level     = 1, 2
        StartTime = $start
    } -MaxEvents 10 -ErrorAction SilentlyContinue

    if ($events) {
        $events |
            Select-Object TimeCreated, Id, ProviderName |
            Format-Table -AutoSize
    } else {
        Write-Host "Keine Fehler gefunden oder Log nicht lesbar." -ForegroundColor Yellow
    }
}

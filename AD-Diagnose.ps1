
Write-Host "`n=== ACTIVE DIRECTORY DIAGNOSE ===" -ForegroundColor Cyan

$computer = Get-CimInstance Win32_ComputerSystem

Write-Host "Computername: $env:COMPUTERNAME"
Write-Host "Benutzer: $env:USERNAME"
Write-Host "Domain: $($computer.Domain)"

# Domain-Mitgliedschaft
if (-not $computer.PartOfDomain) {
    Write-Host "`nComputer ist kein Domain-Mitglied." -ForegroundColor Yellow
    return
}

Write-Host "`nDomain-Mitgliedschaft: OK" -ForegroundColor Green

# Secure Channel
Write-Host "`n--- Secure Channel ---"

if (Test-ComputerSecureChannel -ErrorAction SilentlyContinue) {
    Write-Host "Secure Channel: OK" -ForegroundColor Green
} else {
    Write-Host "Secure Channel: Fehler" -ForegroundColor Yellow
}

# Domain Controller
Write-Host "`n--- Domain Controller ---"

nltest /dsgetdc:$($computer.Domain)

# Benutzerinformationen
Write-Host "`n--- Benutzerkonto ---"

if (Get-Module -ListAvailable -Name ActiveDirectory) {
    try {
        Import-Module ActiveDirectory -ErrorAction Stop

        Get-ADUser -Identity $env:USERNAME `
            -Properties LockedOut, PasswordExpired, LastLogonDate `
            -ErrorAction Stop |
            Select-Object Name, Enabled, LockedOut,
                PasswordExpired, LastLogonDate |
            Format-List
    } catch {
        Write-Host "Benutzerabfrage fehlgeschlagen." -ForegroundColor Yellow
    }
} else {
    Write-Host "Active Directory Modul nicht installiert." -ForegroundColor Yellow
}

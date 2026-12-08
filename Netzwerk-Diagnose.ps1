
Write-Host "`n=== NETZWERKDIAGNOSE ===" -ForegroundColor Cyan

# IP-Konfiguration
Write-Host "`n--- IP-Konfiguration ---"

Get-NetIPConfiguration |
    Select-Object InterfaceAlias, IPv4Address, IPv4DefaultGateway |
    Format-Table -AutoSize

# DNS-Server
Write-Host "`n--- DNS-Server ---"

Get-DnsClientServerAddress -AddressFamily IPv4 |
    Format-Table InterfaceAlias, ServerAddresses -AutoSize

# Internetverbindung
Write-Host "`n--- Verbindungstest ---"

if (Test-Connection 1.1.1.1 -Count 2 -Quiet) {
    Write-Host "Ping erfolgreich" -ForegroundColor Green
} else {
    Write-Host "Ping fehlgeschlagen" -ForegroundColor Yellow
}

# DNS-Aufloesung
Write-Host "`n--- DNS-Aufloesung ---"

try {
    Resolve-DnsName microsoft.com -ErrorAction Stop |
        Select-Object Name, Type, IPAddress |
        Format-Table -AutoSize

    Write-Host "DNS funktioniert" -ForegroundColor Green
} catch {
    Write-Host "DNS-Aufloesung fehlgeschlagen" -ForegroundColor Red
}

# HTTPS-Port
Write-Host "`n--- HTTPS-Port 443 ---"

Test-NetConnection microsoft.com -Port 443 |
    Select-Object ComputerName, RemotePort, TcpTestSucceeded |
    Format-Table -AutoSize

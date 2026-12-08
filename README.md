# IT Admin Toolkit

Eine Sammlung von PowerShell-Skripten für den täglichen Einsatz in der IT-Administration und im 2nd-Level-Support.

Die Idee hinter diesem Projekt ist einfach: Wiederkehrende Aufgaben automatisieren, Fehler schneller eingrenzen und relevante Systeminformationen zentral abrufen.

## Funktionen

- System Health Check – CPU, RAM und Festplatten
- Event Log Analyse – Windows-Fehler und Warnungen
- Netzwerkdiagnose – DNS, IP und Erreichbarkeit
- Service Monitoring – Überprüfung wichtiger Windows-Dienste
- Active Directory – Benutzer- und Kontodiagnose
- Intune – Client- und Synchronisationsdiagnose
- SCCM – Client- und Log-Analyse

## Voraussetzungen

- Windows 10 / 11
- PowerShell 5.1 oder höher
- Administratorrechte für bestimmte Abfragen

## Hintergrund

Dieses Toolkit orientiert sich an typischen Aufgaben und Fehlerbildern aus meinem Arbeitsalltag im IT-Support. Mein Ziel war es, häufig benötigte Diagnosefunktionen in einem zentralen Werkzeug zusammenzufassen.


## Screenshots

Einblick in die verschiedenen Diagnosefunktionen des Toolkits.

### Hauptmenü
![Hauptmenü](screenshots/hauptmenue.png)

### System Health Check
![System Health Check](screenshots/system-health.png)

### Event Log Analyse
![Event Log Analyse](screenshots/eventlog.png)

### Netzwerkdiagnose
![Netzwerkdiagnose](screenshots/netzwerk.png)

### Service Monitoring
![Service Monitoring](screenshots/services.png)

### Active Directory Diagnose
![Active Directory](screenshots/active-directory.png)

### Microsoft Intune Diagnose
![Intune Diagnose](screenshots/intune.png)

---
### SCCM Client Diagnose
![SCCM Diagnose](screenshots/sccm.png)


## Installation und Start

1. Repository über "Code > Download ZIP" herunterladen.
2. ZIP-Datei entpacken.
3. Den Projektordner öffnen.
4. In der Adressleiste "powershell" eingeben.
5. Das Toolkit starten:

```powershell
.\IT-Admin-Toolkit.ps1
```

## Testumgebung

- Windows 11 Home
- Windows PowerShell 5.1
- Lokale Funktionstests erfolgreich

AD, Intune und SCCM wurden bisher ohne aktive
Unternehmensanbindung getestet.

## Sicherheit

Das Toolkit dient ausschließlich der Diagnose.
Es nimmt keine Änderungen an der Systemkonfiguration vor.
Die geltenden Ausführungsrichtlinien sind zu beachten.


*Die Screenshots stammen aus lokalen Funktionstests.
Personenbezogene Daten wurden anonymisiert.*

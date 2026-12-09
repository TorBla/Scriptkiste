# ============================================================
# Power Platform - Managed Environment deaktivieren
# ============================================================
# Dieses Skript stellt eine verwaltete Power-Platform-Umgebung
# (Managed Environment) auf eine nicht verwaltete Umgebung
# (Unmanaged Environment) um.
#
# Voraussetzung:
# Ein Konto mit entsprechenden Administratorberechtigungen.
# ============================================================


# SCHRITT 1
# Installation des benötigten PowerShell-Moduls.
# Das Modul stellt die Befehle zur Verwaltung von
# Power-Platform-Umgebungen bereit.
# Die Installation erfolgt nur für den aktuellen Benutzer.

Install-Module -Name Microsoft.PowerApps.Administration.PowerShell -Scope CurrentUser

# SCHRITT 2
# Anmeldung an der Microsoft Power Platform.
# Es öffnet sich die Microsoft-Anmeldung.
# Hier mit dem entsprechenden Administratorkonto anmelden.

Add-PowerAppsAccount

# SCHRITT 3
# Alle verfügbaren Power-Platform-Umgebungen anzeigen.
# Die Ausgabe enthält:
# DisplayName     = Anzeigename der Umgebung
# EnvironmentName = Eindeutige ID der Umgebung
# EnvironmentType = Umgebungstyp (z. B. Default, Production, Sandbox)
#
# Die EnvironmentName-ID der gewünschten Umgebung kopieren.

Get-AdminPowerAppEnvironment | Select-Object DisplayName, EnvironmentName, EnvironmentType

# SCHRITT 4
# Neue Governance-Konfiguration definieren.
#
# protectionLevel = "Basic"
# Deaktiviert die Managed-Environment-Funktionalität.
# Die Umgebung wird damit wieder als Unmanaged geführt.

$UpdatedGovernanceConfiguration = [pscustomobject]@{
    protectionLevel = "Basic"
}

# SCHRITT 5
# Managed Environment deaktivieren.
#
# WICHTIG:
# Den Platzhalter durch die zuvor ermittelte EnvironmentName-ID
# ersetzen.
#
# Beispiel für eine Standardumgebung:
# Default-xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx
#
# Der Befehl überträgt die neue Governance-Konfiguration
# an die ausgewählte Power-Platform-Umgebung.

Set-AdminPowerAppEnvironmentGovernanceConfiguration `
    -EnvironmentName "<Deine EnvironmentName>" `
    -UpdatedGovernanceConfiguration $UpdatedGovernanceConfiguration

# SCHRITT 6
# Ergebnis überprüfen.
#
# Eine Rückmeldung mit dem HTTP-Statuscode 202 (Accepted)
# bedeutet, dass Microsoft die Anfrage angenommen hat.
#
# Anschließend im Power Platform Admin Center prüfen,
# ob Managed Environments tatsächlich deaktiviert wurde.
#
# https://admin.powerplatform.microsoft.com
#
# Navigation:
# Manage > Environments > Gewünschte Umgebung auswählen
#
# Managed Environments sollte nun als Disabled angezeigt werden.

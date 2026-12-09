# Power Automate - Co-Owner zu einem Flow hinzufuegen

# 1. PowerShell-Modul installieren
Install-Module Microsoft.PowerApps.Administration.PowerShell -Scope CurrentUser -Force

# 2. Am Microsoft 365 Tenant anmelden
Add-PowerAppsAccount

# 3. Alle Umgebungen anzeigen
Get-AdminPowerAppEnvironment

# 4. Alle Flows der gewaehlten Umgebung anzeigen
$EnvironmentName = "DEINE-ENVIRONMENT-ID"

Get-AdminFlow -EnvironmentName $EnvironmentName |
    Select-Object DisplayName, FlowName

# 5. Flow und Benutzer festlegen
$FlowName = "DEINE-FLOW-ID"
$UserObjectId = "DEINE-ENTRA-OBJECT-ID"

# 6. Benutzer als Co-Owner hinzufuegen
Set-AdminFlowOwnerRole `
    -EnvironmentName $EnvironmentName `
    -FlowName $FlowName `
    -PrincipalType User `
    -PrincipalObjectId $UserObjectId `
    -RoleName CanEdit

# 7. Besitzer des Flows kontrollieren
Get-AdminFlowOwnerRole `
    -EnvironmentName $EnvironmentName `
    -FlowName $FlowName

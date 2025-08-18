<#
.SYNOPSIS
    Enforces STIG compliance by enabling password prompt on resume from sleep when on battery.

.DESCRIPTION
    Configures the following policy:
    - Requires users to enter a password upon resume from sleep while on battery power.

.NOTES
    Author          : Abdoulaye CAMARA
    LinkedIn        : linkedin.com/in/cabdoulaye.fr@gmail.com
    GitHub          : github.com/abdoucama10
    Date Created    : 2025-08-18
    Last Modified   : 2025-08-18
    Version         : 1.0
    CVEs            : N/A
    Plugin IDs      : N/A
    STIG-ID         : WN10-CC-000145

.TESTED ON
    Date(s) Tested  : 2025-08-18
    Tested By       : Abdoulaye CAMARA
    Systems Tested  : Windows 10 Pro 21H2
    PowerShell Ver. : 7.1.3

.USAGE
    Run this script as Administrator in PowerShell.
    Example:
    PS C:\> .\WN10-CC-000145.ps1
#>

# Registry path and value
$RegPath = 'HKLM:\SOFTWARE\Policies\Microsoft\Power\PowerSettings\0e796bdb-100d-47d6-a2d5-f7d2daa51f51'
$RegName = 'DCSettingIndex'
$RegValue = 1

# Ensure registry path exists
if (!(Test-Path $RegPath)) {
    New-Item -Path $RegPath -Force | Out-Null
}

# Apply the registry value
Set-ItemProperty -Path $RegPath -Name $RegName -Value $RegValue -Type DWord

# Confirm the setting
$actual = (Get-ItemProperty -Path $RegPath -Name $RegName -ErrorAction SilentlyContinue).$RegName
Write-Host "DCSettingIndex is now set to $actual"

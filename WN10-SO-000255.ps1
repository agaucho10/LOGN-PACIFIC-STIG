<#
.SYNOPSIS
    Configures User Account Control to automatically deny elevation requests for standard users.

.DESCRIPTION
    This script sets the following policy:
    - Automatically denies elevation requests for standard users to prevent unauthorized privilege escalation.

.NOTES
    Author          : Abdoulaye CAMARA
    LinkedIn        : linkedin.com/in/cabdoulaye.fr@gmail.com
    GitHub          : github.com/abdoucama10
    Date Created    : 2025-08-18
    Last Modified   : 2025-08-18
    Version         : 1.0
    CVEs            : N/A
    Plugin IDs      : N/A
    STIG-ID         : WN10-SO-000255

.TESTED ON
    Date(s) Tested  : 2025-08-18
    Tested By       : Abdoulaye CAMARA
    Systems Tested  : Windows 10 Pro 21H2
    PowerShell Ver. : 7.1.3

.USAGE
    Run this script as Administrator in PowerShell.
    Example:
    PS C:\> .\WN10-SO-000255.ps1
#>

# Registry path and value
$RegPath = 'HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\System'
$RegName = 'ConsentPromptBehaviorUser'
$RegValue = 0

# Ensure registry path exists
if (!(Test-Path $RegPath)) {
    New-Item -Path $RegPath -Force | Out-Null
}

# Apply the registry value
Set-ItemProperty -Path $RegPath -Name $RegName -Value $RegValue -Type DWord

# Confirm the setting
$actual = (Get-ItemProperty -Path $RegPath -Name $RegName).$RegName
Write-Host "ConsentPromptBehaviorUser is now set to $actual"

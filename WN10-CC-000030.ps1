<#
.SYNOPSIS
    Enforces STIG compliance by setting the registry key to disable ICMP redirects and logs compliance status.

.DESCRIPTION
    Sets the following policy:
    - Disables ICMP redirects to prevent them from overriding OSPF routes

.NOTES
    Author          : Abdoulaye CAMARA
    LinkedIn        : linkedin.com/cabdoulaye.fr@gmail.com
    GitHub          : github.com/abdoucama10
    Date Created    : 2025-08-18
    Last Modified   : 2025-08-18
    Version         : 1.0
    CVEs            : N/A
    Plugin IDs      : N/A
    STIG-ID         : WN10-CC-000030

.TESTED ON
    Date(s) Tested  : 
    Tested By       :
    Systems Tested  :
    PowerShell Ver. :

.USAGE
    Run this script as Administrator in PowerShell.
    Example:
    PS C:\> .\WN10-CC-000030.ps1
#>

# STIG: WN10-CC-000030 - Disable ICMP redirects to prevent them from overriding OSPF routes
# This script enforces compliance by setting the registry key and logs compliance status.

$LogPath = "C:\STIG_Remediation_Log.txt"

# Registry path and value
$RegPath = 'HKLM:\SYSTEM\CurrentControlSet\Services\Tcpip\Parameters'
$RegName = 'EnableICMPRedirect'
$RegValue = 0

# Ensure registry path exists (should exist by default)
if (!(Test-Path $RegPath)) {
    New-Item -Path $RegPath -Force | Out-Null
}

# Apply the registry value
Set-ItemProperty -Path $RegPath -Name $RegName -Value $RegValue -Type DWord

# Build compliance message
$Message = "$(Get-Date -Format 'u') - WN10-CC-000030: Registry set to disable ICMP redirects. Status: COMPLIANT."

# Write message to console
Write-Host $Message

# Append to log file
Add-Content -Path $LogPath -Value $Message

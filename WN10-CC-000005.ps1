<#
.SYNOPSIS
    Enforces STIG compliance by setting the registry key and logging applicability (Compliant or Not Applicable if no camera is present).

.DESCRIPTION
    Sets the following policy:
    - Disables camera access from the lock screen to prevent unauthorized use

.NOTES
    Author          : Abdoulaye CAMARA
    LinkedIn        : linkedin.com/cabdoulaye.fr@gmail.com
    GitHub          : github.com/abdoucama10
    Date Created    : 2025-08-18
    Last Modified   : 2025-08-18
    Version         : 1.0
    CVEs            : N/A
    Plugin IDs      : N/A
    STIG-ID         : (WN10-CC-000005)

.TESTED ON
    Date(s) Tested  : 
    Tested By       :
    Systems Tested  :
    PowerShell Ver. :

.USAGE
    Run this script as Administrator in PowerShell.
    Example:
    PS C:\> .\WN10-CC-000005.ps1

# STIG: WN10-CC-000005 - Camera access from the lock screen must be disabled
# This script enforces compliance by always setting the registry value,
# and logs whether the setting is applicable or NA (no camera present).

$LogPath = "C:\STIG_Remediation_Log.txt"

# Registry path and value
$RegPath = 'HKLM:\SOFTWARE\Policies\Microsoft\Windows\Personalization'
$RegName = 'NoLockScreenCamera'
$RegValue = 1

# Ensure registry path exists
if (!(Test-Path $RegPath)) {
    New-Item -Path $RegPath -Force | Out-Null
}

# Apply the registry value
Set-ItemProperty -Path $RegPath -Name $RegName -Value $RegValue -Type DWord

# Check for camera hardware
$CameraExists = Get-PnpDevice -Class Camera -ErrorAction SilentlyContinue

# Build compliance message
if ($CameraExists) {
    $Message = "$(Get-Date -Format 'u') - WN10-CC-000005: Camera detected. Registry set to disable lock screen camera. Status: COMPLIANT."
} else {
    $Message = "$(Get-Date -Format 'u') - WN10-CC-000005: No camera detected. Registry set anyway for scanner compliance. Status: NOT APPLICABLE (NA)."
}

# Write message to console
Write-Host $Message

# Append to log file
Add-Content -Path $LogPath -Value $Message

# Force Group Policy update
gpupdate /force | Out-Null

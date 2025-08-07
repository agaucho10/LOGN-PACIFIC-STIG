<#
.SYNOPSIS
    This PowerShell script configures the Account Lockout Policy settings on Windows 10 to comply with STIG requirements (WN10-AC-000005).

.DESCRIPTION
    Sets the following policies:
    - Account lockout threshold to 10 invalid logon attempts
    - Account lockout duration to 15 minutes
    - Reset account lockout counter after 15 minutes
    - Enables Administrator account lockout (Windows 10 22H2+)

.NOTES
    Author          : Abdoulaye CAMARA
    LinkedIn        : linkedin.com/cabdoulaye.fr@gmail.com
    GitHub          : github.com/agaucho10
    Date Created    : 2025-08-07
    Last Modified   : 2025-08-07
    Version         : 1.0
    CVEs            : N/A
    Plugin IDs      : N/A
    STIG-ID         : (WN10-AC-000005)

.TESTED ON
    Date(s) Tested  : 
    Tested By       :
    Systems Tested  :
    PowerShell Ver. :

.USAGE
    Run this script as Administrator in PowerShell.
    Example:
    PS C:\> .\AccountLockoutPolicy.ps1
#>

# --- Begin Account Lockout Policy Configuration ---

# Set Account Lockout Threshold: 10 invalid login attempts
net accounts /lockoutthreshold:10

# Set Account Lockout Duration: 15 minutes
net accounts /lockoutduration:15

# Set Reset Account Lockout Counter: 15 minutes
net accounts /lockoutwindow:15

# Enable Administrator Account Lockout (Windows 10 22H2+)
Try {
    $regPath = "HKLM:\SYSTEM\CurrentControlSet\Control\Lsa"
    $regName = "AllowAdministratorLockout"
    $regValue = 1

    If (-Not (Test-Path $regPath)) {
        New-Item -Path $regPath -Force | Out-Null
    }

    New-ItemProperty -Path $regPath -Name $regName -Value $regValue -PropertyType DWord -Force | Out-Null

    Write-Host "✅ Administrator account lockout enabled (if supported by OS)." -ForegroundColor Green
}
Catch {
    Write-Host "❌ Failed to set registry key: $_" -ForegroundColor Red
}

# --- End Account Lockout Policy Configuration ---

<#


.POLICY SETTINGS
    Policy                            Security Setting
    -------------------------------- -----------------------
    Account lockout duration          15 minutes
    Account lockout threshold         10 invalid logon attempts
    Allow Administrator account lockout Enabled
    Reset account lockout counter after 15 minutes


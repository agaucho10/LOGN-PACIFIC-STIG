# Windows 10 STIG Remediation Scripts

This repository contains PowerShell scripts to enforce security compliance for Windows 10 according to DISA STIGs (Security Technical Implementation Guides). Each script remediates a specific STIG by modifying system settings or registry values and ensures audit logging where applicable.

## Windows 10 STIG Remediation Scripts

This repository contains PowerShell scripts to enforce security compliance for Windows 10 according to DISA STIGs. Each script remediates a specific STIG by modifying system settings or registry values and ensures compliance verification.

### Scripts Included

| STIG ID        | Description                                                   | Script Name                  |
|----------------|---------------------------------------------------------------|------------------------------|
| WN10-CC-000005 | Disable camera access from the lock screen                   | WN10-CC-000005.ps1           |
| WN10-CC-000030 | Disable camera access for all users                           | WN10-CC-000030.ps1           |
| WN10-CC-000145 | Enforce specific UAC elevation behavior                       | WN10-CC-000145.ps1           |
| WN10-SO-000255 | Deny elevation requests automatically for standard users     | WN10-SO-000255.ps1           |
| WN10-CC-000327 | Enable PowerShell Transcription for auditing                 | WN10-CC-000327.ps1           |

### Usage

1. Open PowerShell as Administrator.  
2. Navigate to the script location:
   ```powershell
   cd C:\Path\To\Scripts


# Purpose

These scripts are designed to:

Automatically remediate specific Windows 10 STIGs.

Log changes and provide compliance verification.

Ensure consistent security configuration across systems.

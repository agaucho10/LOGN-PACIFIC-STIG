# Windows 10 STIG Remediation Scripts

This repository contains **PowerShell scripts** to enforce security compliance for Windows 10 according to **DISA STIGs (Security Technical Implementation Guides)**. Each script remediates a specific STIG by modifying system settings, registry values, or local policies, and ensures compliance verification.

---

## Purpose

These scripts are designed to:  

- Automatically remediate specific Windows 10 STIGs.  
- Log changes and provide compliance verification.  
- Ensure consistent security configuration across systems.  

---

## Scripts Included

| STIG ID        | Description                                                   | Script Name                   |
|----------------|---------------------------------------------------------------|------------------------------ |
| WN10-CC-000005 | Disable camera access from the lock screen                    | WN10-CC-000005.ps1            |
| WN10-CC-000030 | Disable camera access for all users                           | WN10-CC-000030.ps1            |
| WN10-CC-000145 | Enforce specific UAC elevation behavior                       | WN10-CC-000145.ps1            |
| WN10-SO-000255 | Deny elevation requests automatically for standard users      | WN10-SO-000255.ps1            |
| WN10-CC-000327 | Enable PowerShell Transcription for auditing                  | WN10-CC-000327.ps1            |
| WN10-AC-000005 | Configure Account Lockout Policy (threshold, duration, admin) | WN10-AC-000005 .ps1           |

---

### Notes
- All scripts modify registry settings or system policies, so administrative privileges are required.
- The scripts are idempotent: safe to run multiple times without unintended effects.
- Tested on Windows 10 Pro (21H2) and Windows 10 22H2 with PowerShell 7.1.3.
- Log files provide a timestamped record of actions and compliance status
---

# References:
DISA STIGs
Microsoft Documentation for Registry and Group Policy settings



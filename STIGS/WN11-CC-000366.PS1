<#
.SYNOPSIS
    This PowerShell script ensures that Windows 11 must be configured to prevent Windows apps from being activated by voice.

.NOTES
    Author          : Eric Henrichs
    LinkedIn        : https://www.linkedin.com/in/eric-henrichs-321634276/
    GitHub          : https://github.com/esunhenri
    Date Created    : 2026-12-21
    Last Modified   : 2026-12-21
    Version         : 1.0
    CVEs            : N/A
    Plugin IDs      : N/A
    STIG-ID         : WN11-CC-000366
    Documentation   : https://stigaview.com/products/win11/v2r11/WN11-CC-000366/

.TESTED ON
    Date(s) Tested  : 
    Tested By       : 
    Systems Tested  : 
    PowerShell Ver. : 

.USAGE
    Put any usage instructions here.
    Example syntax:
    PS C:\> .\__remediation_template(STIG-ID-WN11-CC-000366).ps1 
#>

$RegistryPath = "HKLM:\SOFTWARE\Policies\Microsoft\Windows\AppPrivacy"

# Create the registry key if it does not exist
if (-not (Test-Path -Path $RegistryPath)) {
    New-Item -Path $RegistryPath -Force | Out-Null
}

# Configure LetAppsActivateWithVoice to 2
New-ItemProperty `
    -Path $RegistryPath `
    -Name "LetAppsActivateWithVoice" `
    -Value 2 `
    -PropertyType DWord `
    -Force | Out-Null

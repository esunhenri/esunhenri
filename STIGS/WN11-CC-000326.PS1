<#
.SYNOPSIS
    This PowerShell script ensures that PowerShell script block logging must be enabled on Windows 11.

.NOTES
    Author          : Eric Henrichs
    LinkedIn        : https://www.linkedin.com/in/eric-henrichs-321634276/
    GitHub          : https://github.com/esunhenri
    Date Created    : 2026-12-22
    Last Modified   : 2026-12-22
    Version         : 1.0
    CVEs            : N/A
    Plugin IDs      : N/A
    STIG-ID         : WN11-CC-000326
    Documentation   : https://stigaview.com/products/win11/v2r11/WN11-CC-000326/

.TESTED ON
    Date(s) Tested  : 
    Tested By       : 
    Systems Tested  : 
    PowerShell Ver. : 

.USAGE
    Put any usage instructions here.
    Example syntax:
    PS C:\> .\__remediation_template(STIG-ID-WN11-CC-000326).ps1 
#>

$RegistryPath = "HKLM:\SOFTWARE\Policies\Microsoft\Windows\PowerShell\ScriptBlockLogging"

# Create the registry key if it does not exist
if (-not (Test-Path -Path $RegistryPath)) {
    New-Item -Path $RegistryPath -Force | Out-Null
}

# Enable PowerShell Script Block Logging
New-ItemProperty `
    -Path $RegistryPath `
    -Name "EnableScriptBlockLogging" `
    -Value 1 `
    -PropertyType DWord `
    -Force | Out-Null

Write-Host "PowerShell Script Block Logging successfully enabled." -ForegroundColor Green

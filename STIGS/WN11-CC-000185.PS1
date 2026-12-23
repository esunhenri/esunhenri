<#
.SYNOPSIS
    This PowerShell script ensures that the default autorun behavior must be configured to prevent autorun commands.

.NOTES
    Author          : Eric Henrichs
    LinkedIn        : https://www.linkedin.com/in/eric-henrichs-321634276/
    GitHub          : https://github.com/esunhenri
    Date Created    : 2026-12-22
    Last Modified   : 2026-12-22
    Version         : 1.0
    CVEs            : N/A
    Plugin IDs      : N/A
    STIG-ID         : WN11-CC-000185
    Documentation   : https://stigaview.com/products/win11/v2r11/WN11-CC-000185/

.TESTED ON
    Date(s) Tested  : 
    Tested By       : 
    Systems Tested  : 
    PowerShell Ver. : 

.USAGE
    Put any usage instructions here.
    Example syntax:
    PS C:\> .\__remediation_template(STIG-ID-WN11-CC-000185).ps1 
#>

$RegistryPath = "HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\Explorer"

# Create the registry key if it does not exist
if (-not (Test-Path -Path $RegistryPath)) {
    New-Item -Path $RegistryPath -Force | Out-Null
}

# Configure NoAutorun to 1
New-ItemProperty `
    -Path $RegistryPath `
    -Name "NoAutorun" `
    -Value 1 `
    -PropertyType DWord `
    -Force | Out-Null

Write-Host "AutoRun commands successfully disabled." -ForegroundColor Green

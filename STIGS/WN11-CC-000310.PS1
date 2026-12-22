<#
.SYNOPSIS
    This PowerShell script ensures that users must be prevented from changing installation options.

.NOTES
    Author          : Eric Henrichs
    LinkedIn        : https://www.linkedin.com/in/eric-henrichs-321634276/
    GitHub          : https://github.com/esunhenri
    Date Created    : 2026-12-22
    Last Modified   : 2026-12-22
    Version         : 1.0
    CVEs            : N/A
    Plugin IDs      : N/A
    STIG-ID         : WN11-CC-000310
    Documentation   : https://stigaview.com/products/win11/v2r11/WN11-CC-000310/

.TESTED ON
    Date(s) Tested  : 
    Tested By       : 
    Systems Tested  : 
    PowerShell Ver. : 

.USAGE
    Put any usage instructions here.
    Example syntax:
    PS C:\> .\__remediation_template(STIG-ID-WN11-CC-000310).ps1 
#>

$RegistryPath = "HKLM:\SOFTWARE\Policies\Microsoft\Windows\Installer"

# Create the registry key if it does not exist
if (-not (Test-Path -Path $RegistryPath)) {
    New-Item -Path $RegistryPath -Force | Out-Null
}

# Disable user control over installs
New-ItemProperty `
    -Path $RegistryPath `
    -Name "EnableUserControl" `
    -Value 0 `
    -PropertyType DWord `
    -Force | Out-Null

Write-Host "Allow user control over installs successfully disabled." -ForegroundColor Green

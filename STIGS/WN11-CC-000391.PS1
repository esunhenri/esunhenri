<#
.SYNOPSIS
    This PowerShell script ensures that Internet Explorer must be disabled for Windows 11.

.NOTES
    Author          : Eric Henrichs
    LinkedIn        : https://www.linkedin.com/in/eric-henrichs-321634276/
    GitHub          : https://github.com/esunhenri
    Date Created    : 2026-12-22
    Last Modified   : 2026-12-22
    Version         : 1.0
    CVEs            : N/A
    Plugin IDs      : N/A
    STIG-ID         : WN11-CC-000391
    Documentation   : https://stigaview.com/products/win11/v2r11/WN11-CC-000391/

.TESTED ON
    Date(s) Tested  : 
    Tested By       : 
    Systems Tested  : 
    PowerShell Ver. : 

.USAGE
    Put any usage instructions here.
    Example syntax:
    PS C:\> .\__remediation_template(STIG-ID-WN11-CC-000391).ps1 
#>

# Registry configuration
$RegistryPath = "HKLM:\SOFTWARE\Policies\Microsoft\Internet Explorer\Main"

# Create registry key if it does not exist
if (-not (Test-Path -Path $RegistryPath)) {
    New-Item -Path $RegistryPath -Force | Out-Null
}

# Enable Disable Internet Explorer 11 as a standalone browser
New-ItemProperty `
    -Path $RegistryPath `
    -Name "DisableInternetExplorerApp" `
    -Value 1 `
    -PropertyType DWord `
    -Force | Out-Null

# Configure notification behavior:
# 0 = Never
# 1 = Always
# 2 = Once per user
New-ItemProperty `
    -Path $RegistryPath `
    -Name "NotifyDisableIEOptions" `
    -Value 0 `
    -PropertyType DWord `
    -Force | Out-Null

Write-Host "Internet Explorer 11 standalone browser policy configured." -ForegroundColor Green

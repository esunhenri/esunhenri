<#
.SYNOPSIS
    This PowerShell script ensures that indexing of encrypted files must be turned off (GPO).

.NOTES
    Author          : Eric Henrichs
    LinkedIn        : https://www.linkedin.com/in/eric-henrichs-321634276/
    GitHub          : https://github.com/esunhenri
    Date Created    : 2026-12-23
    Last Modified   : 2026-12-23
    Version         : 1.0
    CVEs            : N/A
    Plugin IDs      : N/A
    STIG-ID         : WN11-CC-000305
    Documentation   : https://stigaview.com/products/win11/v2r11/WN11-CC-000305/

.TESTED ON
    Date(s) Tested  : 
    Tested By       : 
    Systems Tested  : 
    PowerShell Ver. : 

.USAGE
    Put any usage instructions here.
    Example syntax:
    PS C:\> .\__remediation_template(STIG-ID-WN11-CC-000305).ps1 
#>

# Select management type: "GPO" or "Intune"
$ManagementType = "GPO"

switch ($ManagementType) {
    "GPO" {
        $RegistryPath = "HKLM:\SOFTWARE\Policies\Microsoft\Windows\Windows Search"
    }

    "Intune" {
        $RegistryPath = "HKLM:\SOFTWARE\Microsoft\PolicyManager\current\device\Search"
    }

    default {
        throw "Invalid management type. Specify GPO or Intune."
    }
}

$ValueName = "AllowIndexingEncryptedStoresOrItems"

# Create registry key if it does not exist
if (-not (Test-Path -Path $RegistryPath)) {
    New-Item -Path $RegistryPath -Force | Out-Null
}

# Disable indexing of encrypted files
New-ItemProperty `
    -Path $RegistryPath `
    -Name $ValueName `
    -Value 0 `
    -PropertyType DWord `
    -Force | Out-Null

Write-Host "Encrypted file indexing successfully disabled." -ForegroundColor Green

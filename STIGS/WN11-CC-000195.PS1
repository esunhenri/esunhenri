<#
.SYNOPSIS
    This PowerShell script ensures that enhanced anti-spoofing for facial recognition must be enabled on Windows 11 (GPO).

.NOTES
    Author          : Eric Henrichs
    LinkedIn        : https://www.linkedin.com/in/eric-henrichs-321634276/
    GitHub          : https://github.com/esunhenri
    Date Created    : 2026-12-21
    Last Modified   : 2026-12-21
    Version         : 1.0
    CVEs            : N/A
    Plugin IDs      : N/A
    STIG-ID         : WN11-AU-000195
    Documentation   : https://stigaview.com/products/win11/latest/WN11-CC-000195/

.TESTED ON
    Date(s) Tested  : 
    Tested By       : 
    Systems Tested  : 
    PowerShell Ver. : 

.USAGE
    Put any usage instructions here.
    Example syntax:
    PS C:\> .\__remediation_template(STIG-ID-WN11-AU-000195).ps1 
#>


# Select management type: "GPO" or "Intune"
$ManagementType = "GPO"

switch ($ManagementType) {
    "GPO" {
        $RegistryPath = "HKLM:\SOFTWARE\Policies\Microsoft\Biometrics\FacialFeatures"
        $ValueName = "EnhancedAntiSpoofing"
    }

    "Intune" {
        $RegistryPath = "HKLM:\SOFTWARE\Microsoft\Policies\PassportForWork\Biometrics"
        $ValueName = "FacialFeaturesUseEnhancedAntiSpoofing"
    }

    default {
        throw "Invalid management type. Specify GPO or Intune."
    }
}

# Ensure the registry key exists
if (-not (Test-Path -Path $RegistryPath)) {
    New-Item -Path $RegistryPath -Force | Out-Null
}

# Enable Enhanced Anti-Spoofing
New-ItemProperty `
    -Path $RegistryPath `
    -Name $ValueName `
    -Value 1 `
    -PropertyType DWord `
    -Force | Out-Null

Write-Host "Enhanced Anti-Spoofing successfully enabled." -ForegroundColor Green

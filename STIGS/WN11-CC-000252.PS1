<#
.SYNOPSIS
    This PowerShell script ensures that Windows 11 must be configured to disable Windows Game Recording and Broadcasting.

.NOTES
    Author          : Eric Henrichs
    LinkedIn        : https://www.linkedin.com/in/eric-henrichs-321634276/
    GitHub          : https://github.com/esunhenri
    Date Created    : 2026-12-22
    Last Modified   : 2026-12-22
    Version         : 1.0
    CVEs            : N/A
    Plugin IDs      : N/A
    STIG-ID         : WN11-CC-000252
    Documentation   : https://stigaview.com/products/win11/v2r11/WN11-CC-000252/

.TESTED ON
    Date(s) Tested  : 
    Tested By       : 
    Systems Tested  : 
    PowerShell Ver. : 

.USAGE
    Put any usage instructions here.
    Example syntax:
    PS C:\> .\__remediation_template(STIG-ID-WN11-CC-000252).ps1 
#>

# Select management type: "GPO" or "Intune"
$ManagementType = "GPO"

# Check Windows edition
$WindowsEdition = Get-ItemPropertyValue `
    -Path "HKLM:\SOFTWARE\Microsoft\Windows NT\CurrentVersion" `
    -Name "EditionID"

if ($WindowsEdition -match "LTSC") {
    Write-Host "N/A: Windows 11 LTSC detected. No configuration required." -ForegroundColor Yellow
    return
}

# Configure registry settings based on management type
switch ($ManagementType) {
    "GPO" {
        $RegistryPath = "HKLM:\SOFTWARE\Policies\Microsoft\Windows\GameDVR"
        $ValueName = "AllowGameDVR"
    }

    "Intune" {
        $RegistryPath = "HKLM:\SOFTWARE\Microsoft\PolicyManager\current\device\ApplicationManagement"
        $ValueName = "AllowGameDVR"
    }

    default {
        throw "Invalid management type. Specify GPO or Intune."
    }
}

# Create registry key if it does not exist
if (-not (Test-Path -Path $RegistryPath)) {
    New-Item -Path $RegistryPath -Force | Out-Null
}

# Disable Windows Game Recording and Broadcasting
New-ItemProperty `
    -Path $RegistryPath `
    -Name $ValueName `
    -Value 0 `
    -PropertyType DWord `
    -Force | Out-Null

Write-Host "Windows Game Recording and Broadcasting successfully disabled." -ForegroundColor Green

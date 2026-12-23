<#
.SYNOPSIS
    This PowerShell script ensures that the built-in guest account must be renamed.

.NOTES
    Author          : Eric Henrichs
    LinkedIn        : https://www.linkedin.com/in/eric-henrichs-321634276/
    GitHub          : https://github.com/esunhenri
    Date Created    : 2026-12-22
    Last Modified   : 2026-12-22
    Version         : 1.0
    CVEs            : N/A
    Plugin IDs      : N/A
    STIG-ID         : WN11-SO-000025
    Documentation   : https://stigaview.com/products/win11/v2r11/WN11-SO-000025/

.TESTED ON
    Date(s) Tested  : 
    Tested By       : 
    Systems Tested  : 
    PowerShell Ver. : 

.USAGE
    Put any usage instructions here.
    Example syntax:
    PS C:\> .\__remediation_template(STIG-ID-WN11-SO-000025).ps1 
#>

# Desired Guest account name
$NewGuestName = "DisabledGuest"

# Get the built-in Guest account (SID ends in -501)
$GuestAccount = Get-LocalUser |
    Where-Object { $_.SID.Value -match '-501$' }

if (-not $GuestAccount) {
    Write-Host "ERROR: Built-in Guest account was not found." -ForegroundColor Red
    return
}

# Rename the built-in Guest account
try {
    Rename-LocalUser `
        -Name $GuestAccount.Name `
        -NewName $NewGuestName `
        -ErrorAction Stop

    Write-Host "COMPLIANT: Guest account renamed to $NewGuestName." -ForegroundColor Green
}
catch {
    Write-Host "ERROR: Failed to rename Guest account. $_" -ForegroundColor Red

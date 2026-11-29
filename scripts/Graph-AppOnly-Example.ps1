# Supplementary reproduction example; not the original captured lab script.
[CmdletBinding()]
param(
    [Parameter(Mandatory)][guid]$TenantId,
    [Parameter(Mandatory)][guid]$ClientId,
    [Parameter(Mandatory)][string]$Thumbprint,
    [Parameter(Mandatory)][string]$TestUserUpn,
    [switch]$RunNegativeWriteTest
)
$ErrorActionPreference = 'Stop'
# Use only a dedicated disposable user in a lab tenant.
if (Get-MgContext) { Disconnect-MgGraph | Out-Null }
Connect-MgGraph -TenantId $TenantId -ClientId $ClientId `
    -CertificateThumbprint $Thumbprint -ContextScope Process -NoWelcome
try {
    $context = Get-MgContext
    $context | Format-List ClientId,TenantId,AuthType,Scopes
    if ($context.AuthType -ne 'AppOnly' -or $context.ClientId -ne $ClientId.ToString()) {
        throw 'Unexpected Graph authentication context.'
    }
    $before = Get-MgUser -UserId $TestUserUpn `
        -Property Id,DisplayName,UserPrincipalName,Department,JobTitle,AccountEnabled
    $before | Format-List DisplayName,Department,JobTitle,AccountEnabled
    if ($RunNegativeWriteTest) {
        if ($TestUserUpn -notmatch '^APP-Test-') {
            throw 'Use a dedicated APP-Test-* disposable account for the negative test.'
        }
        $denied = $false
        try {
            Update-MgUser -UserId $before.Id -JobTitle 'Unauthorized Modification Test' -ErrorAction Stop
        } catch {
            $details = $_ | Out-String
            if ($details -notmatch '403|Forbidden|Authorization_RequestDenied') { throw }
            $denied = $true
            Write-Output 'Expected authorization denial observed.'
        }
        if (-not $denied) {
            throw 'Unexpected write success. Stop and restore the disposable account using an authorized administrator.'
        }
        $after = Get-MgUser -UserId $before.Id -Property JobTitle
        if ($after.JobTitle -ne $before.JobTitle) { throw 'JobTitle changed unexpectedly.' }
        Write-Output 'JobTitle unchanged.'
    }
} finally { Disconnect-MgGraph | Out-Null }

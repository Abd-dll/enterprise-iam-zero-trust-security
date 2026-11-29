# PowerShell scripts

| File | Purpose |
|---|---|
| `Script1.ps1` | Original provisioning: groups, users, resource group and Automation Account |
| `Script2.ps1` | Original Finance catalog and resource requests |
| `Script3.ps1` | Original Azure Automation MI positive and negative read tests |
| `Graph-AppOnly-Example.ps1` | Supplementary reproduction example assembled from the lab commands; not an uploaded original or independently executed artifact |

The three original files retain the user's command logic. Only private configuration values were replaced with explicit placeholders, and line endings may differ. They are historical artifacts rather than a full, production-safe deployment pipeline.

## Replace placeholders

| Placeholder | Supply |
|---|---|
| `<YOUR_TENANT_DOMAIN>` | Verified domain for the dedicated lab tenant |
| `<ENTER_A_TEMPORARY_LAB_PASSWORD>` | Temporary unique strong test credential; preferably use one per account and prompt/store securely instead of editing source |
| `<YOUR_GROUP_OBJECT_ID>` | Object ID of the intended catalog group (use assigned `ACC-FIN-SENSITIVE` for the final sensitive access design, not a dynamic department group) |
| `<YOUR_ENTERPRISE_APP_SERVICE_PRINCIPAL_OBJECT_ID>` | Enterprise application's service principal Object ID, not OAuth Client ID |
| `<YOUR_AZURE_SUBSCRIPTION_ID>` | Dedicated lab Azure subscription ID |

**Important:** Script1 uses the same password profile for all created accounts, disables forced password change, and has no idempotence or robust rollback. Rotate the original credential if the lab accounts still exist. For any real reproduction use per-user credentials, enforced change at first sign-in where appropriate, safe input handling, and verify the intended external identity flow. The original Script1 direct Guest-type creation is not a true B2B invitation demonstration. Script2 assumes an authorized Graph session, and can create duplicate catalog resources or fail on a rerun. Script3 is intended to execute in Azure Automation, not on a local workstation without an assigned identity. It deliberately ends with an out-of-scope read and may mark the job Failed even though the negative test passed.

## Prerequisites

Microsoft Graph PowerShell SDK, Az PowerShell (`Az.Accounts`, `Az.Resources`, `Az.Automation`), required Entra license/roles and Azure deployment rights. Use a lab-only subscription and validate current context before creating any object. Script3 requires system-assigned MI and Reader on `RG-Automation-Target`; `RG-Finance` must exist and be unauthorized. No Graph permissions are needed for Script3.

## Certificate reproduction (Windows)

```powershell
$cert = New-SelfSignedCertificate -Subject 'CN=Automation-App-01' `
    -CertStoreLocation 'Cert:\CurrentUser\My' -KeyExportPolicy NonExportable `
    -KeySpec Signature -KeyLength 2048 -KeyAlgorithm RSA `
    -HashAlgorithm SHA256 -NotAfter (Get-Date).AddMonths(3)
Export-Certificate -Cert $cert -FilePath '.\Automation-App-01.cer'
$cert.Thumbprint
```

Create the single-tenant application and corresponding enterprise application, upload only the public certificate, grant Graph Application `User.Read.All` and admin consent. No client secret. The example script accepts tenant/client IDs, certificate thumbprint and disposable test user's UPN. Do not target a real or privileged user in the write test. Private key stays local. Disconnect Graph before switching identity/permissions. The original `.cer` is intentionally excluded; generate a new one.

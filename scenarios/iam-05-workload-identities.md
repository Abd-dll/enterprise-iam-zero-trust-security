# IAM-05 — Workload identities and least privilege

## A. Certificate-based Service Principal

The single-tenant `Automation-App-01` application and its service principal were created using Graph PowerShell (E44). A local RSA 2048-bit self-signed certificate, SHA-256, non-exportable private key, three-month validity, was generated in `Cert:\CurrentUser\My`; only the public `.cer` was exported (E45). The supplied certificate was inspected and is not included in the repository. Graph application permission `User.Read.All` was granted with admin consent (E46).

```mermaid
sequenceDiagram
    participant P as Local PowerShell
    participant E as Entra token endpoint
    participant G as Microsoft Graph
    P->>E: Client ID + signed client assertion
    E-->>P: App-only access token
    P->>G: GET user with token
    G-->>P: User profile returned
    P->>G: PATCH jobTitle with token
    G-->>P: 403 Authorization_RequestDenied
```

E47 shows `AuthType: AppOnly`, `User.Read.All`, and the returned profile of `IT-Admin-01`. E48 shows `Set-MgUser -UserId $UserId -JobTitle "Change"` (SDK error reports Update-MgUser) rejected with HTTP 403 and `Authorization_RequestDenied`. The variable value at the write command is not printed; the test was conducted in the same lab context according to the author. A disposable nonprivileged target is recommended for reproductions. No post-write check is supplied.

![Graph permission](../evidence/46-graph-application-permission.png)

![Read succeeded](../evidence/47-graph-app-only-read.png)

![Write denied](../evidence/48-graph-write-denied.png)

## B. System-assigned Managed Identity

`Automation-Acc-01` has a managed identity. The actual Reader grant targets `RG-Automation-Target` (E49). `RB-ResourceGroup`, PowerShell 7.2, executes `Connect-AzAccount -Identity` then reads the authorized resource group and attempts to list resources in `RG-Finance` (Script3). The latter returns HTTP 403 Forbidden with `Microsoft.Resources/subscriptions/resourceGroups/resources/read` (E50). The target RG object is returned with `ProvisioningState: Succeeded`. The deliberate terminating error can mark the job failed even though the security test passed.

![Scoped Reader grant](../evidence/49-managed-identity-reader-assignment.png)

![Managed identity result](../evidence/50-managed-identity-rbac-result.png)

The authorized resource listing has no visible returned resource in the capture; do not claim a nonempty inventory. The target-scope write check was intentionally not run. Reader is a read-only management-plane role, but the cross-scope test does not establish write denial in the allowed scope independently.

## Comparison

| | Certificate service principal | Managed identity |
|---|---|---|
| Execution | Local Windows PowerShell | Azure Automation sandbox |
| Credential | Locally managed private key; public cert registered | Azure-managed credential |
| API | Microsoft Graph | Azure Resource Manager |
| Authorization | Application role `User.Read.All` | Azure RBAC Reader |
| Boundary | Tenant-wide user profile read | Single target RG |
| Negative test | Write refused | Cross-RG read refused |

See [scripts](../scripts/README.md) for the original runbook and an additional reproduction example for Graph.

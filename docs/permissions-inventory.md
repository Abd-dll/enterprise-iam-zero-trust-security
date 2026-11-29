# Permissions inventory

This inventory is not a tenant-wide export. It records permissions visible in scripts or evidence and those required for reproduction. Check the effective grants before running any operation.

| Identity / context | Permissions / role | Scope | Evidence |
|---|---|---|---|
| Provisioning operator, delegated Graph | `User.ReadWrite.All`, `Group.ReadWrite.All`, `GroupMember.ReadWrite.All` | Delegated; actual access also depends on operator's directory role | Script1 requested scopes; not proof of every consent |
| Governance operator | Entitlement Management write permission and appropriate governance role | Catalog/tenant as required | Script2 assumes pre-existing authorized Graph session |
| `IT-Admin-01` | Groups Administrator | Entra directory, tenant scope | E39/E42/E43; activation settings not exported |
| `IT-Operator-01` | Reader | `RG-IT` | E39–E41 |
| `Automation-App-01` | Graph application `User.Read.All` | Tenant-wide user profile read | E46–E48 |
| `Automation-Acc-01` system-assigned MI | Azure RBAC Reader | `RG-Automation-Target` | E49–E50 |
| `ACC-FIN-SENSITIVE` | Reader (reported design) | `RG-Finance` | No full RBAC assignment export |
| `ACC-CONTRACTORS` | Reader (reported design) | `RG-Contractor` | E11–E12 show resulting access boundary, not role assignment record |

No Graph application permission is required for the ARM-only runbook. No additional application grant was shown for `Automation-App-01`. The absence of any other grants or inherited permissions was not exhaustively audited. Graph application IDs are distinct from directory object IDs; Azure RBAC assignments use the principal's object ID.

## Suggested checks (administrator session, read-only)

```powershell
# Use appropriately consented delegated scopes in a lab session.
$sp = Get-MgServicePrincipal -Filter "displayName eq 'Automation-App-01'"
$sp | Select-Object DisplayName, Id, AppId
Get-MgServicePrincipalAppRoleAssignment -ServicePrincipalId $sp.Id -All
$aa = Get-AzAutomationAccount -ResourceGroupName 'IAM-proj' -Name 'Automation-Acc-01'
Get-AzRoleAssignment -ObjectId $aa.Identity.PrincipalId
```

The commands above are supplementary reproduction guidance, not captured test output. Resolve app-role GUIDs against the resource service principal and inspect subscription/management group inheritance and group-based grants. Do not publish tenant-specific output without review.

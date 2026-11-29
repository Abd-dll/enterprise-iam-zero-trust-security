# Licensing and costs

## Entra prerequisites

The author initially had access to premium Entra features but found Automatic Assignment Policies and Lifecycle Workflows unavailable without the appropriate Governance entitlement. A free Governance trial was subsequently obtained and the automatic assignment and LCW scenarios were completed. The exact SKU assignment per test identity and the trial end date were not exported.

Check current Microsoft licensing requirements before repeating the lab: Conditional Access, dynamic groups, PIM, access reviews, Entitlement Management, Lifecycle Workflows and Identity Protection may require different premium licenses and licensed users. Do not assume a trial or a school license grants all features. Guest governance may have separate billing requirements. See [official licensing documentation](https://learn.microsoft.com/en-us/entra/id-governance/licensing-fundamentals).

## Azure resources

| Resource | Cost consideration |
|---|---|
| Resource groups | No separate RG fee; contained resources may be billable |
| Azure Automation | Job execution time and additional services can be billed; inspect current free allowance and actual usage |
| Graph PowerShell / app registration | No standalone Azure compute resource required for the local test; Entra licensing and underlying services still apply |
| Log Analytics / Sentinel | Not deployed; no cost claim for a future deployment |

The lab used France Central for observed resource groups/Automation. No invoice or cost export was provided; total spend cannot be verified. Review Cost Management, subscription quotas and trial expiry. Avoid creating unnecessary resources; delete only lab-owned objects after preserving evidence. [Azure Automation pricing](https://azure.microsoft.com/pricing/details/automation/).

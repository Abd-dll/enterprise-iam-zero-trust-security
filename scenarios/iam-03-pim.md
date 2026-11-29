# IAM-03 — Privileged Identity Management

## Azure resource PIM

`IT-Operator-01` received Reader eligibility on `RG-IT` (E39). Before activation, Cloud Shell reported no valid subscription (E40). After activation, `Get-AzResourceGroup` returned `RG-IT` (E41). The first result is a Cloud Shell access symptom, not a raw ARM authorization error; together with the role inventory and author-reported activation, the results support the before/after lab demonstration.

![Before activation](../evidence/40-pim-operator-before-activation.png)

![Reader access after activation](../evidence/41-pim-operator-rg-read.png)

## Entra directory PIM

`IT-Admin-01` received Groups Administrator eligibility (E39). A disposable assigned security group `LAB-PIM-Entra-Probe` was used. Before activation, Delete was unavailable (E42); after activation, deletion succeeded (E43). This differs from the planned description-only modification; the actual deletion was confined to the disposable group.

![Before elevation](../evidence/42-pim-group-delete-unavailable.png)

![After elevation](../evidence/43-pim-group-delete-success.png)

## Limits

Groups Administrator is a tenant-level directory role, not scoped to the probe group. Reader is an Azure role scoped to the IT RG. Exact activation duration, justification, MFA settings, expiry and post-expiry access were not captured. A complete JIT control assessment requires verifying those settings and repeating tests after deactivation/expiry; no such results are invented here.

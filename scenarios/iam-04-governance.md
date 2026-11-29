# IAM-04 — Entitlement Management and Access Reviews

## Finance request and review

`CAT-Finance` and `AP-Finance-Sensitive` were created. E04 shows catalog resources including `ACC-FIN-SENSITIVE` and Demo App, plus the package. `Finance-Employee-01` can request the package (E05) and the manager's approvals page displays the pending request (E06). The intended Azure access is via the assigned group and Reader on Finance RG, not a direct Azure resource inside the package. The source script's catalog group ID is anonymized; the script comment describes SG-Finance, while the later catalog evidence shows `ACC-FIN-SENSITIVE`.

The Finance review configuration was **weekly**, starting 25 Nov, lasting one day, with `Finance-Manager-01` as reviewer, justification required and remove access if no response (E07). No final reviewer decision or applied removal is shown.

![Finance review](../evidence/07-finance-review-settings.png)

## Contractor access

`AP-Contractor-Temporary` in `Cat-External` uses `ACC-CONTRACTORS / Member` and Finance manager approval, as shown in E08. E09–E10 record request availability and approval workflow. Contractor Cloud Shell returned `RG-Contractor` but `Get-AzResourceGroup -Name RG-Finance` returned “Provided resource group does not exist” (E11). A separate administrator listing establishes that `RG-Finance` exists (E12). This is observed access isolation in the test context, not an explicit 403 or independent proof of the entire role-assignment chain. Actual package expiry was not captured. The script sets `UserType=Guest` directly; external B2B invitation/redemption was not demonstrated.

![Contractor scope result](../evidence/11-contractor-rbac-denied.png)

## Automatic assignment

`AP-Finance-Auto` / `AP-Finance-AutoPol` uses department Finance and the single Mover UPN. Automatic creation/removal enabled; retention before removal one hour (E13). E14 shows two active packages, E21 shows `AP-Finance-Auto` expired after transition, and E25 shows both expired. The sensitive package is distinct from the automatic package. The active sensitive package in E14 shows an end date of 27 Dec (not the initial seven-day plan), but the full policy duration is not independently verified.

![Automatic policy](../evidence/13-automatic-assignment-policy.png)

![Active assignments](../evidence/14-mover-active-packages.png)

![Automatic assignment expired](../evidence/21-mover-auto-package-expired.png)

See [IAM-01](iam-01-lifecycle.md) for the Mover's final state. The automatic entitlement is an independently processed mechanism; do not attribute all removals to the lifecycle workflow.

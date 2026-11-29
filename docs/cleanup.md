# Cleanup and rollback

Perform only in the lab tenant after saving redacted evidence and reviewing dependencies. This is a proposed sequence, not a completed operation or bulk deletion script.

1. Confirm current administrator access and emergency access paths; keep all production/shared identities and resources. Record exact IDs and ownership privately.
2. Disable the dedicated Conditional Access pilots and Lifecycle Workflow schedules; verify no unintended scope remains. Preserve native logs where needed.
3. Remove lab access-package assignments, review definitions and policies. Remove packages and catalog resources, then lab-only catalogs; check dependencies and any access obtained outside packages.
4. Deactivate and remove lab PIM eligibility and active assignments (both directory and Azure scopes); remove lab-only Azure RBAC assignments, including MI and access groups. Confirm inheritance and propagation.
5. Remove Graph app-role grants for `Automation-App-01`; remove the certificate credential, then delete the lab app registration/service principal as appropriate. Remove the matching local certificate from the Windows certificate store only after verifying its thumbprint and ownership. Never delete unrelated certificates.
6. Stop/delete `RB-ResourceGroup` and `Automation-Acc-01` if dedicated. Deleting a system-assigned MI's resource removes its managed identity lifecycle association; verify stale role assignments separately.
7. Delete dedicated fictional users and groups after checking dependencies. Do not delete tenant-wide or pre-existing unified groups shown in the screenshots. Revoke sessions as appropriate. Rotate the original shared lab password immediately if any affected accounts remain.
8. Inspect `IAM-proj`, `RG-Finance`, `RG-Contractor`, `RG-IT`, `RG-Automation-Target`; delete only verified lab-only resources/RGs. Confirm no paid workloads, diagnostics or unwanted trial renewals remain.
9. Recheck Cost Management and identity/role inventory. Review the public repository and Git history for secrets and personal information before publishing.

No automatic deletion is supplied because the exact object inventory and dependencies must be confirmed in the actual tenant.

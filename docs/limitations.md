# Limitations and follow-up

- Evidence is a curated snapshot, not a complete immutable audit trail. The 50 supplied images were inspected; some are kept private. Portal screenshots may be in French while this repository is in English.
- The initial script uses inline department data and a shared password profile, does not implement idempotence, and creates a directory Guest-type object directly rather than showing an external B2B invitation/redemption. No invalid-input or rerun test was supplied. A guest type alone does not prove a real external identity.
- The Joiner is enabled and has the onboarding group, but also `ACC-FIN-SENSITIVE`; the source of the latter is unknown. Do not claim no sensitive access for new hires.
- The Mover lost both Finance packages and changed dynamic group; the final onboarding group is `ACC-EMPLOYEE-ONBOARDING`, not a dedicated HR group. No direct Mover Finance RG denial screenshot was supplied.
- Leaver account disable and sign-in refusal are observed; `SG-Finance` remains due to attribute-based membership. Token revocation, Teams removal and complete effective-access revocation are not independently verified.
- Review policy configuration is shown, not completed reviewer decisions or applied removal. Contractor expiry was not verified.
- CA-01 report-only assessment and authentication prompts are shown; no final sign-in authentication-method record establishes completed phishing-resistant enforcement. CA-02-Risk-Pilot failure is shown, but no risk-level field or detection details confirm risk as the trigger. No verified emergency access exclusion/rollback evidence; screenshots show zero exclusions on the narrow policies.
- PIM role behavior before/after activation was observed, but no post-expiry re-test or complete activation history/justification/settings export is available.
- Graph read target was `IT-Admin-01` (not the initially proposed disposable account); a write request using `$UserId` was rejected. Use a disposable nonprivileged test user for reproduction; post-write verification was not captured.
- MI read outside the target was denied; target RG write and inventory of a nonempty target RG were not demonstrated. The script intentionally terminates at the unauthorized request.
- Monitoring phase was skipped as a dedicated deliverable. Native logs were consulted but centralized ingestion and KQL/SIEM investigations were not implemented.
- Cleanup and publication are separate from the implementation; neither is asserted complete here. No scripts were executed against the author's tenant during documentation.

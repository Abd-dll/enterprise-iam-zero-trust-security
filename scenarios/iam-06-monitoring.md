# IAM-06 — Monitoring and investigation (deferred dedicated phase)

The author consulted native logs during scenario validation and troubleshooting, including the Conditional Access activity details (E38) and Azure Automation job output (E50). Application assignment failures, PIM UI outcomes and JML state snapshots provide additional operational evidence.

A dedicated investigation phase was intentionally skipped after completing the core IAM scenarios. No Log Analytics workspace, diagnostic export, KQL query collection, Sentinel detection, centralized incident investigation or threat response automation was implemented for this deliverable. No attack or risk detection is asserted from the observed sign-in failures.

## Future work

For a future Cloud Security/SecOps project, configure diagnostics before generating events, estimate ingestion/retention costs, and use KQL to correlate `SigninLogs`, `AuditLogs`, workload sign-ins and Azure activity. Reconstruct timelines using real timestamps, actor/target details and correlation IDs where available. Validate PIM activation and expiry, JML task history and package removal provenance, and distinguish authorization failure from authentication failure. The proposed future work is not counted as an implemented control here.

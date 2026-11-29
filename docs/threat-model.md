# Threat model

Qualitative lab threat model, not a formal penetration test. Assets: user identities and profiles, group membership, privileged roles, Azure management-plane access, application credentials, and evidence/logs.

| Threat / misuse | Control implemented or designed | Evidence | Residual risk / next control |
|---|---|---|---|
| Manual membership manipulation | Dynamic group rules | E03 rejected operation | Error alone does not isolate the cause; protect authoritative HR attributes |
| Unapproved business access | Package requests and manager approval | E05–E10 | Review enforcement and denial cases not fully captured; prevent bypass through direct assignments |
| Access retained after transfer | Automatic assignment removal, LCW package removal | E14, E21, E25, E26 | Asynchronous delay; effective Finance RG revocation not independently retested for Mover |
| Departed employee signs in | Disabled account and offboarding tasks | E22–E23 | Dynamic membership remains; verify token revocation and residual roles separately |
| Credential phishing / unauthorized application access | CA pilot, MFA/passkey onboarding, assignment required | E27–E38 | No proven completed phishing-resistant sign-in or specific Identity Protection detection; pilot scopes are limited |
| Standing privileged access | PIM eligibility | E39–E43 | No post-expiry test; ensure role settings and emergency access are independently checked |
| Compromised workload credential | Certificate-based Graph app-only with read-only permission | E45–E48 | Tenant-wide user profile exposure; rotate cert, restrict execution host, reduce permission if requirements allow |
| Workload moves laterally across Azure RGs | Managed identity scoped Reader | E49–E50 | Other inherited grants not exhaustively enumerated; no write test in target RG |
| Credentials exposed in source control | Sanitized script placeholders, no certificate included | Repository review | Original shared password must be rotated if accounts remain; scan Git history and review screenshot crops |
| Attack not detected | Native activity/sign-in evidence | E38 and lab observations | Centralized telemetry, alerting, KQL investigations and incident response deferred |

Trust boundaries: local execution host → Entra token endpoint → Graph; Azure Automation sandbox → managed identity endpoint → ARM; simulated HR administrator → identity attributes → policy/workflow engines. These boundaries carry credentials, tokens or authorization decisions and should be independently monitored in production.

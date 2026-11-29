# Security decisions and deviations

| Decision | Rationale and outcome |
|---|---|
| Use native Lifecycle Workflows instead of custom JML orchestration | Demonstrates managed lifecycle scheduling and governance integration. Global interval changed to one hour; author reported all three workflows succeeded. Task-level history is not included in the uploaded archive. |
| Enable automatic assignment only after Governance trial | Initially unavailable with existing entitlements; author obtained a Governance trial. Automatic policy created and removed the Mover's assignment, with a one-hour retention setting. |
| Use actual group names rather than planned DYN names | `SG-*` are observed. Mover ends in `ACC-EMPLOYEE-ONBOARDING` rather than the initially planned HR-specific group. Joiner has a sensitive Finance group in its final state; origin requires investigation. |
| Configure weekly Finance review | Actual screenshot shows weekly review, one-day duration, Finance manager, remove access on no response. Planned monthly review was not implemented as written. No completed decision/application proof. |
| Skip custom `CA-02-Finance-Azure-MFA` | Microsoft enforces mandatory MFA for covered Azure management operations. This avoids redundant lab work; the platform requirement and a custom policy are not identical in coverage. Do not count this policy as deployed. |
| Use `CA-02-Risk-Pilot` for actual HR pilot | Enabled policy and failed grant evaluation after a VPN test are captured. A risk level or risk detection is not captured; the policy name and VPN alone are insufficient to prove risk-based triggering. |
| Limit Graph application to `User.Read.All` | Read-only user profiles at tenant scope. No Graph write grant was shown. Prefer a narrower permission when full profiles are unnecessary. |
| Use certificate locally and managed identity for Azure-hosted code | Contrast credential management and authorization models. Certificate public part was uploaded to Entra; local private key marked non-exportable. A managed identity avoids manual credentials. |
| Do not run MI target-RG write test | Owner accepted the Reader role definition and cross-scope negative test. Record in-scope write as NOT RUN, not PASS. |
| Defer dedicated monitoring | Native logs consulted during the lab. Log Analytics, centralized correlation, KQL and Sentinel are future project scope. |
| Do not publish certificate or actual tenant configuration values | Public certificate is not a private key, but is unnecessary for reproduction; generate a new one. Original password, domain and IDs are replaced in scripts. |

## Troubleshooting notes

**Graph token context.** The application initially got an insufficient-privileges error despite the portal showing consent. Disconnecting/reconnecting resolved it according to the author; a stale token is a plausible explanation, not proven by inspecting the old token. Confirm current client ID and `AuthType` before testing.

**Runbook publication.** Portal showed `New` with Start disabled after a reported successful publication. PowerShell state check showed `Edit`; publication via PowerShell was followed by successful access to Start. Exact backend/portal cause was not established.

**Lifecycle scheduling.** Initially no next execution was shown and only Mover appeared in the evaluated user scope. Graph later returned all three enabled and scheduling-enabled. The user reported successful completion. The captured initial Leaver state with scheduling disabled is not the final state.

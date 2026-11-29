# IAM-02 — Conditional Access and application assignment

## Application assignment

The Graph Command Line Tools enterprise application rejected the unassigned `JML-Joiner-01` (AADSTS50105, E27). This is an application assignment restriction, not a global ban on Graph or evidence of an attack. The planned Finance-vs-HR comparison was not independently captured.

## Admin pilot

`CA-01-Admin-StrongAuth` was scoped to a single user and all resources in the report-only screenshot (E28). E29 shows an unsatisfied grant evaluation; later E30–E32 show Authenticator number matching and passkey setup prompts for the IT admin. These establish the evaluation and authentication onboarding, not proof of a successful phishing-resistant sign-in. Final grant configuration and authentication-method details were not exported.

![Report-only policy](../evidence/28-admin-ca-report-only.png)

## HR pilot

The originally planned Finance-specific Azure MFA policy was deliberately omitted because Microsoft already enforces MFA for covered Azure management operations. The actual second policy is `CA-02-Risk-Pilot`. E34 shows it enabled, targeting one user, all resources and requiring MFA; E35 shows baseline My Access access, E36 records a VPN connection (private only), E37 shows MFA registration, and E38 shows a failed policy evaluation. A trusted named location was also configured (E33).

![Pilot evaluation](../evidence/38-risk-pilot-sign-in-evaluation.png)

No explicit sign-in risk level, risk detection record, or exact condition configuration was captured. Do not claim a confirmed risky sign-in or actual attack based on a VPN and MFA prompt. The original proposal to use report-only risk pilot changed to an enabled pilot. The two policy summaries show zero exclusions and one included user; an emergency access and rollback check remains recommended.

See [security decisions](../docs/security-decisions.md) for the skipped Finance CA and the distinction between platform MFA and tenant policy coverage.

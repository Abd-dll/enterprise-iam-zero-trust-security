# Enterprise IAM & Zero Trust Security

**Hands-on Microsoft Entra ID and Azure IAM lab | Contoso Financial Services (fictional organization)**

A portfolio project implementing identity governance, lifecycle automation, conditional access, just-in-time privileged access, and least-privilege workload identities in a dedicated lab tenant. The implementation uses Microsoft Graph PowerShell, Azure PowerShell, the Microsoft Entra admin center and Azure Automation.

## Architecture

```mermaid
flowchart TD
    HR[Simulated HR attributes / Graph PowerShell] --> U[Entra users: IT, Finance, HR]
    U --> D[Department dynamic groups]
    U --> L[Lifecycle Workflows: Joiner / Mover / Leaver]
    D --> E[Entitlement Management: request / review / automatic policy]
    E --> G[Assigned access groups]
    L --> G
    G --> R[Azure RBAC at resource group scope]
    U --> CA[Conditional Access / app assignment]
    U --> P[PIM eligible roles]
    P --> R
    P --> ER[Entra directory role]
    A[Automation-App-01 / certificate] --> MG[Microsoft Graph: User.Read.All]
    B[Automation-Acc-01 / managed identity] --> ARM[ARM: Reader on RG-Automation-Target]
    CA --> N[Native sign-in and audit logs]
    E --> N
    L --> N
    P --> N
```

The diagram expresses logical relationships, not an assertion that every planned access path or monitoring event was tested.

## Implemented capabilities and evidence

| Domain | Demonstration | Result |
|---|---|---|
| Identity lifecycle | Dynamic groups, JML workflows, account enable/disable, access changes | Core outcomes observed; residual memberships documented |
| Conditional Access | Report-only evaluation, MFA/passkey prompts, HR pilot evaluation; application assignment denial | Pilot behavior observed; phishing-resistant completion and risk detection not independently established |
| Privileged Identity Management | Eligible Entra Groups Administrator and Azure Reader, before/after activation behavior | Observed; expiry and full role settings not evidenced |
| Identity Governance | Finance/contractor request flows, access review configuration, automatic assignment and removal | Automatic package lifecycle and contractor scope observed; review enforcement not evidenced |
| Workload identities | Graph certificate app-only read/denied write; Azure Automation managed identity scoped read/denied cross-scope read | Positive and negative tests observed |
| Monitoring | Native logs used during validation and troubleshooting | Dedicated investigation and Log Analytics/KQL deferred |

## Selected evidence

**Lifecycle automation — Mover: both Finance packages expired after the department transition.**

![Both Finance packages expired](evidence/25-mover-both-packages-expired.png)

**Workload identity — Graph app-only context and read-only permission.**

![Graph app-only read](evidence/47-graph-app-only-read.png)

**Managed identity — allowed target RG read and denied Finance RG resource listing.**

![Managed identity RBAC test](evidence/50-managed-identity-rbac-result.png)

## Repository guide

| Path | Purpose |
|---|---|
| [Architecture](docs/architecture.md) | Resource and identity design; actual names and trust boundaries |
| [Access matrix](docs/access-matrix.md) | Observed and intended entitlements |
| [Threat model](docs/threat-model.md) | Threats, controls, residual risks |
| [Security decisions](docs/security-decisions.md) | Design rationale and changes from the original plan |
| [Permissions inventory](docs/permissions-inventory.md) | Graph permissions, directory roles and Azure RBAC |
| [Licensing and costs](docs/licensing-and-costs.md) | Lab dependencies and cost controls |
| [Limitations](docs/limitations.md) | Validation gaps, risks, future work |
| [Scenarios](scenarios/README.md) | Implementation and outcome for IAM-01 through IAM-06 |
| [Test plan](tests/test-plan.md) / [Results](tests/test-results.md) | Reproducible checks and evidence-based assessment |
| [Scripts](scripts/README.md) | Three original scripts with private values replaced, plus a clearly labeled reproduction example |
| [Evidence index](evidence/README.md) | All 50 original capture references and public redacted selection |
| [Cleanup](docs/cleanup.md) | Safe rollback and resource removal checklist |
| [References](docs/references.md) | Official Microsoft documentation |

## Reproduction and safety

Use a dedicated test tenant/subscription and fictitious accounts. Obtain the relevant Entra licensing and administrative roles, install the Microsoft Graph and Az PowerShell modules, and review the script instructions before replacing placeholders. The three original scripts are historical lab artifacts, not an idempotent deployment solution. Some resources and policies were configured manually or in interactive PowerShell sessions.

Do not execute the provisioning scripts against production. Do not publish credentials, private certificates, access tokens, real-user information or unreviewed diagnostic screenshots. The public evidence gallery contains cropped/opaque-redacted screenshots; original evidence is not distributed. Review the gallery before publishing.

## Outcomes and next steps

This project separates authentication from authorization, demonstrates scoped and time-bound access, and validates meaningful negative cases. It also exposes real limitations: a disabled account can still match a dynamic group, a completed joiner process does not prove absence of sensitive access, and a VPN challenge does not establish an actual identity risk detection. Centralized monitoring, KQL, Sentinel and deeper investigation may be needed for further security aspects.

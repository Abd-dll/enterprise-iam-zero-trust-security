# Architecture

## Context and boundaries

Contoso Financial Services is a fictional organization with IT, Finance and HR departments, an external contractor persona and non-human identities. The environment is a cloud-only lab using Entra ID and one Azure subscription. HR changes were simulated via Graph PowerShell; no live HR connector or production provisioning system was deployed.

```mermaid
flowchart LR
    subgraph Tenant[Microsoft Entra tenant]
      H[Human identities] --> DG[SG-IT / SG-Finance / SG-HR]
      H --> CA[Conditional Access / enterprise app assignment]
      DG --> AP[Access packages and approvals]
      AP --> AG[ACC-* assigned groups]
      H --> LC[Lifecycle Workflows]
      LC --> AG
      H --> PIM[PIM]
      SP[Automation-App-01 service principal]
      MI[Automation-Acc-01 managed identity]
    end
    subgraph Azure[Azure subscription]
      FIN[RG-Finance]
      CON[RG-Contractor]
      IT[RG-IT]
      TGT[RG-Automation-Target]
      AA[IAM-proj / Automation-Acc-01 / RB-ResourceGroup]
    end
    AG --> FIN
    AG --> CON
    PIM --> IT
    AA --> MI
    MI --> TGT
    SP --> Graph[Microsoft Graph]
```

## Implemented naming and resources

| Layer | Observed names / implementation |
|---|---|
| Department identities | IT-Admin-01, IT-Operator-01, Finance-Manager-01, Finance-Employee-01, HR-Manager-01, HR-Employee-01 |
| Test identities | JML-Joiner-01, JML-Mover-01, JML-Leaver-01, Contractor-01 |
| Dynamic groups | `SG-IT`, `SG-Finance`, `SG-HR`; script defines `Contractor` using `userType == Guest` |
| Assigned groups | `ACC-FIN-SENSITIVE`, `ACC-HR-SENSITIVE`, `ACC-CONTRACTORS` (script); `ACC-EMPLOYEE-ONBOARDING` (final evidence); `ACC-FIN-AUTO` (reported setup) |
| Governance | `CAT-Finance`, `Cat-External` (UI), `AP-Finance-Sensitive`, `AP-Finance-Auto`, `AP-Contractor-Temporary` |
| LCW | `LCW-Joiner`, `LCW-Mover-Finance-to-HR`, `LCW-Leaver` |
| CA | `CA-01-Admin-StrongAuth`, `CA-02-Risk-Pilot` (actual name, not the skipped Finance policy) |
| PIM | `IT-Admin-01`: Groups Administrator; `IT-Operator-01`: Reader on `RG-IT`; `LAB-PIM-Entra-Probe` disposable group |
| Application | `Automation-App-01` single tenant, service principal, certificate |
| Azure resources | `IAM-proj`, `RG-Finance`, `RG-Contractor`, `RG-IT`, `RG-Automation-Target`; France Central observed |
| Automation | `Automation-Acc-01`, `RB-ResourceGroup`, PowerShell 7.2 shown in portal |

The initial plan used `DYN-*` and `RG-Contoso-*` names; the documentation uses actual observed names. Not all objects in the original design have independent inventory evidence.

## Access and authentication boundaries

Department membership is derived from attributes, while sensitive access should be explicitly governed. Azure RBAC and Graph application permissions are independent authorization systems. An Entra role is not an Azure resource role. Assignment required on Graph Command Line Tools controls access to that client application, not all Microsoft Graph clients. The Joiner evidence shows `ACC-FIN-SENSITIVE` and the Mover evidence shows the common onboarding group; these are actual end states, not proof that the intended separation was fully enforced. The Leaver retains `SG-Finance` while disabled.

Workload identities are separate from human identities. `Automation-App-01` uses a local certificate private key to authenticate through OAuth client credentials, and Graph evaluates the service principal's application roles. Azure Automation uses a system-assigned managed identity to obtain an ARM token, with Reader assigned to the target RG. The service principal Object ID is used for role assignment; the application client ID identifies an application in OAuth requests.

## Operational telemetry

Native sign-in logs, portal outcomes and command outputs were used. No centralized workspace or SIEM was deployed for this project. See [IAM-06](../scenarios/iam-06-monitoring.md).

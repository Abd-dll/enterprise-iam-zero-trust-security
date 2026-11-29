# IAM-01 — Identity lifecycle and JML automation

## Provisioning and group membership

`Script1.ps1` provisions fictional IT/Finance/HR users and department-based dynamic security groups (`SG-IT`, `SG-Finance`, `SG-HR`). The membership rule uses `user.department`. E01 shows the department memberships. The initial Joiner was created in IT (E02); a manual membership operation against the Finance dynamic group was denied (E03), consistent with the intended rule-based model, although the error alone does not establish which restriction caused the denial.

![Department membership](../evidence/01-provisioned-department-membership.png)

## Lifecycle Workflows

After the Governance trial was obtained, three narrowly scoped workflows were created and their global evaluation interval was reduced to one hour. Graph output shared in the conversation confirmed all three `IsEnabled` and `IsSchedulingEnabled` values were true after setup. The author reported successful automatic execution for all three; the uploaded archive contains before/after state rather than complete per-task run histories.

| Workflow | Trigger and intended behavior | Observed result |
|---|---|---|
| `LCW-Joiner` | `employeeHireDate`, specific UPN; enable account and add onboarding group | Initially disabled and Finance on 27 Nov (E16); enabled with `ACC-EMPLOYEE-ONBOARDING`, `SG-Finance`, `ACC-FIN-SENSITIVE` and another unified group (E24) |
| `LCW-Mover-Finance-to-HR` | Department change, specific Mover; revoke sensitive package and add onboarding membership | Finance → HR update (E18); both Finance packages expired (E25); `SG-HR` and common onboarding group present (E26) |
| `LCW-Leaver` | `employeeLeaveDateTime`, specific UPN; disable account, remove group/Teams memberships and packages, revoke refresh tokens (configured per author) | Date set to 27 Nov (E20); account disabled, only Finance dynamic group shown in membership result (E22); new sign-in denied (E23) |

![Joiner end state](../evidence/24-joiner-enabled-and-groups.png)

![Mover end state](../evidence/26-mover-final-memberships.png)

![Disabled account and residual dynamic membership](../evidence/22-leaver-disabled-membership.png)

![Leaver sign-in refusal](../evidence/23-leaver-sign-in-denied.png)

## Important interpretation

The Mover's auto package was removed independently by the automatic assignment policy after leaving Finance, not by the targeted LCW task. E14 shows both packages active, E21 shows one expired, and E25 shows both expired. A one-hour retention policy was configured; the author observed removal after about one hour. The exact backend ordering of the asynchronous services was not reconstructed.

The final Joiner membership includes a sensitive Finance group. Its origin is unknown; do not infer that the workflow itself granted it or that onboarding is free of sensitive access. The disabled Leaver still matches the Finance dynamic group; direct group removal cannot override a dynamic rule. Verify direct and inherited access and token/session behavior separately. No post-move Finance RG access test or per-task refresh-token evidence was supplied.

## Reproduce

Create separate fictitious test users, prepare governed access, configure each workflow's exact scope and trigger before changing attributes, check the UTC date and license, then observe scheduled execution and collect history. Do not run the workflow on demand if the objective is to validate scheduling. See [test plan](../tests/test-plan.md).

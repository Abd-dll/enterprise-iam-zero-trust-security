# Test plan

Use test-only identities and disposable resources. Capture before/after state, the actual actor, target, scope, timestamp and exact error. A negative test passes only when the intended control is evidenced, not because any error happened. Validate role inheritance and wait for propagation before concluding. Do not publish tokens or real identifiers.

| ID | Test | Expected result |
|---|---|---|
| J01 | Provision departmental users; query members | Department-based groups populated |
| J02 | Try direct add to dynamic group | Operation rejected |
| J03 | Scheduled Joiner on hire date | Account enabled and onboarding group present; no unexplained sensitive access |
| J04 | Move Finance → HR with both packages active | Finance group/packages removed; HR group/onboarding present; Finance ARM access revoked |
| J05 | Leaver on departure date | Disabled account, fresh sign-in denied, packages/static memberships removed, sessions revoked; inspect residual access |
| G01 | Finance package request and approval | Authorized request routed to manager; assignment/resource access after approval |
| G02 | Review decisions and application | Retain approved user, revoke denied user |
| G03 | Contractor request and scoped access | Contractor RG read; Finance RG denied; expiry revokes access |
| G04 | Automatic assignment rule and removal | Package active in Finance; expired after out-of-scope retention |
| C01 | Unassigned Graph CLI user | Assignment-required denial |
| C02 | Admin CA report-only → enforced pilot | Evaluation, required authentication strength, successful compliant sign-in |
| C03 | HR risk/location test | Grant evaluation; risk detection/level only if actually recorded |
| C04 | Finance Azure MFA custom policy | Not planned for implementation after scope decision |
| P01 | Azure Reader eligibility before/during/after activation | IT RG denied or unavailable before, accessible during, denied after expiry; test write and Finance separately |
| P02 | Groups Administrator eligibility | Probe modification/deletion denied before, permitted during; verify deactivation |
| W01 | App-only certificate Graph read | AuthType AppOnly and User.Read.All; profile returned |
| W02 | Graph write to disposable account | HTTP 403; unchanged property |
| W03 | MI authenticated ARM read of target RG | Authorized resource group returned |
| W04 | MI read of Finance RG | HTTP 403 authorization failure |
| W05 | MI write to target RG | HTTP 403; restore original state if unexpected success |
| M01 | Dedicated centralized investigation | Correlated native/centralized records, verified causes (deferred) |

See [actual results](test-results.md). For scenarios involving timed expiry or revocation, capture a fresh-session access test and the corresponding native history, not only the configuration.

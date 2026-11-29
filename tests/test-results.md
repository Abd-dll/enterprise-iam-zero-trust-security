# Test results

**Evidence rules:** PASS = specific observed outcome; PARTIAL = part of the planned objective observed; CONFIGURED = setting shown without end-to-end enforcement evidence; REPORTED = author statement without independent uploaded proof; NOT RUN / NOT EVIDENCED = not executed or no sufficient record; SKIPPED = intentional scope decision. No synthetic results. Evidence IDs map to the [index](../evidence/README.md); private-only items were reviewed but are not distributed.

| Test | Status | Actual result / limitation | Evidence |
|---|---|---|---|
| J01 | PASS | Six reference users appear in expected departmental groups | E01 |
| J02 | PASS (denial observed) | Manual group-add request denied; exact authorization root cause not isolated | E03 |
| J03 | PARTIAL | Disabled → enabled and onboarding membership present; sensitive membership also present | E16, E24 |
| J04 | PASS for membership/package outcomes | Department updated to HR, SG-HR present, both packages expired; common onboarding group used; effective Finance RG test not shown | E18, E21, E25–E26 |
| J05 | PARTIAL | Account disabled, sign-in refused, Finance dynamic group remains; complete token/Teams/package task history absent | E20, E22–E23 |
| JML scheduling | REPORTED | All three enabled and scheduled in final Graph output shared in chat; successful executions reported; full run history not in archive | E15, E17, E19 (initial), author statement |
| G01 | PARTIAL | Package available and approval request shown; Finance access chain not fully captured | E04–E06 |
| G02 | CONFIGURED | Weekly review, one-day duration, reviewer and no-response action; applied results not evidenced | E07 |
| G03 | PARTIAL | Contractor access shown; Finance lookup not found, admin confirms RG exists; expiry not verified | E08–E12 |
| G04 | PASS | Automatic policy configured; both active, automatic package expired after attribute change | E13–E14, E21 |
| C01 | PASS | AADSTS50105 for unassigned JML Joiner | E27 |
| C02 | PARTIAL | Report-only and unsatisfied grant; MFA/passkey prompts; completed phishing-resistant sign-in not proven | E28–E32 |
| C03 | PARTIAL | HR baseline, VPN test, MFA registration and CA failure; risk detection not proven | E33–E38 |
| C04 | SKIPPED | Custom Finance Azure MFA CA not implemented | Design decision |
| P01 | PARTIAL | Before activation Cloud Shell unavailable; after activation RG-IT read; expiry/cross-scope/write not tested in supplied evidence | E39–E41 |
| P02 | PARTIAL | Delete unavailable then disposable group deletion succeeded; post-expiry not shown | E39, E42–E43 |
| W01 | PASS | AuthType AppOnly, User.Read.All, IT-Admin-01 profile returned | E44–E47 |
| W02 | PASS (write denial) | HTTP 403 Authorization_RequestDenied; no post-write property snapshot | E48 |
| W03 | PASS (RG read) | MI context and RG-Automation-Target returned; nonempty resource inventory not shown | E49–E50 |
| W04 | PASS | HTTP 403 for resources/read on RG-Finance | E50 |
| W05 | NOT RUN | In-scope write test intentionally omitted | Design decision |
| M01 | SKIPPED | Native logs used; no centralized investigation/KQL deployment | E38, E50; author decision |
| Provisioning idempotence / invalid input | NOT EVIDENCED | Original script not idempotent; no test supplied | Script1 |
| Full emergency access and residual grant audit | NOT EVIDENCED | No exhaustive export / test | — |
| Cleanup | NOT EVIDENCED | Checklist provided; execution not confirmed | — |

Results reflect the actual lab, not a certification score or a complete enterprise assurance report. Partial outcomes are not silently converted into PASS.

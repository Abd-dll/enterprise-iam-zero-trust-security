# Access matrix

This is a partial lab inventory based on scripts, screenshots and author-reported configuration. A blank or unverified grant is not proof of absence. An effective-access assessment requires inherited and direct assignments, group memberships, role conditions and fresh sessions.

| Identity / group | Access or target | Mechanism | Evidence / limitation |
|---|---|---|---|
| IT / Finance / HR reference users | Corresponding `SG-*` membership | Dynamic department rule | E01; script |
| `Finance-Employee-01` | `AP-Finance-Sensitive` | Request / manager approval | E05–E06 request shown; effective RG access for this account not independently evidenced here |
| `ACC-FIN-SENSITIVE` | Intended Reader on `RG-Finance` | Azure RBAC via governed group | Author-reported design; full assignment inventory unavailable |
| `Finance-Manager-01` | Finance and contractor approvals; Finance access review | Entitlement Management | E06–E10 |
| `Contractor-01` / `ACC-CONTRACTORS` | Contractor RG, no Finance access | Package plus scoped Reader (design) | E11–E12 observed RG visibility and negative result; assignment chain not fully exported |
| `JML-Joiner-01` | `SG-Finance`, `ACC-EMPLOYEE-ONBOARDING`, `ACC-FIN-SENSITIVE`, other unified group | Final membership snapshot | E24; sensitive membership origin unknown |
| `JML-Mover-01` | `SG-HR`, `ACC-EMPLOYEE-ONBOARDING`, other unified group | Attribute-driven group and lifecycle process | E26; both Finance packages expired (E25) |
| `JML-Leaver-01` | Disabled; `SG-Finance` remains | LCW plus dynamic rule | E22–E23; residual group membership; refresh-token revocation not independently demonstrated |
| `IT-Admin-01` | Groups Administrator (tenant) | Eligible PIM role | E39, E42–E43 |
| `IT-Operator-01` | Reader on `RG-IT` | Eligible Azure RBAC via PIM | E39–E41 |
| `Automation-App-01` | Graph `User.Read.All` (tenant-wide) | Application permission, admin consent | E46–E48; write refused |
| `Automation-Acc-01` MI | Reader on `RG-Automation-Target` | Azure RBAC | E49–E50; Finance RG listing refused |

## Design intent for production hardening

Keep access-bearing assigned groups separate from classification groups. Investigate unexpected sensitive memberships and establish provenance before claiming least privilege for human accounts. Validate all direct, inherited and transitive grants, document emergency access, and test post-expiration behavior. No blanket statement of zero residual access is made.

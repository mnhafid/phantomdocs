# 15 — SYSROLE assignments requested for users (PHI-2119)

Part of [PHI-2119](README.md). Status: **request read, not applied.** Assigning a SYSROLE to a user is a manual Retina step (runbook step 7). Nothing here touches a database.

## 1. Reading the pasted request

The pasted list is shorthand. It cannot be applied as written:

- `Guest|Modify|Approval` lists three options. It doesn't say whether the user gets one of them or all three.
- The old names (`GUEST`, `SDA 1`) don't match the new names. `GUEST` is `Read`, and `SDA 1` is `Subsurface Development Area 1`.
- `Fungsi Drilling` is a function (fungsi), not a SYSROLE.
- The `mk.melinda` line is garbled. It is unclear which Projects role is meant.

The table below is the readable version. Each ⚠ is a question for the requester.

## 2. Proposed assignments

Name mapping: `Guest` = `Read`. `Modify` = `Modify`. `Approval` = `Approval`.

| User | SYSROLE(s) to assign | Source text | Status |
|---|---|---|---|
| `mk.agung.ekawahyu` | Projects - Read, Projects - Modify, or Projects - Approval ⚠; Subsurface Development Area 1 - Read | "Projects - Guest\|Modify\|APproval dan SDA 1 - GUEST" | ⚠ Which Projects level: one, or all three? |
| `mk.agung.sedayu` | Subsurface Development Area 1 - Read, Subsurface Development Area 1 - Modify, or Subsurface Development Area 1 - Approval ⚠; Projects - Read | "SDA 1 Guest\|Modify\|APprova dan Projects - GUEST" | ⚠ Which SDA 1 level: one, or all three? |
| `mk.melinda` | Subsurface Development Area 1 - Read; Projects ⚠ (level unclear) | "Fungsi Drilling. Sysrole SDA 1 Guest dan Projects SDA 1 Guest\|Modify\|APprova" | ⚠ What is "Fungsi Drilling" (not a SYSROLE)? Which Projects level? |
| `mk.dany.pradana` | All new SYSROLEs in the package: 5 departments × Read/Modify/Approval, plus `{Dept} - Approval Action Plan` for all five departments (20 total), and the five `{Dept} - WO - Read` roles ⚠ if they are created | "ditambahkan semua sysrole baru" | ⚠ Does "all new" include the five `{Dept} - WO - Read` roles? |

## 3. New SYSROLEs: `{Dept} - WO - Read`

Purpose: read-only access to Work Order documents for the WO detail screens. One role per department, following the pattern `Dept - WO - Action`. The department is the first segment, so the backend's department parser reads it.

Each role holds seqs 105 (R3TINA "Read SPK Document"), 109 (R3TINA "Read SPK BoQ Document") and 273 (Phantom "Read Work Order"; not in R3TINA, so its PAGE name is unconfirmed).

| Role | ACLID placeholder |
|---|---|
| Projects - WO - Read | {ACLID_18} |
| Operations & Surface Facilities - WO - Read | {ACLID_19} |
| Production Operations - WO - Read | {ACLID_20} |
| Subsurface Development Area 1 - WO - Read | {ACLID_21} |
| Subsurface Development Area 2 - WO - Read | {ACLID_22} |

Files: `prod/07-r3tina-wo-read.sql` (create and grant: 5 roles, 15 ACL rows), `prod/08-r3tina-wo-read-verify.sql` (read-only), `prod/09-r3tina-wo-read-rollback.sql`, and `16-wo-read-sysrole-acl.csv` (source).

Open points:
- **Approval.** No `Dept - WO - Approval` role exists yet. It would need the WO approval seqs 276/277 (group 32), which are unconfirmed. Say if you want it.
- **R3TINA labels.** The department CSV labels seqs 105 and 109 "Work Order Document". R3TINA and `prod/04` say "SPK Document". This role uses the R3TINA names.
- **Retina-only list (checked).** `IsRetinaOnlyPermissionAsync` is not in this checkout. It is only named in `docs/WorkOrder/09-WO-Permission-Level-Plan.md`. The seed `docs/WorkOrder/sql/seed_wo_test_users.sql` inserts 273 into the Phantom `permissions` table, so 273 is probably not Retina-only and may not need adding. Confirm in the code before any change.
- **ACLIDs.** `{ACLID_18}` to `{ACLID_22}` are placeholders. The R3 team assigns them. `02` check C covers them.

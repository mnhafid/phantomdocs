# Plan: align the four-type SYSROLE ACL with R3TINA

Part of [PHI-2119](README.md). Follows [10-FOUR-TYPE-SYSROLE-PLAN.md](10-FOUR-TYPE-SYSROLE-PLAN.md).
Mapping evidence: [13-r3tina-seq-mapping.csv](13-r3tina-seq-mapping.csv).

**Status: plan only. Nothing is edited or run against any database.**

## 1. Source of truth

- **Reference:** R3TINA global query 169 response (`GLOBAL-QUERY-R3TINAGETSYSROLE.yml`, in Downloads).
  It is the live ACL view: SYSROLE, SEQ_ACL, COMPONENTID, URLPATH, PAGE.
- **Not used:** the Google Sheet "RBAC IPMS" (tab "Phantom PHI"). It is stale. Example: seq 139 is "Modify Well Data" in R3TINA,
  but the sheet says "Create Well Zone Assignment".
- **Caveat:** the YAML snapshot has no seqs 161–163 and shows the dev PO role without 161. Re-pull it before production (see step 6).

## 2. Decisions (from the owner, "yes, use YAML as reference")

| #   | Question                                                                             | Decision            | Applied as                                                                                                   |
| --- | ------------------------------------------------------------------------------------ | ------------------- | ------------------------------------------------------------------------------------------------------------ |
| 1   | Seq 137 (shared Well Monitoring reads) in Guest: all departments or SDA only?        | **All departments** | 137 → Guest (read) in every department's Guest set.                                                          |
| 2   | Seq 159 (Read Data Config) in Admin?                                                 | **Yes**             | 159 → Admin set only (Admin = Modify + config). Not in Guest.                                                |
| 3   | Service Acceptance Document seqs (113–116) and 90/91 in the Service Acceptance sets? | **Yes**             | 114 → Guest; 113, 115, 116, 90, 91 → Modify. Only in departments that already hold 88/89 (verify in step 2). |

> Interpretation: "yes" answers the first option of each question. If you meant "SDA only" for item 1, tell me before step 3.

### 2a. Decision 4: three types per department (supersedes the Admin type)

Owner: "5 departments, and every department has 3 types: Guest, Modify, Approval."

| Department | Read - Guest | Modify - Member | Approval - Member |
|---|---|---|---|
| Projects | 34 | 122 | 38 |
| Operations & Surface Facilities | 34 | 122 | 38 |
| Production Operations | 17 | 61 | 21 |
| Subsurface Development Area 1 | 2 | 4 | 4 |
| Subsurface Development Area 2 | 2 | 4 | 4 |

- **Admin - Leader is removed.** Seqs 128–131 (Custom Configuration) and 159 (Read Data Config) are not in any department role.
  They stay with Super Admin only, as the access seqs do. This replaces decision 2.
- **Sets nest:** Modify ⊇ Guest and Approval ⊇ Guest (checked in the CSV).
### 2b. Decision 5: SYSROLE name pattern `DEPT - ACTION` (level removed)

Owner: "use pattern DEPT - ACTION, remove level on last".

| Type | Name |
|---|---|
| Guest | `{Dept} - Read` |
| Modify | `{Dept} - Modify` |
| Approval | `{Dept} - Approval` |

- The backend parser `SysRolePattern.cs` already accepts two-segment names (`Department - name`), so the department is still read from segment 0.
- **Regulator impact:** `SysRolePattern.IsRegulator` matches "leader" or "super admin" anywhere in the name. The new names have no level, so no department role counts as a regulator. Only R3TINA's `Super Admin` role still does. This is open item 8.
- CSV, query files and mapping were renamed to the new pattern. Prod SQL and runbook are still stale (see below).

- **GM/SM (D14/D23)** were Leader on the Admin type. With Admin removed, they need a new home: open item 8.

## 3. Changes to the four-type CSV (`10-four-type-sysrole-acl.csv`)

| Seq | R3TINA name | Current class in CSV | New class | Reason |
|---|---|---|---|---|
| 52 | Get Project Task BoQ | modify | read | GET |
| 71 | Get tender process categories | modify | read | GET |
| 75 | Get tender processes | modify | read | GET |
| 79 | Get Tender | modify | read | GET |
| 85 | Get Process Histories | modify | read | GET |
| 135 | Show Tender Value | modify | read | Read-only display |
| 137 | Read Well Monitoring Overview | modify | read (all depts) | Decision 1 |
| 159 | Read Data Config | (missing) | Admin only | Decision 2 |
| 90, 91 | Delete / Create (Service Acceptance) | (missing) | modify | Decision 3 |
| 113, 115, 116 | Create / Update / Delete SA Document | (missing) | modify | Decision 3 |
| 114 | Read SA Document | (missing) | read | Decision 3 |

## 4. Still out of the CSV (not decided, not changed)

These are R3TINA seqs we have not classified. Leave them out until decided:

- **138** Upload Well Data, **140** Read Well Monitoring EUR, **141** Read Unit Monitoring, **142** schematic, **144** Modify Unit Data.
- **Seqs 157, 158, 160:** in the sheet but not in R3TINA. Do not add until they exist in R3TINA.
- **Seqs 1–10 and 117–123:** Super Admin only. Keep out, as designed.

## 5. Fix SDA department sets

The dev snapshot shows the two SDA roles crossed:

| Role (R3TINA dev today) | Holds | Should hold (Guest) |
|---|---|---|
| Subsurface Development Area 1 | 153, **155, 156** | 153 (PHSS) |
| Subsurface Development Area 2 | **153, 154** | 155 (PEP) |

Both roles also hold 128, 137, 138, 139, 140 and 159. In the new design 137 belongs in every Guest set (decision 1), and 159 belongs in Admin only (decision 2). Check whether 128, 138, 139 and 140 are still wanted.

## 6. Steps

1. **Re-pull the YAML** from the live R3TINA global query 169 and replace the snapshot in the mapping. Confirm 161–163 are present. Do not paste the bearer token or client secret into any file in the repo.
2. **Check the Service Acceptance sets.** For each department, confirm which roles hold 88 and 89. Add 90, 91 and 113–116 only to those departments.
3. **Update `10-four-type-sysrole-acl.csv`** with the section 3 changes. Keep the CRLF/LF line endings of the file.
4. **Regenerate `13-r3tina-seq-mapping.csv`** with the same script (`scratchpad/r3map.py`), and confirm the "CSV differs" and "not in CSV" lists are empty apart from section 4.
5. **Update the runbook** `prod/04-r3tina-acl.sql` and `11-PROD-RUNBOOK.md`: row counts per SYSROLE change for the reclassified seqs and the new Admin/Service Acceptance rows. Regenerate `prod/05-r3tina-verify.sql` expected counts from the updated CSV.
6. **Verify on dev** only after the owner asks: `GET /api/v1/users/permissions` for one user per type.

## 7. Open items

- Department spelling in production for the PO role (`Production Operations` vs `PO`).
- The release notes say 161 goes to the PO role. Confirm in the live R3TINA pull (step 1).
- Seqs 138, 140, 141, 142 and 144 (section 4).
- Whether SDA keeps 128, 138, 139 and 140 (section 5). Seq 128 is now Super Admin only, so this is moot for 128.
- **Open item 8: GM/SM and regulators.** Admin - Leader was the regulator (D14) and GM/SM's role (D23). Pick one:
  (a) GM/SM get Modify/Approval as Leader-level SYSROLEs (needs a fourth or a Leader variant of Approval), or
  (b) GM/SM stay on Super Admin, or
  (c) add a Leader variant of each department's Approval set.
- **Production runbook is stale.** `prod/03`–`06`, `11-PROD-RUNBOOK.md` and the ACL counts still describe 20 SYSROLEs with Admin. They must be regenerated from the three-type CSV before any production use. Not done yet.

## Status after decision 4

- `10-four-type-sysrole-acl.csv` rebuilt as three types for five departments (507 rows, no Admin rows, no 128–131 or 159 rows). Pre-change backup is in the scratchpad.
- `13-r3tina-seq-mapping.csv` regenerated: 156 seqs. Remaining "not in CSV" seqs are 138, 140, 141, 142, 144 (section 4 holds).
- Not done: prod SQL and runbook regeneration (item 5 of section 6), and the Admin references in `10-FOUR-TYPE-SYSROLE-PLAN.md` and D14/D16/D23.

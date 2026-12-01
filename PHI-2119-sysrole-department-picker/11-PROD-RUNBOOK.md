# 11 — Production runbook: three-type SYSROLEs (PHI-2119)

Part of [PHI-2119](README.md). Scripts are in [prod/](prod/). Plan and seq lists: [14-PLAN-r3tina-reference-update.md](14-PLAN-r3tina-reference-update.md),
[10-four-type-sysrole-acl.csv](10-four-type-sysrole-acl.csv).

| | |
|---|---|
| Type | DML (R3TINA, Oracle) + read-only checks (Phantom, SQL Server) |
| Prepared By | |
| Approved By | |
| Date Executed | |
| Change window | |

## Scope

**In:** create 20 SYSROLEs in Retina: `{Dept} - Read`, `{Dept} - Modify`, `{Dept} - Approval` for five departments, plus `{Dept} - Approval Action Plan` for all five departments. 523 ACL seq grants in total.
Confirm Phantom's permission 161–163 seed is present.

**Out (decide separately):**
- Moving users from old SYSROLEs to the new ones. This is a Retina user assignment, not in these scripts.
- The backend deployment that reads the new names (already on the branch). Deploy order is in step 0.
- Super Admin, which stays as it is today. Seqs 1–10, 117–123 and 128–131 (Custom Configuration), and 159 (Read Data Config), are Super Admin only.
- GM/SM and regulator roles (open item 8 in the plan). No SYSROLE in this package carries a Leader level.
- SDA dev ACL mismatch. This is dev data only (see plan), and prod is checked in step 2.

## Step 0 — Preconditions (sign-off)

- [ ] Backend with the SYSROLE picker is deployed, so the new names are read correctly.
- [ ] Plan approved (three types per department, `DEPT - ACTION` names, Admin removed).
- [ ] Regulator decision (open item 8) is made. Without it, no new role is a regulator.
- [ ] R3 team has assigned one free ACLID per role (table below). They are not reused from existing roles.
- [ ] R3 team has confirmed the PAGE names for seqs 161–163 (`Review / Approve / Reject Action Plan`, group `Action Plan Approval`). They are not in the R3TINA snapshot.
- [ ] A DB backup or snapshot of R3TINA `ROLEACL` and `ACL` is taken.

## Step 1 — Phantom DB (SQL Server, read-only): `prod/01-phantom-check.sql`

Expect permission group 30 and permissions 161–163, the three custom configurations, and 7 notification templates.

- If all are present, skip the seed.
- If any are missing, run `src-be/DataAccess/Database/seed_action_plan_approval.sql`, **only after check C returns 0 in both queries.** The seed's backfill changes live `pep_action_plan` / `phss_action_plan` rows that have `approval_status IS NULL`.

## Step 2 — R3TINA preflight (Oracle, read-only): `prod/02-r3tina-preflight.sql`

Every check must match its comment. Stop and report any mismatch.

- **A.** Column types. If `ACLID` is a string, keep the quotes around the placeholder value in step 3. If it is a number, remove them.
- **B.** The 20 SYSROLEs do not exist yet (0 rows).
- **C.** The chosen ACLIDs are unused (0 rows).
- **D.** Department spelling matches the CSV exactly. In particular `Operations & Surface Facilities` and `Subsurface Development Area 1/2`.
- **E.** The SYSROLE the PO users carry in prod. Dev uses `PO`. If it is not `Production Operations`, tell the team before step 3 — the review seq 161 is granted through `Production Operations - Approval`.

## Step 3 — Fill the ACLIDs

Replace each placeholder in `prod/02`, `03`, `04`, `05`, `06`, `13`, `14` and `15` with the value from the table below. Do not use find-and-replace on partial names.

| Placeholder | SYSROLE | ACL rows |
|---|---|---|
| `{ACLID_01}` | Operations & Surface Facilities - Approval | 38 |
| `{ACLID_02}` | Operations & Surface Facilities - Modify | 122 |
| `{ACLID_03}` | Operations & Surface Facilities - Read | 34 |
| `{ACLID_04}` | Production Operations - Approval | 21 |
| `{ACLID_05}` | Production Operations - Modify | 61 |
| `{ACLID_06}` | Production Operations - Read | 17 |
| `{ACLID_07}` | Projects - Approval | 38 |
| `{ACLID_08}` | Projects - Modify | 122 |
| `{ACLID_09}` | Projects - Read | 34 |
| `{ACLID_10}` | Subsurface Development Area 1 - Approval | 4 |
| `{ACLID_11}` | Subsurface Development Area 1 - Modify | 4 |
| `{ACLID_12}` | Subsurface Development Area 1 - Read | 2 |
| `{ACLID_13}` | Subsurface Development Area 2 - Approval | 4 |
| `{ACLID_14}` | Subsurface Development Area 2 - Modify | 4 |
| `{ACLID_15}` | Subsurface Development Area 2 - Read | 2 |
| `{ACLID_16}` | Subsurface Development Area 1 - Approval Action Plan | 3 (161, 162, 163) |
| `{ACLID_17}` | Subsurface Development Area 2 - Approval Action Plan | 3 (161, 162, 163) |
| `{ACLID_18}` | Projects - Approval Action Plan | 3 (161, 162, 163) |
| `{ACLID_19}` | Operations & Surface Facilities - Approval Action Plan | 3 (161, 162, 163) |
| `{ACLID_20}` | Production Operations - Approval Action Plan | 3 (161, 162, 163) |

## Step 4 — Create the SYSROLEs (DML): `prod/03-r3tina-roleacl.sql`

15 `ROLEACL` rows for the department roles. Each is skipped if its SYSROLE already exists. Commits at the end. The five `{Dept} - Approval Action Plan` roles are created in step 4b.

## Step 4b — Action Plan roles (DML): `prod/13-r3tina-action-plan-roles.sql`

5 `ROLEACL` rows and 15 `ACL` rows (seqs 161, 162, 163 per role). Verify with `prod/14`. Rollback with `prod/15`. Commits at the end.

## Step 5 — Grant the seqs (DML): `prod/04-r3tina-acl.sql`

508 `ACL` rows in `prod/04` plus 15 in `prod/13`, in the format supplied by the R3 team: one `Insert into ACL` per seq, with `URLPATH = COMPONENTID` (permission group) and `PAGE` (permission name). These are plain inserts, so run them once. Step 2 C guards against reused ACLIDs. Commits at the end.

## Step 6 — Verify (read-only): `prod/05-r3tina-verify.sql`

- `granted_seqs` per SYSROLE equals the expected number (from the CSV, listed in the script).
- `roleacl_rows` is 1 for every SYSROLE.
- The final query returns 0 rows.

## Step 7 — Users (manual, Retina)

1. For a test user per type, assign the new SYSROLE in Retina.
2. The user logs out and logs in again. The ACL cache in Redis (`PHI:RETINA:<user>`) is refreshed at login.
3. `GET /api/v1/users/permissions` shows the expected SEQs. Compare with the CSV.
4. `GET /api/v1/roles` lists the 20 new names.

Do not move all users at once. Start with one test user per department.

## Rollback

- Retina: reassign the affected users back to their old SYSROLE.
- DB: run `prod/06-r3tina-rollback.sql`. It deletes only the 20 new SYSROLEs and their ACL rows. Existing SYSROLEs are not touched. Check the Oracle row counts before `COMMIT`.
- Phantom: nothing to roll back unless the seed was run. The seed's backfill cannot be reversed by a script. Keep the check C results and the pre-run backup.

## Risks

1. **No regulator in the new names.** `SysRolePattern.IsRegulator` looks for "leader" or "super admin" in the name. The new names have no level, so no new role is a regulator. Only R3TINA's own `Super Admin` role is. Decide open item 8 before go-live.
2. **Seqs 161–163 PAGE names are unconfirmed.** They are not in the R3TINA snapshot. The script uses the seed names. Confirm in R3TINA first.
3. **`&` in names.** SQL*Plus substitutes `&` unless `SET DEFINE OFF` is set. Each script sets it. Run them with the same client settings.
4. **PO SYSROLE name** is unverified in prod (step 2 E).
5. **Seqs 138, 140, 141, 142, 144 are not granted.** Their classification is still open (plan section 4).
6. **Old and new roles both exist.** A user holding an old role and a new role gets the union of both. Move users one by one.

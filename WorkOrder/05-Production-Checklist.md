# Work Order: checklist to go to production

Made on 24 Nov. Use this list when the WO work is done. Update the "Status" column as work moves.
Sources: `03-Endpoint-Plan.md`, `02-Knowledge.md` section 9, `01-Decision-Log.md`, and the merged code on `phi-dev` (checked 24 Nov).

Status words: **Done** (merged on `phi-dev`), **Open PR**, **To do**, **Decide** (needs a decision first).

---

## 1. Branches and PRs

The base for all WO PRs is `phi-dev`. A release branch (`release/YYYYMMDD`) is made from `ict-main`. Each WO PR is then cherry-picked into it (`git cherry-pick -m 1 -x <merge commit>`), in the merge order, as in PR #1528 / #1532.

| #   | Branch → PR                                                                                               | What                                                                                                                                                                                                                         | Status                                                                                                                                                                                                                 |
| --- | --------------------------------------------------------------------------------------------------------- | ---------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- | ---------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| 1   | `feat/work-order-schema` → #1523                                                                          | 5 WO tables, migration `20261123141311_AddWorkOrders`, `projects.work_order_id`                                                                                                                                              | Done (merged)                                                                                                                                                                                                          |
| 2   | `feat/work-order-overview` → #1530                                                                        | `GET /work-order/{working_area}/overview` (6 cards), Jira [PHI-2992](https://digiitphi.atlassian.net/browse/PHI-2992)                                                                                                        | Done (merged)                                                                                                                                                                                                          |
| 3   | `feat/work-order-list` → #1533                                                                            | `GET /work-order/{working_area}` (list), with filters, sort, page_size max 100, Jira [PHI-3107](https://digiitphi.atlassian.net/browse/PHI-3107)                                                                             | Done (merged)                                                                                                                                                                                                          |
| 4a  | `feat/work-order-draft` (staged, no PR), Jira [PHI-2993](https://digiitphi.atlassian.net/browse/PHI-2993) | Save As Draft, Update Draft, Create (submit) `POST /work-order/{working_area}` (multipart, 5 files); `request_to` codes in list / overview; WO numbers also checked against `work_orders`; seed `seed_work_order_config.sql` | Staged, not built                                                                                                                                                                                                      |
| 4b  | new                                                                                                       | Form options, next number, submit, details, attachments, delete draft                                                                                                                                                        | To do                                                                                                                                                                                                                  |
| 5   | new                                                                                                       | Level 0 approve / modify / reject (~~reject route TD21~~; 27 Nov TD41: the Manager of the same Level decides, no route), bulk approve, histories (histories = teammate PR #1544)                                             | Built 26 Nov, staged on `feat/work-order-approval-l0` (stacked on `feat/work-order-draft`), build OK, unit tests pass, no PR                                                                                           |
| 6   | new                                                                                                       | Set Approval Flow, Level 1/2 approve / modify / reject, modification / rejection decisions, approvers list                                                                                                                   | Built 26 Nov, staged on `feat/work-order-approval-l0` (stacked on `feat/work-order-draft`), build OK, unit tests pass, no PR                                                                                           |
| 7   | new                                                                                                       | Transfer, disposition, project prefill                                                                                                                                                                                       | Built 26 Nov, staged on `feat/work-order-approval-l0` (stacked on `feat/work-order-draft`), build OK, unit tests pass, no PR (Transfer PIC / sub-unit both optional, to confirm)                                       |
| 8   | new                                                                                                       | Changes to existing endpoints: users by permission (department filter), approval routes (layers + permission), WO number format, Action Plan link, projects (WO link, WBS optional, approval skip, finish closes WO)         | Partly: users by permission (department filter + WO ids in code) built 26 Nov on the same branch. To do: approval route layers (T03, skipped), WO number format (T20), Action Plan link (T21, blocked), projects (T22) |
| 9   | new                                                                                                       | My approval list, notifications (`IMailerService`), urgent 2 × 24 h job (if kept)                                                                                                                                            | My approval list + in-app notifications built 26 Nov (PR #1548, `54b66b90`). Urgent job: decide                                                                                                                        |
| 10  | `phantom-fe`                                                                                              | WO pages, menu, permission guards (FE reads `/users/permissions`)                                                                                                                                                            | To do                                                                                                                                                                                                                  |
| 11  | `feat/action-plan-update` → [#1672](https://github.com/oceaninov/phantom/pull/1672) (`8e346b91`); Bruno [phi-phantom-collections #272](https://github.com/oceaninov/phi-phantom-collections/pull/272) | WO-T56 (14 Dec): Create WO makes the Action Plan (`source = work_order`); new `POST /well-surveilence/action-plans/{phss\|pep}/{id}/update` (called at Finish Project, PHI-3705); a WO draft submits only after the WO is approved; a final WO reject releases the plan. Needs section 2 #7 | Merged in `phi-dev` (`a52c6994`) |
| 12  | `feat/wo-t57-ap-follows-wo` → [#1682](https://github.com/oceaninov/phantom/pull/1682) (`2c888f33`); Bruno [phi-phantom-collections #275](https://github.com/oceaninov/phi-phantom-collections/pull/275) | WO-T57 (14 Dec): the disposition submits the WO's Action Plan; Create Project needs the plan `on_schedule`; a plan reject completes the WO; update after Finish Project; Create WO checks the key. No migration. Needs section 5 #5 checks. | Open PR (built, tests pass, curl passed) |

**Rules for every PR**
- Commit message: `[PHI-xxxx] feat(work-order): …` (ticket first).
- Run `make build`, the tests, and `make check-migrations` before the PR. Do not trust `dotnet test --no-build` after a failed build.
- Each new endpoint needs its service registered in `AppServiceSetup.cs`. Without it, the app crashes at start ("Body was inferred").
- Add the endpoints to the Bruno collection.
- A migration from `dotnet ef migrations add` also picks up the unrelated `permission_groups` / `TempId` change. Remove that part by hand.
- Merge order matters: a PR that uses code from another PR must merge after it (see #1528, which needs #1464).

---

## 2. Database (alter table / migration)

Apply in this order. The migrations run through EF (`dotnet ef database update`), or as a script (`dotnet ef migrations script`).

| # | Change | Where | Status |
|---|---|---|---|
| 1 | `work_order_sequences` | migration `20261109080000_AddWorkOrderSequences` | Done (already used by the Action Plan) |
| 2 | `work_orders`, `work_order_approvers` (with `stage`, `level`, `layer`, `permission_id`, `sla_hours`), `work_order_pics`, `work_order_attachments`, `work_order_histories`, filtered unique index `UX_work_orders_wo_number` | migration `20261123141311_AddWorkOrders` | Done (merged), not yet applied on prod |
| 3 | `projects.work_order_id` (nullable, not unique: one WO can own many projects) | same PR #1523 | Done (merged) |
| 4 | Approval route steps: Level (0/1/2), Layer (1/2), permission ID and SLA for each step. Choose a new table `approval_route_wo_layers` **or** new columns on `approval_route_users` (`layer`, `permission_id`, `user_id` nullable) | new migration | Decide, then To do |
| 5 | Action Plan link to the WO (`work_order_id` on `pep_action_plan` / `phss_action_plan`, or use `work_orders.action_plan_id` only) | no migration (TD32: one AP per WO, use `work_orders.action_plan_id` only) | Decided 26 Nov |
| 6 | Any column found missing during the endpoint work (for example a sub-unit list or a proposal store for Modify) | new migration | To do |
| 7 | `phss_action_plan.source`, `pep_action_plan.source` (`nvarchar(20) NOT NULL DEFAULT 'well'`), then `work_order` for plans that `work_orders.action_plan_id` links to (WO not deleted). WO-T56 | migration `20261212090000_AddActionPlanSource`, PR #1672. SQL for a manual run: below | Done on dev 14 Dec (PHSS 8, PEP 1 → `work_order`); prod To do |

**Notes for the run**
- The filtered unique index needs `SET QUOTED_IDENTIFIER ON` (with sqlcmd use `-I`).
- `SET PARSEONLY` does not stop a single-batch file from running. For a dry run, use `SET NOEXEC ON` + `GO` in a wrapper.
- The user's DBeaver splits on `;`, so `DECLARE` variables and `GO` break there. Write self-contained statements.
- Check on prod first that the referenced tables exist: `fields`, `areas`, `rkaps`, `approval_routes`, `projects`, `users`.

**Section 2 #7: SQL for a manual run (WO-T56)**

Use it only when the migration does not run through EF. Each statement is self-contained (no `DECLARE`, no `GO`), so DBeaver can run it. The script is re-runnable: it skips a column that already exists. The UPDATEs are in `EXEC(...)`, so they compile after the ADD in the same batch.

```sql
-- 1. Add the column (default 'well' for every existing row)
IF COL_LENGTH('dbo.phss_action_plan', 'source') IS NULL
    ALTER TABLE dbo.phss_action_plan ADD [source] nvarchar(20) NOT NULL DEFAULT N'well';

IF COL_LENGTH('dbo.pep_action_plan', 'source') IS NULL
    ALTER TABLE dbo.pep_action_plan ADD [source] nvarchar(20) NOT NULL DEFAULT N'well';

-- 2. Backfill: a plan that a work order links to is a work_order plan
EXEC(N'UPDATE p SET p.[source] = N''work_order''
FROM dbo.phss_action_plan p
WHERE p.[source] <> N''work_order''
  AND EXISTS (SELECT 1 FROM dbo.work_orders w
              WHERE w.action_plan_id = p.id AND w.action_plan_source = ''phss'' AND w.deleted_at IS NULL);');

EXEC(N'UPDATE p SET p.[source] = N''work_order''
FROM dbo.pep_action_plan p
WHERE p.[source] <> N''work_order''
  AND EXISTS (SELECT 1 FROM dbo.work_orders w
              WHERE w.action_plan_id = p.id AND w.action_plan_source = ''pep'' AND w.deleted_at IS NULL);');

-- 3. Mark the migration as applied, so EF does not run it again
IF NOT EXISTS (SELECT 1 FROM dbo.__EFMigrationsHistory WHERE MigrationId = N'20261212090000_AddActionPlanSource')
    INSERT INTO dbo.__EFMigrationsHistory (MigrationId, ProductVersion) VALUES (N'20261212090000_AddActionPlanSource', N'9.0.0');

-- 4. Check: run it as its own batch (in sqlcmd keep the GO). In one batch with step 1 it fails with "Invalid column name 'source'".
GO
SELECT 'phss' AS src, [source], COUNT(*) AS plans FROM dbo.phss_action_plan GROUP BY [source]
UNION ALL
SELECT 'pep', [source], COUNT(*) FROM dbo.pep_action_plan GROUP BY [source];
```

Rollback (only before the code of PR #1672 is deployed): drop the default constraint of each `source` column (its name is in `sys.default_constraints`), then `ALTER TABLE ... DROP COLUMN [source]`, then delete the `__EFMigrationsHistory` row.


---

## 3. Seeds (data)

Write each seed as a self-contained, re-runnable file in `src-be/DataAccess/Database/` (`IF NOT EXISTS` / `WHERE NOT EXISTS`, literal GUIDs).

| #   | Seed                                | Content                                                                                                                                                                                                                                                                                                                                                                                                                                                                                   | Status                     |
| --- | ----------------------------------- | ----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- | -------------------------- |
| 1   | `permission_groups` + `permissions` | New groups "Work Order" and "Work Order Approval". Privileges: Read, Create / Submit, Process, Approve Layer 1, Approve Layer 2, Set Approval Flow, Transfer. Numbers 273–279, groups 31 / 32 (decided 25 Nov; on dev). These tables have no primary key, so check for duplicate ids after the insert.                                                                                                                                                                                         | On dev (25 Nov), prod To do |
| 2   | `custom_configurations`             | `work_order.request_to` (11 departments, Category / Function on or off), `work_order.categories`, `work_order.schedule_type` (simple / detailed per department), `work_order.transfer_departments` (+ sub-units), `work_order.disposition_work_types` (key = Work Type, value = departments; no row = team doc rule), `work_order.transfer_sub_units`, `work_order.number_format`, department name map (Request To ↔ `users.department`). Existing: `work_order_department_short_names`, `action_plan_review_permission_id`. | To do                      |
| 3   | `approval_routes`                   | One route for each department: category "Work Order - {Department}", the Level 0 / 1 / 2 steps with the permission ID of each layer. The admin can also add them in Data Config after go-live.                                                                                                                                                                                                                                                                                            | To do                      |
| 4   | `notification_templates`            | One row per WO notification N1–N20 (`03-Endpoint-Plan.md` section 3.6.1): new file `seed_work_order_notification_templates.sql`. Needs the categories `Request` and `Approval` in `notification_categories`, and the HTML from `ocean-email-template`. In-app only; email needs no rows. | To do |
| 4c  | `seed_work_order_notification_templates.sql` (re-run, PR #1562) | Run again on every env (review PR #1562): new `phantom_iac_wo_returned` (`22222222-2222-2222-2222-222222225018`, TD45) and the new text of `wo_incoming_request` / `wo_transferred_in` ("Please set its approval flow", TD44) and `wo_rejection_cancelled` ("Rejection Not Accepted"). Dev done 28 Nov (18 WO templates). |
| 4d  | `seed_work_order_casbin.sql` + casbin clean-up (dev 28 Nov) | Casbin `p` rows for 273–279 (PR #1558). On dev the old department roles 1101 / 1102 / 1103 also had 277 / 278 / 279: removed 28 Nov (9 rows; backup in the session scratchpad), so only `… - Approval - Member` gives approve / set flow / transfer (TD36). Check the same on each env before go-live. |
| 4b  | `seed_work_order_config.sql`        | `work_order.request_to` (codes → departments, G33) and `work_order.categories_without_approval` (D4). It also appends the short names PROJECTS, OSF, PO, DRILLING, WLI to `work_order_department_short_names` (G32). Before you run it, check that the Drilling, WLI, PHSS Field and Sangatta Field names are equal to `users.department`.                                                                                                                                                                                                                                                      | Staged, not run            |
| 5   | `work_order_sequences`              | None. The counter row is made on the first WO of each department and year.                                                                                                                                                                                                                                                                                                                                                                                                                | –                          |
| 6   | none for WO-T56 (PR #1672)        | The change needs no seed and no `custom_configurations` row. The data change is the backfill in section 2 #7. |

---

## 4. Permissions and access

| # | Step | Who | Status |
|---|---|---|---|
| 1 | Add the WO privileges to the RBAC sheet ("Phantom PHI Mapping" and "PHI-NEW by Method": route, method, View / Modify) | Ocean | To do |
| 2 | Add the WO routes to `RbacRouteMaps` (page access). Decide first: does the route gate cover the WO pages? (`03` section 5, open point 1) | Ocean | Decide |
| 3 | Retina: insert ROLEACL / ACL rows (SEQ = the new privilege ids) for each department SYSROLE (`{Dept} - Modify - Leader`, `- Modify - Member`, `- Read - Guest`, `- Approval - Member`, new `- Approval Manager` for Layer 2). Use the insert-query format (`GET /roles/{id}/permissions/insert-query`). Replace `{ACLID_*}` before the run. **File ready 27 Nov (TD36):** `src-be/DataAccess/Database/retina_work_order_roles.oracle.sql` (branch `feat/work-order-approval-l0`, staged): 9 departments × (3 new roles `{Dept} - WO - Modify / Approval / Guest` + 4 existing department roles) + Super Admin = 177 ACL rows (approve = 277, TD37); new ROLEACL only for the 3 WO roles. One approval layer (TD35): no Manager role. Phantom side first: `seed_work_order_permissions.sql` (groups 31 / 32, ids 273, 274, 275, 277, 278, 279). CHECK the SYSROLE names of Drilling, WLI, PHSS Field, Sangatta Field | R3 team runs it on prod; Ocean prepares the file | File ready, not run |
| 4 | ~~Put the new Retina-only ids in `permissions.retina_only_ids`~~ Not needed (26 Nov): the WO ids 273–279 are constants in `WorkOrderPermissions` (code). If the prod numbers are not 273–279, change that file before the release | Ocean | Done in code |
| 5 | Dev / staging test users: add the new SEQ to the `mock_auth_sessions` payload, then log in again | Ocean | Dev done 25 Nov (13 `phi.wo.*` users, `06` section 4); staging To do |
| 6 | Remember: the backend uses the permission ID **only to list users**. It never blocks an action by permission. The action checks are the WO status, the Level / Layer, and the copied approver list. | – | Rule |

---

## 5. Data clean-up and migration of old data

| # | Step | Status |
|---|---|---|
| 1 | The ~50 dev Action Plans that already have a `work_order_number`: keep them as they are, or make a WO row for each? (Q15) | Decide |
| 2 | `users.department` values: fix the duplicates ("OSF" / "Operation & Surface Facilities", "Project" / "Projects") and the empty ones. The Incoming / Outgoing tabs and the approver lists depend on them. | To do |
| 3 | Field departments (PHSS Field, Sangasanga / Sangatta / Tanjung Field) have no `users.department` value today. Decide how users of those fields are found. | Decide |
| 4 | WO-T56 (14 Dec): old Action Plans that have only a `work_order_number` and no WO link stay `source = well` (user 12 Dec). Plans that a WO links to become `work_order` (section 2 #7). After the run, check the counts with step 4 of that SQL. | To do (with PR #1672) |
| 5 | WO-T57 (14 Dec): before the deploy, both queries must return 0 rows (dev 14 Dec: 0 and 0). (a) WOs past the disposition whose plan is still a draft (no disposition will submit it). (b) WO plan drafts with no well or no dates (the disposition would submit them incomplete). Fix any row by hand before the deploy. See the SQL below this table. | To do (with PR #1682) |

```sql
-- (a) WO past the disposition, plan still a draft
SELECT w.wo_number, w.status, w.action_plan_source
FROM work_orders w
LEFT JOIN phss_action_plan ph ON w.action_plan_source = 'phss' AND ph.id = w.action_plan_id
LEFT JOIN pep_action_plan  pe ON w.action_plan_source = 'pep'  AND pe.id = w.action_plan_id
WHERE w.deleted_at IS NULL
  AND w.status IN ('project_preparation', 'project_approval', 'on_going', 'completed')
  AND COALESCE(ph.record_state, pe.record_state) = 'draft';

-- (b) WO plan drafts with no well or no dates
SELECT 'phss' AS src, work_order_number FROM phss_action_plan
WHERE deleted_at IS NULL AND source = 'work_order' AND record_state = 'draft'
  AND (well_id IS NULL OR start_date IS NULL OR end_date IS NULL)
UNION ALL
SELECT 'pep', work_order_number FROM pep_action_plan
WHERE deleted_at IS NULL AND source = 'work_order' AND record_state = 'draft'
  AND (well_id IS NULL OR start_date IS NULL OR end_date IS NULL);
```

---

## 6. Release steps (each release)

1. Merge the WO PRs to `phi-dev` in order. Run the tests.
2. Cherry-pick into `release/YYYYMMDD` (one PR, as #1528 / #1532). List every included PR and the merge order in the PR text.
3. Before the deploy:
   - Prepare the migration script and the seed files.
   - Prepare the Retina insert file (send it to the R3 team).
   - Prepare the `custom_configurations` values for prod.
4. Deploy the backend. Then:
   - Run the migrations.
   - Run the seeds.
   - Ask the R3 team to run the Retina file.
5. Deploy the FE.
6. Users log in again, so that the new privileges load into the Retina ACL cache.
7. Smoke test:
   - Create a WO and submit it.
   - Approve it at Level 0.
   - Do Set Approval Flow, Modify and Reject at Level 1.
   - Transfer it, then make a Disposition.
   - Create a Project from it, then Finish.
   - Check the overview cards and the lists.
   - WO-T56: create a PHSS / PEP WO with one Action Plan key; check `action_plan_id` in the response and the plan in the Well menu (`source = work_order`, draft).
   - WO-T56: after Finish Project, update the plan (`POST .../{id}/update`); then submit it on the Well menu after the WO is approved.
8. Log every change of this release in `docs/releases/release-YYYY-MM-DD/` (one file per change, plus a row in the README table).

---

## 7. Decisions needed before go-live
1. ~~Privilege numbers~~ Decided 25 Nov: 273–279.
2. Approval route steps: a new table or new columns.
3. Route gate (`RbacRouteMaps`) on the WO pages: yes or no.
4. Transfer: department + PIC (as the Figma shows) and a sub-unit (as the team doc says)?
5. Level 0 reject: final (decision) or resubmit (the Figma History shows "Revision")?
6. The urgent 2 × 24 h rule: keep or drop?
7. Old Action Plans with a WO number (Q15).
8. Facility Upgrade: OSF (Figma) or Project Z9 (team doc)?

## 8. Follow-ups accepted for later (24 Nov)
- PR #1533: change `field_id` (and optionally `page` / `page_size`) to `string?` (an empty query value gives a 500).
- PR #1533: Incoming hides a WO when the requestor department is also the target or assigned department. Check this before go-live.
- Create-WO PR: store `request_to` as the real department name (map the dropdown label); decide UTC or WIB for `created_at` / `approved_at`.



Test users and test cases: `06-Test-Cases-and-Users.md`.

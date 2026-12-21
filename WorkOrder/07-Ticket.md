# Work Order: tickets (business logic only)

Made on 25 Nov from `03-Endpoint-Plan.md` (section 2 and section 3).
Scope:
- Only the business logic of each endpoint: rules, checks, status changes, and results.
- Not here: FE, infra, seeds, permissions setup, notifications, and release steps. See `05-Production-Checklist.md` and `03` section 6.

How to use this file:
- One ticket = one endpoint or one small group of endpoints.
- Each ticket has a **Test result** block: the test user, the date, the curl request, and the response. Fill it after a curl run on a local WebApi with the dev DB. A ticket is not "Done" without it.
- Put the Jira key in the "Jira" column when the ticket exists. Epic: [PHI-2465 SSDP3](https://digiitphi.atlassian.net/browse/PHI-2465). The Story ↔ ticket map is in section 3.
- Update the "Status" column when work moves.
- **[PHI-2993](https://digiitphi.atlassian.net/browse/PHI-2993)** (25 Nov): the Jira ticket for WO-T01, T02, T04, T05 and T06 (branch `feat/work-order-draft`, commit c7cc887f, PR oceaninov/phantom#1545). Bruno: commit 5de37bf on PR oceaninov/phi-phantom-collections#235.
- The curl test rows stay on dev (user, 25 Nov): 0001/WO/PO/2026 and 0002/WO/PO/2026 (waiting_approval), 0003/WO/PO/2026 (deleted draft). Do not remove them.

Status words: **Done** (merged on `phi-dev`), **PR #nnnn** (committed, PR open), **Staged** (code written and staged, not committed), **Tested, staged** (curl test passed, not committed), **To do**, **Blocked** (needs a decision or another ticket first).

Common rules for all tickets (from `03` and the decisions):
- The backend uses the permission ID **only to list users**. It never allows or blocks an action by permission ID.
- An action is allowed by the **WO state**: the status, the current Level / Layer, and the user in the copied approvers of that step.
- Each action writes one row in `work_order_histories`.
- Levels: 0 = requestor department, 1 = target department, 2 = assigned department (after a Transfer).
- Layers: 1 = Senior / Asst. Manager, 2 = Manager.

---

## 1. Ticket list

| ID     | Title                                                  | Endpoint (`03` #) | Depends on      | Jira                                                                                                                                                                                                                                                                                                            | Status                                                                                                                                                                                                                                 |
| ------ | ------------------------------------------------------ | ----------------- | --------------- | --------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- | -------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| WO-T00 | Overview cards and list                                | #1, #2            | –               | [PHI-2992](https://digiitphi.atlassian.net/browse/PHI-2992), [PHI-3107](https://digiitphi.atlassian.net/browse/PHI-3107)                                                                                                                                                                                        | Done (#1530, #1533, #1539)                                                                                                                                                                                                             |
| WO-T01 | Next WO number (preview)                               | #3                | WO-T20 (format) | [PHI-2993](https://digiitphi.atlassian.net/browse/PHI-2993)                                                                                                                                                                                                                                                     | Done (PR #1545, merged 26 Nov), tested                                                                                                                                                                                              |
| WO-T02 | Form options                                           | #4                | –               | [PHI-2993](https://digiitphi.atlassian.net/browse/PHI-2993)                                                                                                                                                                                                                                                     | Done (PR #1545, merged 26 Nov), tested                                                                                                                                                                                              |
| WO-T03 | Approval route for WO (layers + permission)            | #5, section 3.2          | –               | –                                                                                                                                                                                                                                                                                                               | Skipped for now (25 Nov; TD18). Route categories are data since 26 Nov (TD34): `wo_approve_level_0 / 1 / 2`, `wo_reject_level_0 / 1 / 2`, one per department of the Level |
| WO-T04 | Save draft and update draft                            | #6, #7            | –               | [PHI-2993](https://digiitphi.atlassian.net/browse/PHI-2993)                                                                                                                                                                                                                                                     | Done (PR #1545, merged 26 Nov), tested                                                                                                                                                                                              |
| WO-T05 | Create (submit) WO, no approval logic                  | #8                | WO-T04          | [PHI-2993](https://digiitphi.atlassian.net/browse/PHI-2993)                                                                                                                                                                                                                                                     | Tested; B4 fixed (4c0a5580); Done (PR #1545, merged 26 Nov). Changed in PR #1548: the route must be `wo_approve_level_0` of the requestor department (TD34) |
| WO-T06 | Delete draft                                           | #9                | WO-T04          | [PHI-2993](https://digiitphi.atlassian.net/browse/PHI-2993)                                                                                                                                                                                                                                                     | Done (PR #1545, merged 26 Nov), tested                                                                                                                                                                                              |
| WO-T07 | WO details and allowed actions                         | #10               | WO-T05          | [PHI-2994](https://digiitphi.atlassian.net/browse/PHI-2994)                                                                                                                                                                                                                                                     | Done (PR #1548, merged 26 Nov at `c3de24ac`; curl `archive/12-CurlTest.md`): `GET /work-order/{id}` + `actions` (Reject only when the Level has its reject route; `create_project` for a disposition PIC or a user of the Level department) |
| WO-T08 | Approval history and modification comparison           | #11               | WO-T05          | [PHI-3106](https://digiitphi.atlassian.net/browse/PHI-3106)                                                                                                                                                                                                                                                     | Done (PR #1544, merged 26 Nov) |
| WO-T09 | Attachments: list, add and delete                      | #12, #13, Notion #7 | WO-T04          | [PHI-2995](https://digiitphi.atlassian.net/browse/PHI-2995)                                                                                                                                                                                                                                                     | Done (PR #1547, merged 26 Nov). 7 unit tests pass, curl done (dev). Adds an extra edit-description endpoint (`POST .../attachments/{attachment_id}`). Only the WO creator can change files (Modify flow later); no history rows |
| WO-T10 | Approve and bulk approve                               | #15, #16          | WO-T05          | [PHI-2996](https://digiitphi.atlassian.net/browse/PHI-2996), [PHI-3055](https://digiitphi.atlassian.net/browse/PHI-3055)                                                                                                                                                                                        | Done (PR #1548, merged 26 Nov at `c3de24ac`; curl `archive/12-CurlTest.md`): Level 0 + Level 1 / 2 approve, bulk |
| WO-T11 | Modify                                                 | #17               | WO-T10, WO-T15  | [PHI-2998](https://digiitphi.atlassian.net/browse/PHI-2998), [PHI-2999](https://digiitphi.atlassian.net/browse/PHI-2999), [PHI-3002](https://digiitphi.atlassian.net/browse/PHI-3002), [PHI-3049](https://digiitphi.atlassian.net/browse/PHI-3049), [PHI-3056](https://digiitphi.atlassian.net/browse/PHI-3056) | Done (PR #1548, merged 26 Nov at `c3de24ac`; curl `archive/12-CurlTest.md`): Level 0 (TD23 + Self Modify) and Level 1 / 2 (two-Manager review) |
| WO-T12 | Reject                                                 | #18               | WO-T10, WO-T15  | [PHI-2997](https://digiitphi.atlassian.net/browse/PHI-2997), [PHI-3004](https://digiitphi.atlassian.net/browse/PHI-3004), [PHI-3051](https://digiitphi.atlassian.net/browse/PHI-3051), [PHI-3058](https://digiitphi.atlassian.net/browse/PHI-3058)                                                              | Done (PR #1548, merged 26 Nov at `c3de24ac`; curl `archive/12-CurlTest.md`): ~~every Level through its own `wo_reject_level_0 / 1 / 2` route (TD21, TD34)~~ 27 Nov (TD41): the Manager of the same Level decides, PR #1561, merged 27 Nov |
| WO-T13 | Modification decision                                  | #19               | WO-T11          | [PHI-3000](https://digiitphi.atlassian.net/browse/PHI-3000), [PHI-3001](https://digiitphi.atlassian.net/browse/PHI-3001), [PHI-3003](https://digiitphi.atlassian.net/browse/PHI-3003), [PHI-3050](https://digiitphi.atlassian.net/browse/PHI-3050), [PHI-3057](https://digiitphi.atlassian.net/browse/PHI-3057) | Done (PR #1548, merged 26 Nov at `c3de24ac`; curl `archive/12-CurlTest.md`) (Level 0 reject = back to Layer 1, to confirm) |
| WO-T14 | Rejection decision                                     | #20               | WO-T12          | [PHI-3052](https://digiitphi.atlassian.net/browse/PHI-3052), [PHI-3059](https://digiitphi.atlassian.net/browse/PHI-3059)                                                                                                                                                                                        | Done (PR #1548, merged 26 Nov at `c3de24ac`; curl `archive/12-CurlTest.md`): ~~the reject route round on every Level (TD34)~~ 27 Nov (TD41): the Manager of the same Level confirms or does not approve (`rejection_not_accepted`), PR #1561, merged 27 Nov |
| WO-T15 | Set Approval Flow (Level 1 / 2)                        | #21               | WO-T03          | [PHI-3005](https://digiitphi.atlassian.net/browse/PHI-3005), [PHI-3054](https://digiitphi.atlassian.net/browse/PHI-3054)                                                                                                                                                                                        | Done (PR #1548, merged 26 Nov at `c3de24ac`; curl `archive/12-CurlTest.md`): route = `wo_approve_level_1 / 2` of the Level's department (TD34) |
| WO-T16 | Approvers of a step (users by permission + department) | #22, section 3.1         | WO-T03          | [PHI-3005](https://digiitphi.atlassian.net/browse/PHI-3005), [PHI-3054](https://digiitphi.atlassian.net/browse/PHI-3054)                                                                                                                                                                                        | Done (PR #1548, merged 26 Nov at `c3de24ac`; curl `archive/12-CurlTest.md`): `GET /work-order/{id}/approvers`, `/users/by-permission?department=`, WO ids 273–279 Retina-only in code (`WorkOrderPermissions`) |
| WO-T17 | Transfer options and Transfer                          | #23, #24          | WO-T10          | [PHI-3048](https://digiitphi.atlassian.net/browse/PHI-3048)                                                                                                                                                                                                                                                     | Done (PR #1548, merged 26 Nov at `c3de24ac`; curl `archive/12-CurlTest.md`) (sub_unit + pic_ids both optional, to confirm) |
| WO-T18 | Disposition                                            | #25               | WO-T10          | [PHI-3006](https://digiitphi.atlassian.net/browse/PHI-3006)                                                                                                                                                                                                                                                     | Done (PR #1548, merged 26 Nov at `c3de24ac`; curl `archive/12-CurlTest.md`) |
| WO-T19 | Project prefill                                        | #26               | WO-T18          | [PHI-3060](https://digiitphi.atlassian.net/browse/PHI-3060)                                                                                                                                                                                                                                                     | Done (PR #1548, merged 26 Nov at `c3de24ac`; curl `archive/12-CurlTest.md`): category `other`, `work_type` from the disposition; 403 unless a disposition PIC or a user of the Level department (`c3de24ac`) |
| WO-T20 | WO number format from config                           | Section 3.3              | –               | –                                                                                                                                                                                                                                                                                                               | Done (PR #1548, `f901caf4`): `work_order.number_format` (detail `format`; `{seq:Dn}`, `{short}`, `{year}`); no row / invalid = `{seq:D4}/WO/{short}/{year}` (today). Unit tests pass |
| WO-T21 | Action Plan link to the WO                             | Section 3.4              | WO-T05          | –                                                                                                                                                                                                                                                                                                               | PR #1562 (`440e96ce`, 28 Nov): `work_order_id` on the AP submit; TD48 (skip the PO review, to confirm). AP + WO tests 412 / 412, live curl OK on `0074/WO/PO/2026` (see below) |
| WO-T22 | Project changes for a WO project                       | Section 3.5              | WO-T19          | [PHI-3060](https://digiitphi.atlassian.net/browse/PHI-3060)                                                                                                                                                                                                                                                     | Done (PR #1548, `872e64e8`, `cdb86241`, `c3de24ac`): `projects.work_type` + category `other`; create takes `work_order_id`; WBS optional on submit; the WO follows its projects (project_approval / on_going / project_preparation / completed); `POST /projects` with `work_order_id` = 403 unless a disposition PIC or a user of the Level department. **PR #1552 (merged 26 Nov, `feat/PHI-2996-wo-notifications`, `a38c8923`):** N18 project returned, N19 WO completed, no approval email for a WO project. Not done: the AP WO skip of the project approval (needs WO-T21), project approvers (Q36) |
| WO-T23 | My approval list: WO steps                             | Section 3.6              | WO-T10          | –                                                                                                                                                                                                                                                                                                               | Done (PR #1548, merged 26 Nov at `c3de24ac`; curl `archive/12-CurlTest.md`): `work_order_approval` group, type `work_order` |
| WO-T24 | Export (all levels)                                    | #27               | WO-T00          | [PHI-3053](https://digiitphi.atlassian.net/browse/PHI-3053)                                                                                                                                                                                                                                                     | Skipped 26 Nov: no format or content yet (G35)                                                                                                                                                                                         |
| WO-T25 | List: `can_approve` flag for each row (bulk-approve checkbox) | #2 | WO-T00, WO-T10 | [PHI-3107](https://digiitphi.atlassian.net/browse/PHI-3107) | Done in PR #1562 branch (28 Nov): PR #1564 `17e6e94b` merged into `feat/PHI-2997-wo-no-decision-endpoints` at `7d4b4d52`. WO tests 122 / 122, full suite 5,997 + 3 known failures, live curl OK (see below) |
| WO-T26 | FE feedback 28 Nov: no Reject after `rejection_not_accepted`; Set Approval Flow not in the History tab | #6, #15, #18 | WO-T12, WO-T09 | – (to create) | PR #1562 (`f1e42ec6`, 28 Nov): `no_reject` set on `reject_refused`, Reject blocked on every Level (400), reset on Level change / transfer / new cycle; no History item for `approval_flow_set`. WO tests 122 / 122, live curl OK on `0073/WO/PO/2026` (see below) |
| WO-T27 | FE feedback 28 Nov: after the disposition, the WO PIC list shows only the disposition PICs | #10, #27 | WO-T18 | – (to create) | PR #1562 (`08defc2a`, 28 Nov): `WorkOrderPics.Current` in the detail and the export. WO tests 130 / 130, live curl OK on `0072/WO/PO/2026` (see below) |
| WO-T28 | FE request 29 Nov: decision actions in the review states (`rejection_decision`, `modification_decision`, `modification_modify`) | #10 | WO-T13, WO-T14 | – (to create) | Done (PR #1569 merged 28 Nov). PR #1569 (open 29 Nov, `121e1238`, branch `feat/PHI-2997-wo-decision-actions`, mergeable). Deploy to dev after merge. WO tests 131 / 131, live curl OK on `0078`, `0079/WO/PO/2026` |
| WO-T29 | FE feedback 29 Nov: Level 0 Manager Self Modify must look like Approve (cycles, History tab) | #10, #15 | WO-T11, WO-T08 | – (to create) | In PR [#1610](https://github.com/oceaninov/phantom/pull/1610) (`007166c6`, 1 Dec). Still open: PIC empty at Level 1? History tab for the target department? |
| WO-T30 | User request 29 Nov: remove `attachment` and `attachments` from the WO detail | #10 | WO-T07, WO-T09 | – (to create) | In PR [#1610](https://github.com/oceaninov/phantom/pull/1610) (`d708ebd0`, 1 Dec) |
| WO-T31 | Check 29 Nov: Level 1 / 2 reject or modify review shows the Manager `received_date` = the Senior's | #10 | WO-T13, WO-T14 | – (to create) | In PR [#1610](https://github.com/oceaninov/phantom/pull/1610) (`3e2f0107`, 1 Dec) |
| WO-T32 | Check 29 Nov: detail shows a duplicate level 1 when a Level 1 proposal is back at Level 0 | #10 | WO-T07, WO-T14 | – (to create) | Done (PR #1572 merged 29 Nov). PR #1572 (`9627ffee`, 29 Nov, branch `feat/PHI-2997-wo-t32-t33`): fix 1, at Level 0 each cycle keeps only the Level 0 rows (banner unchanged). WO + AP tests 199 / 199; local API on dev: `0090` shows levels 1, 2 / 2 (no duplicate), `current_fe_level` 2 |
| WO-T33 | User rule 29 Nov (TD51): target department Manager Modify = auto approve | #15 | WO-T11, WO-T14 | – (to create) | Done (PR #1572 merged 29 Nov). PR #1572 (`9627ffee`, same as WO-T32): the Level's Manager in `modification_review` gets `modification_modify`; Modify = applied + `approved` (no requestor Manager step). One-layer flow (user, 29 Nov: "if Manager Modify then auto approve, no need to go to the requestor"): the Layer 1 user is the last layer = the Manager, so Modify = applied + `approved` (`adb95142`, with the review fixes). Live on dev `0091/WO/PO/2026` OK. The detail cycles and the History tab after the Self Modify need WO-T29 |
| WO-T34 | FE question 29 Nov: Transfer `department` takes any text; a request_to code (`projects`) gets the WO stuck at Level 2 | #24 | WO-T17 | – (to create) | Done (PR #1576 merged 29 Nov; seed not run on dev). PR [#1576](https://github.com/oceaninov/phantom/pull/1576) (`fix/PHI-2997-wo-transfer-department`, not built): `department` must be a `work_order.request_to` department; a code is stored as its name; else 400. FE answer: send the department **name** (`Project`), not the `request_to` code. Dev: `0094/WO/PO/2026` = `projects` (stuck `waiting_approval` · L2), `0060/WO/PO/2026` = `OSF` |
| WO-T35 | FE feedback 29 Nov: notification link opens `/work-order/{id}`; must be `/work-order/{working_area}/detail/{id}/overview` | Section 6.2 (N1–N19) | WO-T16 | – (to create) | Done (PR [#1583](https://github.com/oceaninov/phantom/pull/1583) merged 30 Nov). Old rows on dev: 581 links in the old form. Also: reject templates `danger` (seed + dev) |
| WO-T36 | Check 29 Nov: no API gives the projects of a WO (FE cannot show the WO project) | #2.4 detail, Projects list | WO-T22 | – (to create) | Ticket only (not built). `0097` project `9442c7b4` is returned to `phi.wo.prj.pic` by `GET /projects` and `/projects/{id}`; the WO detail has no project field. Data: a project takes the **creator's** department, so `0092` project = OSF while the WO is at Projects |
| WO-T37 | User rule 29 Nov (TD52): "to the requestor" notifications = creator + the current PICs of the right department (requestor PICs before Transfer / Disposition, then the newest PICs) | Section 6.2 (N2, N4, N5, N6, N8, N10, N14, N15, N19, …) | WO-T27 | – (to create) | Done (PR [#1586](https://github.com/oceaninov/phantom/pull/1586) merged 30 Nov) |
| WO-T38 | User 29 Nov: upload several attachments at once (Create, Draft, Modify, Add attachments) | #6, #7, #8, #12, #17 | WO-T09 | – (to create) | Done (PR [#1587](https://github.com/oceaninov/phantom/pull/1587) merged 30 Nov) |
| WO-T39 | QA bug 29 Nov: `create_project` shown to every user who sees the WO, not only the disposition PICs | #10 detail `actions`, `POST /projects` | WO-T19, TD39 | [PHI-3153](https://digiitphi.atlassian.net/browse/PHI-3153), [PHI-3155](https://digiitphi.atlassian.net/browse/PHI-3155) (duplicate) | Done (PR [#1588](https://github.com/oceaninov/phantom/pull/1588) merged 30 Nov; live on dev: `0126` only `r3test.agungeka` gets `create_project`). TD53: only the disposition PIC (actions, prefill, POST /projects); TD54: Disposition needs casbin 275 |
| WO-T40 | QA bug 29 Nov: Level 2 Set Approval Flow "No options data" after a Transfer | #15, #10 detail | WO-T15, WO-T34 | [PHI-3149](https://digiitphi.atlassian.net/browse/PHI-3149) | Done on `phi-dev` (`53dd376d`, 29 Nov): detail `transferred_to_department` = the Request To code. Live on dev (`0143` → `projects`). Jira still To Do: QA retest |
| WO-T41 | QA (PRD defect) 29 Nov: WO WBS has no length check; must follow Project | #6, #7, #8, #17 | WO-T05 | [PHI-3154](https://digiitphi.atlassian.net/browse/PHI-3154) point 6 | On hold (user 30 Nov: "abaikan dulu"). Project BE limit is **16**, FE says 20 |
| WO-T42 | QA bug 30 Nov: Estimation Cost from Create Project is not saved | `POST/PUT /projects`, project detail | WO-T19, WO-T22 | [PHI-3618](https://digiitphi.atlassian.net/browse/PHI-3618) (FE part: [PHI-3619](https://digiitphi.atlassian.net/browse/PHI-3619) "Rp" → USD) | Done (`13450e7d`, PR [#1599](https://github.com/oceaninov/phantom/pull/1599) merged 30 Nov). FE part PHI-3619 |
| WO-T43 | QA bug 30 Nov: WO Number "-" on Project Details of a WO project | project detail | WO-T22 | [PHI-3631](https://digiitphi.atlassian.net/browse/PHI-3631) | Done (`ddfa6823`, PR [#1599](https://github.com/oceaninov/phantom/pull/1599) merged 30 Nov). QA "Tested good" (Jira comment 1 Dec 00:31); Jira still Dev In Progress, unassigned |
| WO-T44 | QA bug 30 Nov: overview `in_review` counts WOs after their Level is approved | #1 overview | WO-T23 | [PHI-3632](https://digiitphi.atlassian.net/browse/PHI-3632) | Done (`38dc8a98` + `91cc7c41`, PR [#1599](https://github.com/oceaninov/phantom/pull/1599) merged 30 Nov). **Follow-up 1 Dec (TD56, Dany rule):** `f5a53f5b` on `fix/PHI-3632-overview-cards`, PR [#1610](https://github.com/oceaninov/phantom/pull/1610) (replaces #1609, closed by the branch rename); WO tests 162 / 0 failed |
| WO-T45 | QA bug 30 Nov: Level 1 Layer 1 approve makes the WO Approved; the Layer 2 Manager is skipped | #13 approve (Level 1 / 2) | WO-T10, WO-T15 | [PHI-3234](https://digiitphi.atlassian.net/browse/PHI-3234) | Not a bug (QA 30 Nov "INVALID, as discussed with team"; code `ApproveTargetAsync`). No code change. Docs: `09` Test #1, #1.1, #2.5 fixed. Jira still To Do: close |
| WO-T46 | QA bug 30 Nov: Level 1 N3 "Incoming Work Order Request" only to `PHI.WO.GM`, not OSF Senior | Section 6.2 N3 | WO-T27, TD40 | [PHI-3388](https://digiitphi.atlassian.net/browse/PHI-3388) | Not a bug (QA 30 Nov, rule confirmed; Jira Done). N3 = Set Approval Flow (278) holders of the Level department. No code change. Docs: `09` Test #1 |
| WO-T47 | User 1 Dec: Modify does not change `request_to` and `field_id` | #17 Modify (`PUT /work-order/{working_area}/{id}`) | WO-T11, WO-T13 | [PHI-3668](https://digiitphi.atlassian.net/browse/PHI-3668) (QA 1 Dec, tagged FE; the cause is BE) | In PR [#1610](https://github.com/oceaninov/phantom/pull/1610) (`6a8ff591`, 1 Dec). TD55: Request To **and** Field can change on Modify |
| WO-T48 | User 2 Dec: `GET /work-order/phss/overview` = 404 for `mk.agung.sedayu` on dev.phi.pertamina.com | All WO routes (`R3ComponentFilter` FR-011) | TD58 | – | Fix merged in PR #1615 (`5cb268ed`), then **reverted** in PR #1616 (`0636682c`): config difference, not a code bug |
| WO-T49 | QA bug 3 Dec: Need Approval and My Task List empty for the WO approver, but the N1 notification came in | `GET /my-task-list`, `GET /my-task-badge` | WO-T23 | [PHI-3819](https://digiitphi.atlassian.net/browse/PHI-3819) | PR [#1623](https://github.com/oceaninov/phantom/pull/1623) merged 4 Dec (Level 0). Reopened part (Level 1 / 2 with no flow): PR [#1702](https://github.com/oceaninov/phantom/pull/1702) (`5827f04c`), curl on dev passed 16 Dec |
| WO-T50 | QA bug 3 Dec: Create Project stays after the project is made, so one WO gets two projects. User 3 Dec: one WO, one project (replaces K15) | WO detail `actions` + new `project`, `GET .../project-prefill`, `POST /projects` | WO-T22, WO-T39 | [PHI-3821](https://digiitphi.atlassian.net/browse/PHI-3821) | Fix in PR [#1624](https://github.com/oceaninov/phantom/pull/1624), branch `fix/PHI-3821-wo-one-project` (open) |
| WO-T51 | QA bug 3 Dec, reopened 6 Dec: Modify Work Order modal is blank (FE `remainingFileCount` reads `.length` of undefined) | WO detail (no `attachments` since WO-T30), `GET /work-order/{working_area}/{id}/attachments` | WO-T30 | [PHI-3820](https://digiitphi.atlassian.net/browse/PHI-3820) | BE: `attachments` back in the detail, branch `fix/PHI-3820-wo-detail-attachments` (staged); FE fix still advised |
| WO-T52 | Check 7 Dec: Create WO Action Plan keys have no agreed JSON; Bruno shows only `well_test` with other field names | `POST /work-order/{working_area}`, `POST /work-order/draft`, draft update, WO detail `action_plan` | WO-T21, TD30, Q46 | – | Done: Bruno + `04` section 12 (staged). User 7 Dec: no backend validation; FE hides PHSS sonolog |
| WO-T53 | User 9 Dec: "also add param action plan on work order" + "also add on create work order": the WO detail and the Create / Draft responses show the linked Action Plan | `GET /work-order/{working_area}/{id}`, `POST /work-order/{working_area}`, `POST /work-order/draft`, `POST /work-order/draft/{id}` | WO-T21, TD32, TD48 | – | Staged in `.worktrees/wo-detail-linked-ap` (`feat/wo-detail-linked-action-plan`); not built or run |
| WO-T54 | User 9 Dec: "it must contains drilling, sangasanga, sda1, sda2, tanjung field": 5 more Request To codes | `GET /work-order/form-options` (`request_to` list), `POST /work-order/{working_area}`, `POST /work-order/draft[/{id}]` (`request_to` check) | WO-T02, G20, G33 | – | Seed: PR #1650 (`fix/WO-T54-request-to-codes`); Bruno `25f62c3` (PR #235); **dev DB updated 9 Dec** (5 `UPDATE`s, 11 codes) |
| WO-T55 | FE 11 Dec (`WO_ACTION_PLAN_DETAIL_API_CHANGES.md`): WO detail `action_plan` gives only ids; FE asks for a name next to each id | `GET /work-order/{working_area}/{id}` (`action_plan`) | WO-T52, WO-T21 | – | PR [#1662](https://github.com/oceaninov/phantom/pull/1662) (`c653ad15`, `feat/WO-T55-wo-detail-ap-names`); tests 195/195; curl on dev passed 11 Dec. WHC / compression labels: FE maps |
| WO-T56 | User 12–14 Dec: "add source on action plan" + "create wo add action plan as optional ... waiting_approval" + "update action plan that have source = wo": Create WO makes the Action Plan; direct update of a WO Action Plan | `POST /work-order/{working_area}`, `POST /work-order/draft/{id}`, `POST /well-surveilence/action-plans/{pep\|phss}/{id}/update` (new), `.../submit`, `.../draft`, list, detail | WO-T21, WO-T52, WO-T53, TD48 | – | PR [#1672](https://github.com/oceaninov/phantom/pull/1672) (`8e346b91`, `feat/action-plan-update`), not built or tested; Bruno [phi-phantom-collections PR #272](https://github.com/oceaninov/phi-phantom-collections/pull/272); migration `AddActionPlanSource` not run on dev |
| WO-T57 | User 14 Dec: "WO akan completed apapun action plan statusnya" + "ketika send disposisi action plan waiting approval kalau tidak perlu maka on schedule" + "update ... project harus sudah finish" + "when action plan reject, and project not created, wo still done and cannot create project" + "can create project when action plan record status = on_schedule": the WO Action Plan follows the WO execution | WO disposition, `POST /projects` (with `work_order_id`), AP review / reject round, `.../submit`, `POST /well-surveilence/action-plans/{pep\|phss}/{id}/update` | WO-T56, WO-T50, TD61 | – | PR [#1682](https://github.com/oceaninov/phantom/pull/1682) (`2c888f33`, `feat/wo-t57-ap-follows-wo`); Bruno [#275](https://github.com/oceaninov/phi-phantom-collections/pull/275); built, tests pass, curl on dev passed 14 Dec |
| WO-T58 | Check 14 Dec (FE curl, WO `0318/WO/PO/2026`): a WO Modify proposal loses the Action Plan; the Modification Comparison shows `action_plan.*` removed, and the WO detail `action_plan` becomes null after an accepted Modify | `GET /work-order/{area}/{id}/modifications`, WO detail `action_plan`, Modify | WO-T52, WO-T11, WO-T13 | – | Fixed on PR [#1682](https://github.com/oceaninov/phantom/pull/1682) (with WO-T59 / WO-T60), built, tests pass, curl on dev 14 Dec |
| WO-T59 | Check 14 Dec (FE curl): the FE calls `POST .../action-plans/{phss\|pep}/{id}/update` during the WO Modify flow (WO in `modification_review`); the live plan changes before the Manager decides; conflicts with WO-T56 (Modify does not touch the AP) and WO-T57 R8 (update only after Finish Project → 400 after #1682) | FE Modify flow, `.../{id}/update` | WO-T56, WO-T57, WO-T58 | – | Decided: option A (Modify carries the AP); built on PR #1682, curl on dev 14 Dec |
| WO-T60 | User 14 Dec (FE curl): Create WO with a choke key fails on a test well because another WO's draft plan (WO 0310, waiting its WO) holds the same well/dates; "use 1": a WO draft plan does not reserve | `POST /work-order/{area}` (Create), disposition, AP overlap / unique AL mode / unique well test checks | WO-T57, WO-T59 | – | Built on PR #1682, curl on dev 14 Dec |
| WO-T61 | Scenario judge 15 Dec (PR #1682): (1) a date-only Modify and (2) the WHC / SRP / ESP rules are not checked when the Senior proposes, so the Manager's approve fails with 400; (3) a WO whose disposition the WO-T60 re-check refuses stays `approved` with no way out. User 15 Dec: "Option A", "yes doit" | `PUT /work-order/{area}/{id}` (Modify), Modify decision (approve / reject), WO detail `actions` | WO-T59, WO-T60, TD65 | – | PR #1682 (`a95ce913`); tests pass (only the 27 known baseline failures); curl on dev passed 15 Dec (WOs `0323`–`0325`); Bruno #275 `a1096e5` |
| WO-T62 | Curl Test #7.3 on dev 15 Dec (WOs `0326`, `0327`): the OSF PIC (the disposition PIC) cannot see or update the WO Action Plan; `POST .../action-plans/phss/{id}/update` gives 400 "Action plan not found", also in the Finish Project pop-up | `POST /well-surveilence/action-plans/{pep\|phss}/{id}/update`, AP list / detail (PHI-2442 visibility), WO disposition | WO-T57, WO-T56, PHI-2442 | – | PR [#1695](https://github.com/oceaninov/phantom/pull/1695) (`216bfaca`, `fix/WO-T62-disposition-pic-sees-plan`), option 2; tests pass; curl on dev passed 15 Dec (WO `0328`) |
| WO-T63 | Check 21 Dec (WO `0003/WO/OSF/2026`): the Modification Comparison shows the Action Plan as one row of raw JSON with ids (`action_plan.choke_adjustment`), and `request_to` as "Po". The FE spec #15 asks for display strings | `GET /work-order/{working_area}/{id}/modifications` | WO-T08, WO-T58, WO-T59, WO-T55 | – | PR [#1738](https://github.com/oceaninov/phantom/pull/1738) (`6cdff396`, `fix/WO-T63-modification-display`); tests pass; curl on dev passed 21 Dec (WO `0003`) |
| WO-T64 | User 21 Dec: Finish Project of a WO project with an Action Plan opens the AP modal; the update of the AP after Finish makes the AP **done**. Nothing stored "done" before (status derived from approval_status and dates; a finished plan stayed on_schedule / overdue) | `POST /well-surveilence/action-plans/{pep\|phss}/{id}/update`, AP list / detail status, list filter `status=done`, view `history` | WO-T57 (R8), WO-T62 | – | On PR [#1738](https://github.com/oceaninov/phantom/pull/1738) (`eecbc249`, with WO-T63); tests pass; migration not applied to dev, no curl yet |
| WO-T65 | User 21 Dec: Finish Project of a WO project with an Action Plan takes the plan values (optional key, same as Create WO, JSON object) and makes the plan done; the Action Plan update no longer needs a finished project | `POST /projects/finish`, `POST /well-surveilence/action-plans/{pep\|phss}/{id}/update` | WO-T64, WO-T57 (R8), WO-T62 | – | PR [#1752](https://github.com/oceaninov/phantom/pull/1752) (`6bc48f2a`, `9dcfb8c2`); tests pass; curl on dev passed 21 Dec (WO `0327`); Bruno #294 |
| WO-T37 | QA bug 29 Nov ([PHI-3149](https://digiitphi.atlassian.net/browse/PHI-3149)): Level 2 Set Approval Flow shows "No options data" after a transfer | #24 | WO-T34, WO-T17 | PHI-3149 | PR [#1584](https://github.com/oceaninov/phantom/pull/1584) (`53dd376d`, branch `fix/PHI-3149-transfer-department-code`), open. Dev data: `0094` + `0095` `projects` → `Project` (done) |


**PR #1548** (merged into `phi-dev` 26 Nov 04:33 at `c3de24ac`): WO-T07, T10–T20, T23 and most of T22. Migrations `AddProjectWorkType` + `AddWorkOrderRowVersion` and the notification seed (15 templates) are applied on dev. Curl 26 Nov: 65 / 69 pass on the full run (section F timed out on the dev DB; F alone passed 3 / 3), `archive/12-CurlTest.md`. Review fixes in the last commits: 409 on a parallel approve (`3bab64db`), project access by disposition PIC or Level department, active users only in every flow (`c3de24ac`). Not built: Bruno requests, the AuditModules rule for `/work-order`.

**PR #1552** (open 26 Nov, `feat/PHI-2996-wo-notifications` on `phi-dev`, `a38c8923`): N18 `phantom_iac_wo_project_returned`, N19 `phantom_iac_wo_completed`, and no project approval email for a WO project (TD17). The 2 templates are seeded on dev (17 `phantom_iac_wo_*` rows). 82 WO + notifier unit tests pass.
---

## 2. Tickets

### WO-T01: Next WO number (preview)
`GET /work-order/next-number`
- Show the next WO number for the department of the user.
- Do not take the number. Only Save Draft and Create take it.
- Use the same counter as the Action Plan (`WorkOrderNumbers`). A WO and an Action Plan never share a number.
- Format comes from WO-T20.

Acceptance:
- Given a user of PO, when the user opens the form, then the result is the next PO number, and the counter does not change.

Code (25 Nov, `feat/work-order-draft`, staged): `WorkOrderFormService.GetNextNumberAsync`. Source: `work_order_sequences` (`last_seq` + 1 for the short name and year). Only when the year has no row yet, it counts the numbers already used by action plans and work orders. Dev, 25 Nov: SDA1/2026 `last_seq` 96 → next `0097/WO/SDA1/2026`; SDA2/2026 = 13. Only SDA1 / SDA2 have a short name on dev. Result `{ sequence_number, wo_number, department }`. A department with no short name gives 400.

Test result:
- Status: **Pass** (all cases give the expected result).
- User: phi.wo.po.pic. Both are Production Operations users from `mock_auth_sessions` on dev.
- Date: 25 Nov 2026. Local WebApi (`feat/work-order-draft`) on the dev DB, after `seed_work_order_config.sql`. Quartz kept in RAM for the run (local change, not staged).
- Cases:

**next number**: user `phi.wo.po.pic`, HTTP 200

```bash
curl -X GET "{{base_url}}/api/v1/work-order/next-number" -H "Authorization: Bearer <token of phi.wo.po.pic>"
```

```json
{
    "data": {
        "sequence_number": "0001",
        "wo_number": "0001/WO/PO/2026",
        "department": "Production Operations"
    },
    "process_time": "512.42ms",
    "status": "success",
    "code": "00",
    "message": "Get next work order number succeed"
}
```

**next number after a save (counter moved)**: user `phi.wo.po.pic`, HTTP 200

```bash
curl -X GET "{{base_url}}/api/v1/work-order/next-number" -H "Authorization: Bearer <token of phi.wo.po.pic>"
```

```json
{
    "data": {
        "sequence_number": "0002",
        "wo_number": "0002/WO/PO/2026",
        "department": "Production Operations"
    },
    "process_time": "338.63ms",
    "status": "success",
    "code": "00",
    "message": "Get next work order number succeed"
}
```


### WO-T02: Form options
`GET /work-order/form-options`
- Return in one call:
  - Request To (code + label). For each code, show if Category and Function are on.
  - Categories (and Functions) for each Request To.
  - Urgency levels.
  - Budget types: `abibd`, `abinbd`, `abo_routine`, `abo_non_routine`.
  - The categories that need no approval.
- Source: `custom_configurations`. The schedule kind is not in the result (the BE sets it on Create).

Acceptance:
- Given a Request To with Category off, then the result has no categories for it.

Code (25 Nov, staged): `WorkOrderFormService.GetFormOptionsAsync`. Result `{ request_to: [{ code, department }], budget_types, categories_without_approval }`.
- Gap: config has no urgency list and no categories for each Request To yet. The FE keeps them for now. The Category on / off rule is also not in config yet.

Test result:
- Status: **Pass** (all cases give the expected result).
- User: phi.wo.po.pic. Both are Production Operations users from `mock_auth_sessions` on dev.
- Date: 25 Nov 2026. Local WebApi (`feat/work-order-draft`) on the dev DB, after `seed_work_order_config.sql`. Quartz kept in RAM for the run (local change, not staged).
- Cases:

**form options**: user `phi.wo.po.pic`, HTTP 200

```bash
curl -X GET "{{base_url}}/api/v1/work-order/form-options" -H "Authorization: Bearer <token of phi.wo.po.pic>"
```

```json
{
    "data": {
        "request_to": [
            {
                "code": "osf",
                "department": "Operation & Surface Facilities"
            },
            {
                "code": "projects",
                "department": "Project"
            },
            {
                "code": "po",
                "department": "Production Operations"
            },
            {
                "code": "wli",
                "department": "WLI"
            },
            {
                "code": "phss_field",
                "department": "PHSS Field"
            },
            {
                "code": "sangatta_field",
                "department": "Sangatta Field"
            }
        ],
        "budget_types": [
            "abibd",
            "abinbd",
            "abo_routine",
            "abo_non_routine"
        ],
        "categories_without_approval": [
            "choke_adjustment",
            "sonolog_bjp_update",
            "artificial_lift_update",
            "maintenance_field",
            "modification"
        ]
    },
    "process_time": "83.74ms",
    "status": "success",
    "code": "00",
    "message": "Get work order form options succeed"
}
```


### WO-T03: Approval route for WO (layers + permission)
`GET /approval-routes?category=work_order&department_id=&search=&status=active`, `GET /approval-routes/{id}`, and the create / update of a route.
- ~~A WO route has the category "Work Order - {Department}".~~ **26 Nov (TD34):** one route per Level and per department of that Level: `wo_approve_level_0` (requestor), `wo_approve_level_1` (target / Request To), `wo_approve_level_2` (transfer); the same for `wo_reject_level_0 / 1 / 2`. The route's `department_id` = the Level's department. The single `work_order` category is no longer accepted. No code change in the approval route module (the category is free text); the layers + permission part below is still skipped.
- Each step holds: Level (0 / 1 / 2), Layer (1 / 2), permission ID, SLA days.
- The admin can select any permission and any department. No position check.
- `GET /approval-routes/{id}` returns the steps and, for each layer, the users who hold the permission in the department of that Level (WO-T16 logic).
- Open: a new table or new columns on `approval_route_users` (`05` section 7 item 2).

Acceptance:
- Given a route with Layer 1 = permission X, when PO has 2 users with X, then the route detail lists both users for Layer 1.

### WO-T04: Save draft and update draft
`POST /work-order/draft`, `POST /work-order/draft/{id}` (multipart form)
- Save Draft:
  - Status = Draft, Level 0, Layer 0.
  - Takes a real WO number (the number index is unique).
  - Saves the requestor PICs and the selected approvers. The approvers are not active in a draft.
  - Files in the same call: max 5 for each WO, 10 MB each, PDF / DOC / DOCX / XLS / XLSX / JPG / PNG.
  - Writes a "created" history row.
- Update Draft:
  - Only the creator (else 403). Only a Draft (else 400). Not found = 404.
  - Replaces every field, the PICs and the approvers. The WO number does not change.
- A draft shows only to its creator, only in Outgoing.

Acceptance:
- Given a draft of user A, when user B updates it, then the result is 403.

Test result:
- Status: **Pass** (all cases give the expected result).
- User: phi.wo.po.pic (creator), phi.wo.po.senior (not the creator). Both are Production Operations users from `mock_auth_sessions` on dev.
- Date: 25 Nov 2026. Local WebApi (`feat/work-order-draft`) on the dev DB, after `seed_work_order_config.sql`. Quartz kept in RAM for the run (local change, not staged).
- Cases:

**save draft**: user `phi.wo.po.pic`, HTTP 200

```bash
curl -X POST "{{base_url}}/api/v1/work-order/draft" -H "Authorization: Bearer <token of phi.wo.po.pic>" -F title=WO\ curl\ test\ T04 -F description=Scope\ of\ works\ -\ curl\ test -F urgency_level=important -F request_to=osf -F category=well_test -F field_id=8248bb0c-a37c-423c-9ce6-36c592f79906 -F start_date=01-12-2026 -F end_date=15-12-2026 -F budget_type=\[\"abo_routine\"\] -F wbs=\[\"101\"\] -F pic_ids=\[\"0b000000-0000-0000-0000-000000000601\"\]
```

```json
{
    "data": {
        "id": "e0fcfec9-6c8e-4e2e-9b64-2704363738c3",
        "wo_number": "0001/WO/PO/2026",
        "status": "draft",
        "current_level": 0,
        "current_layer": 0,
        "created_date": "25-11-2026",
        "attachment_count": 0
    },
    "process_time": "1432.12ms",
    "status": "success",
    "code": "00",
    "message": "Save work order draft succeed"
}
```

**update draft (owner)**: user `phi.wo.po.pic`, HTTP 200

```bash
curl -X POST "{{base_url}}/api/v1/work-order/draft/e0fcfec9-6c8e-4e2e-9b64-2704363738c3" -H "Authorization: Bearer <token of phi.wo.po.pic>" -F title=WO\ curl\ test\ T04\ \(updated\) -F description=Scope\ of\ works\ -\ curl\ test -F urgency_level=important -F request_to=osf -F category=well_test -F field_id=8248bb0c-a37c-423c-9ce6-36c592f79906 -F start_date=01-12-2026 -F end_date=15-12-2026 -F budget_type=\[\"abo_routine\"\] -F wbs=\[\"101\"\] -F pic_ids=\[\"0b000000-0000-0000-0000-000000000601\"\]
```

```json
{
    "data": {
        "id": "e0fcfec9-6c8e-4e2e-9b64-2704363738c3",
        "wo_number": "0001/WO/PO/2026",
        "status": "draft",
        "current_level": 0,
        "current_layer": 0,
        "created_date": "25-11-2026",
        "attachment_count": 0
    },
    "process_time": "1077.75ms",
    "status": "success",
    "code": "00",
    "message": "Update work order draft succeed"
}
```

**update draft (not the creator, 403)**: user `phi.wo.po.senior`, HTTP 403

```bash
curl -X POST "{{base_url}}/api/v1/work-order/draft/e0fcfec9-6c8e-4e2e-9b64-2704363738c3" -H "Authorization: Bearer <token of phi.wo.po.senior>" -F title=x -F description=Scope\ of\ works\ -\ curl\ test -F urgency_level=important -F request_to=osf -F category=well_test -F field_id=8248bb0c-a37c-423c-9ce6-36c592f79906 -F start_date=01-12-2026 -F end_date=15-12-2026 -F budget_type=\[\"abo_routine\"\] -F wbs=\[\"101\"\] -F pic_ids=\[\"0b000000-0000-0000-0000-000000000601\"\]
```

```json
{
    "error_data": {
        "title": "Failed",
        "description": "Only the creator can change this work order draft",
        "icon": "https://storage.googleapis.com/phi-dev-bucket/assets/failed-icon.png",
        "primary_text": "OK",
        "secondary_text": "",
        "primary_link": "",
        "secondary_link": "",
        "dismissed_link": ""
    },
    "process_time": "166.20ms",
    "status": "failed",
    "code": "01",
    "message": "Only the creator can change this work order draft"
}
```

**update draft (not found, 404)**: user `phi.wo.po.pic`, HTTP 404

```bash
curl -X POST "{{base_url}}/api/v1/work-order/draft/00000000-0000-0000-0000-000000000001" -H "Authorization: Bearer <token of phi.wo.po.pic>" -F title=x -F description=Scope\ of\ works\ -\ curl\ test -F urgency_level=important -F request_to=osf -F category=well_test -F field_id=8248bb0c-a37c-423c-9ce6-36c592f79906 -F start_date=01-12-2026 -F end_date=15-12-2026 -F budget_type=\[\"abo_routine\"\] -F wbs=\[\"101\"\] -F pic_ids=\[\"0b000000-0000-0000-0000-000000000601\"\]
```

```json
{
    "error_data": {
        "title": "Failed",
        "description": "Work order not found",
        "icon": "https://storage.googleapis.com/phi-dev-bucket/assets/failed-icon.png",
        "primary_text": "OK",
        "secondary_text": "",
        "primary_link": "",
        "secondary_link": "",
        "dismissed_link": ""
    },
    "process_time": "178.97ms",
    "status": "failed",
    "code": "01",
    "message": "Work order not found"
}
```

**update a submitted WO (400)**: user `phi.wo.po.pic`, HTTP 400

```bash
curl -X POST "{{base_url}}/api/v1/work-order/draft/e0fcfec9-6c8e-4e2e-9b64-2704363738c3" -H "Authorization: Bearer <token of phi.wo.po.pic>" -F title=x -F description=Scope\ of\ works\ -\ curl\ test -F urgency_level=important -F request_to=osf -F category=well_test -F field_id=8248bb0c-a37c-423c-9ce6-36c592f79906 -F start_date=01-12-2026 -F end_date=15-12-2026 -F budget_type=\[\"abo_routine\"\] -F wbs=\[\"101\"\] -F pic_ids=\[\"0b000000-0000-0000-0000-000000000601\"\]
```

```json
{
    "error_data": {
        "title": "Failed",
        "description": "Only a draft can be changed; this work order is waiting_approval",
        "icon": "https://storage.googleapis.com/phi-dev-bucket/assets/failed-icon.png",
        "primary_text": "OK",
        "secondary_text": "",
        "primary_link": "",
        "secondary_link": "",
        "dismissed_link": ""
    },
    "process_time": "135.71ms",
    "status": "failed",
    "code": "01",
    "message": "Only a draft can be changed; this work order is waiting_approval"
}
```


### WO-T05: Create (submit) WO
`POST /work-order/{working_area}` (multipart form, with `id` of a draft or without it)
- Required: title, description, urgency level, Request To, field (in the working area of the path), start date, end date (end ≥ start).
- `request_to` stores the FE code. The code maps to a `users.department` value through config.
- `schedule_kind` = project for OSF and Projects, else simple. The user does not send it.
- **No approval logic (decision 25 Nov).** Create does not read `approvers` or `approval_route_id`, does not copy approver rows, and does not skip approval for any category.
- Result: status = Waiting Approval, Level 0, Layer 1. The approval tickets (WO-T10 and later) handle the next steps.
- A submitted draft keeps the approver rows that Save Draft stored. Create does not change them.
- Writes a "submitted" history row with a snapshot.
- **Changed by PR #1548 (TD20, TD34):** Create now copies the Level 0 flow and opens `Work Order Level 0`; no flow = 400; the route must be an active `wo_approve_level_0` route of the requestor department. Still no skip for any category.

**PR #1545 review (AgieAja, 25 Nov), all checked 26 Nov against `4c0a5580`: valid, to fix in #1545** (WO-T04 / WO-T05 upload and form code; #1548 has the same code):
1. [High] `UploadAsync` sends the client `Content-Type` to the bucket. Store `application/octet-stream` (as `ContractDocumentsService` and #1547); keep the client type only in `file_type`.
2. [High] The `UploadStreamAsync` result is dropped; it catches every error and returns `UploadStatus = false`, so a failed upload still saves an attachment row. Check the result and throw.
3. [Medium] Files stay in MinIO when anything fails between the upload and `SaveAsync` (number 422 / 400, flow 400, failed 3rd file, cancel), in Save Draft, Update Draft and Create. Upload last, inside one try with the save; remove the uploaded files on any error.
4. [Medium] No `RequestSizeLimit` on the 3 form endpoints (Kestrel default ~28.6 MB < 5 × 10 MB), and `ReadFormAsync` runs outside `RunAsync` (413 / bad multipart not in `ApiResponse`). Same fix as #1547 `WorkOrderAttachmentsEndpoint`. Also check the proxy `client_max_body_size`.
5. [Medium] The Swagger text of `CreateWorkOrder` says "unless the category is in categories_without_approval" and "approved at Level 1 when no approval". Both are wrong: no category skip (25 Nov), result always `waiting_approval` · L0. Answer to the reviewer's question: the flow is required (TD20, in #1548), with no category skip. Fix the text in #1545 and #1548; `03` #8 fixed 26 Nov.

**Fixed 26 Nov, staged on `feat/work-order-draft` (not committed):** 1 bucket gets `application/octet-stream`, `file_type` keeps the client type (max 100); 2 a failed upload = 400; 3 new `UploadAndSaveAsync`: upload runs last (after the checks and the number), in one try with the save, and any failure removes the files already uploaded; 4 `RequestSizeLimit` 5 × 10 MB + 1 MB on Save Draft / Update Draft / Create, `ReadFormAsync` inside `RunAsync`, 413 → 400 "A work order takes at most 5 files of 10 MB each", a broken body → 400; 5 Create Swagger text fixed. Build OK, all WO tests pass (3 new); full suite fails only on the 4 known tests. **#1548 still has the old code:** merge `feat/work-order-draft` into it after the #1545 commit (Modify also reads the form outside `RunAsync`).
- **Later (TD20, with WO-T10):** Submit uses the chosen approval route: copy the steps to `work_order_approvers` and open the Level 0 `approval_processes` row (Layer 1). The code above stays until then.

Acceptance:
- Given any category (also one in `work_order.categories_without_approval`), when the user submits, then the status is Waiting Approval at Level 0 / Layer 1 and no approver rows are made.
- Given a missing title, when the user submits, then the result is 400 and no WO is saved.

Code (25 Nov, `feat/work-order-draft`, staged): `WorkOrderFormService.SubmitAsync` / `Promote`. Unit tests pass (29 WO tests).

Test result:
- Status: **Pass** (all cases give the expected result).
- User: phi.wo.po.pic. Both are Production Operations users from `mock_auth_sessions` on dev.
- Date: 25 Nov 2026. Local WebApi (`feat/work-order-draft`) on the dev DB, after `seed_work_order_config.sql`. Quartz kept in RAM for the run (local change, not staged).
- Cases:

**create from draft**: user `phi.wo.po.pic`, HTTP 200

```bash
curl -X POST "{{base_url}}/api/v1/work-order/phss" -H "Authorization: Bearer <token of phi.wo.po.pic>" -F id=e0fcfec9-6c8e-4e2e-9b64-2704363738c3 -F title=WO\ curl\ test\ T05\ \(from\ draft\) -F description=Scope\ of\ works\ -\ curl\ test -F urgency_level=important -F request_to=osf -F category=well_test -F field_id=8248bb0c-a37c-423c-9ce6-36c592f79906 -F start_date=01-12-2026 -F end_date=15-12-2026 -F budget_type=\[\"abo_routine\"\] -F wbs=\[\"101\"\] -F pic_ids=\[\"0b000000-0000-0000-0000-000000000601\"\]
```

```json
{
    "data": {
        "id": "e0fcfec9-6c8e-4e2e-9b64-2704363738c3",
        "wo_number": "0001/WO/PO/2026",
        "status": "waiting_approval",
        "current_level": 0,
        "current_layer": 1,
        "created_date": "25-11-2026",
        "attachment_count": 0
    },
    "process_time": "953.50ms",
    "status": "success",
    "code": "00",
    "message": "Create work order succeed"
}
```

**create new, category without approval**: user `phi.wo.po.pic`, HTTP 200

```bash
curl -X POST "{{base_url}}/api/v1/work-order/phss" -H "Authorization: Bearer <token of phi.wo.po.pic>" -F title=WO\ curl\ test\ T05\ \(choke\) -F description=Scope -F urgency_level=important -F request_to=osf -F category=choke_adjustment -F field_id=8248bb0c-a37c-423c-9ce6-36c592f79906 -F start_date=01-12-2026 -F end_date=15-12-2026
```

```json
{
    "data": {
        "id": "1eb03a01-670d-495a-ae4e-82fc6ab6723d",
        "wo_number": "0002/WO/PO/2026",
        "status": "waiting_approval",
        "current_level": 0,
        "current_layer": 1,
        "created_date": "25-11-2026",
        "attachment_count": 0
    },
    "process_time": "887.58ms",
    "status": "success",
    "code": "00",
    "message": "Create work order succeed"
}
```

**create without title (400)**: user `phi.wo.po.pic`, HTTP 400

```bash
curl -X POST "{{base_url}}/api/v1/work-order/phss" -H "Authorization: Bearer <token of phi.wo.po.pic>" -F description=Scope\ of\ works\ -\ curl\ test -F urgency_level=important -F request_to=osf -F category=well_test -F field_id=8248bb0c-a37c-423c-9ce6-36c592f79906 -F start_date=01-12-2026 -F end_date=15-12-2026 -F budget_type=\[\"abo_routine\"\] -F wbs=\[\"101\"\] -F pic_ids=\[\"0b000000-0000-0000-0000-000000000601\"\]
```

```json
{
    "error_data": {
        "title": "Failed",
        "description": "Required to submit: title",
        "icon": "https://storage.googleapis.com/phi-dev-bucket/assets/failed-icon.png",
        "primary_text": "OK",
        "secondary_text": "",
        "primary_link": "",
        "secondary_link": "",
        "dismissed_link": ""
    },
    "process_time": "452.44ms",
    "status": "failed",
    "code": "01",
    "message": "Required to submit: title"
}
```

**create, field not in working area (400)**: user `phi.wo.po.pic`, HTTP 400

```bash
curl -X POST "{{base_url}}/api/v1/work-order/pep" -H "Authorization: Bearer <token of phi.wo.po.pic>" -F title=x -F description=Scope\ of\ works\ -\ curl\ test -F urgency_level=important -F request_to=osf -F category=well_test -F field_id=8248bb0c-a37c-423c-9ce6-36c592f79906 -F start_date=01-12-2026 -F end_date=15-12-2026 -F budget_type=\[\"abo_routine\"\] -F wbs=\[\"101\"\] -F pic_ids=\[\"0b000000-0000-0000-0000-000000000601\"\]
```

```json
{
    "error_data": {
        "title": "Failed",
        "description": "field_id '8248bb0c-a37c-423c-9ce6-36c592f79906' is not in working area pep",
        "icon": "https://storage.googleapis.com/phi-dev-bucket/assets/failed-icon.png",
        "primary_text": "OK",
        "secondary_text": "",
        "primary_link": "",
        "secondary_link": "",
        "dismissed_link": ""
    },
    "process_time": "700.88ms",
    "status": "failed",
    "code": "01",
    "message": "field_id '8248bb0c-a37c-423c-9ce6-36c592f79906' is not in working area pep"
}
```

**Run 2: Create scenarios (25 Nov 2026, user request "add curl test to create wo")**

- Status: **Pass, 1 case differs** (B4). 39 calls: 33 Create cases + 6 setup / counter calls.
- Users: `phi.wo.po.pic` (creator), `phi.wo.po.senior` (not the creator, C1).
- Env: local WebApi (`feat/work-order-draft`) on the dev DB. Quartz in RAM by a local change, reverted after the run. Files go to dev MinIO.
- Scenarios: `06-Test-Cases-and-Users.md` section 1.2. Error responses below show only status, code and message; `error_data.description` = `message`.
- DB check after the run: every 200 WO is `waiting_approval`, Level 0 / Layer 1, `submitted_at` set, one `submitted` history row (plus `created` when it came from a draft). No approver rows except A2 (note 1). PO counter = 15. A1 / A4: `schedule_kind` project for osf, simple for po. A11 stored all optional values (wbs `["101","102"]`, abo_routine, rkap, area, location, function, type_service, the 6 numbers), 2 PIC rows. A9 = 2 and A10 = 5 attachment rows.
- Notes:
  1. A2: the draft saved 2 approver rows (Level 0, Layer 1 and 2). Create keeps them. This matches the code, but the decision is open.
  2. B4: `start_date=2026-12-01` was accepted (stored 2026-12-01). The shared `ActionPlanCommon.ParseDate` also takes `yyyy-MM-dd` and `MM-dd-yyyy`; the error text says DD-MM-YYYY. Not changed; needs a decision. Test row 0014/WO/PO/2026.
  3. D1: the 422 text says "already used by another action plan" (shared `WorkOrderNumberUsedException`), also for a WO number.
- Test rows left on dev (keep): 0004–0015/WO/PO/2026, all `waiting_approval`.

| # | Case | User | HTTP | Result |
|---|---|---|---|---|
| A1 | new WO on phss, request_to osf | `phi.wo.po.pic` | 200 | Pass |
| A2a | save draft with approvers (setup) | `phi.wo.po.pic` | 200 | Pass |
| A2b | next number before create (counter check) | `phi.wo.po.pic` | 200 | Pass |
| A2c | create from the draft | `phi.wo.po.pic` | 200 | Pass |
| A2d | next number after create (counter not moved) | `phi.wo.po.pic` | 200 | Pass |
| A4 | request_to po (simple schedule) | `phi.wo.po.pic` | 200 | Pass |
| A5 | category without approval | `phi.wo.po.pic` | 200 | Pass |
| A6 | zone9 with a PEP field | `phi.wo.po.pic` | 200 | Pass |
| A7 | pep with a PEP field | `phi.wo.po.pic` | 200 | Pass |
| A8a | next number (setup) | `phi.wo.po.pic` | 200 | Pass |
| A8b | wo_number = the next number | `phi.wo.po.pic` | 200 | Pass |
| A9 | two files | `phi.wo.po.pic` | 200 | Pass |
| A10a | draft with 2 files (setup) | `phi.wo.po.pic` | 200 | Pass |
| A10b | create from the draft with 3 new files (5 in total) | `phi.wo.po.pic` | 200 | Pass |
| A11 | all optional fields | `phi.wo.po.pic` | 200 | Pass |
| B1 | missing description | `phi.wo.po.pic` | 400 | Pass |
| B2 | only title (all others missing) | `phi.wo.po.pic` | 400 | Pass |
| B3 | end_date before start_date | `phi.wo.po.pic` | 400 | Pass |
| B4 | date not DD-MM-YYYY | `phi.wo.po.pic` | 200 | Differs |
| B5 | request_to not in config | `phi.wo.po.pic` | 400 | Pass |
| B6 | budget_type not in list | `phi.wo.po.pic` | 400 | Pass |
| B7 | title longer than 255 | `phi.wo.po.pic` | 400 | Pass |
| B8a | unknown field_id | `phi.wo.po.pic` | 400 | Pass |
| B8b | unknown rkap_id | `phi.wo.po.pic` | 400 | Pass |
| B9 | unknown user in pic_ids | `phi.wo.po.pic` | 400 | Pass |
| B10 | PHSS field on pep | `phi.wo.po.pic` | 400 | Pass |
| B11 | working_area abc | `phi.wo.po.pic` | 400 | Pass |
| B12 | six files | `phi.wo.po.pic` | 400 | Pass |
| B13a | exe file | `phi.wo.po.pic` | 400 | Pass |
| B13b | empty file | `phi.wo.po.pic` | 400 | Pass |
| B14 | wo_number wrong department | `phi.wo.po.pic` | 400 | Pass |
| B15 | wo_number ahead of the next number | `phi.wo.po.pic` | 400 | Pass |
| B18 | JSON body, not multipart | `phi.wo.po.pic` | 400 | Pass |
| C0 | save draft (setup) | `phi.wo.po.pic` | 200 | Pass |
| C1 | create from another user's draft | `phi.wo.po.senior` | 403 | Pass |
| C2 | create with unknown id | `phi.wo.po.pic` | 404 | Pass |
| C3a | create from the draft (first time) | `phi.wo.po.pic` | 200 | Pass |
| C3b | create from the same draft again | `phi.wo.po.pic` | 400 | Pass |
| D1 | wo_number already used | `phi.wo.po.pic` | 422 | Pass |

Cases:

**A1 new WO on phss, request_to osf**: user `phi.wo.po.pic`, HTTP 200

```bash
curl -X POST "{{base_url}}/api/v1/work-order/phss" -H "Authorization: Bearer <token of phi.wo.po.pic>" -F title=CT\ A1\ new\ osf -F description=Scope\ of\ works\ -\ create\ test -F urgency_level=important -F category=well_test -F start_date=01-12-2026 -F end_date=15-12-2026 -F request_to=osf -F field_id=8248bb0c-a37c-423c-9ce6-36c592f79906
```

```json
{
  "data": {
    "id": "55c04cc5-d92a-4472-9772-19227b8c16f1",
    "wo_number": "0004/WO/PO/2026",
    "status": "waiting_approval",
    "current_level": 0,
    "current_layer": 1,
    "created_date": "25-11-2026",
    "attachment_count": 0
  },
  "status": "success",
  "code": "00",
  "message": "Create work order succeed"
}
```

**A2a save draft with approvers (setup)**: user `phi.wo.po.pic`, HTTP 200

```bash
curl -X POST "{{base_url}}/api/v1/work-order/draft" -H "Authorization: Bearer <token of phi.wo.po.pic>" -F title=CT\ A2\ draft -F description=Scope\ of\ works\ -\ create\ test -F urgency_level=important -F category=well_test -F start_date=01-12-2026 -F end_date=15-12-2026 -F request_to=osf -F field_id=8248bb0c-a37c-423c-9ce6-36c592f79906 -F approvers=\[\{\"level\":1,\"sla_days\":2,\"user_id\":\[\"0b000000-0000-0000-0000-000000000602\"\]\},\{\"level\":2,\"sla_days\":2,\"user_id\":\[\"0b000000-0000-0000-0000-000000000604\"\]\}\]
```

```json
{
  "data": {
    "id": "e24e74e5-2933-4527-b7a3-4f8aa28dbfd5",
    "wo_number": "0005/WO/PO/2026",
    "status": "draft",
    "current_level": 0,
    "current_layer": 0,
    "created_date": "25-11-2026",
    "attachment_count": 0
  },
  "status": "success",
  "code": "00",
  "message": "Save work order draft succeed"
}
```

**A2b next number before create (counter check)**: user `phi.wo.po.pic`, HTTP 200

```bash
curl -X GET "{{base_url}}/api/v1/work-order/next-number" -H "Authorization: Bearer <token of phi.wo.po.pic>"
```

```json
{
  "data": {
    "sequence_number": "0006",
    "wo_number": "0006/WO/PO/2026",
    "department": "Production Operations"
  },
  "status": "success",
  "code": "00",
  "message": "Get next work order number succeed"
}
```

**A2c create from the draft**: user `phi.wo.po.pic`, HTTP 200

```bash
curl -X POST "{{base_url}}/api/v1/work-order/phss" -H "Authorization: Bearer <token of phi.wo.po.pic>" -F id=e24e74e5-2933-4527-b7a3-4f8aa28dbfd5 -F title=CT\ A2\ from\ draft -F description=Scope\ of\ works\ -\ create\ test -F urgency_level=important -F category=well_test -F start_date=01-12-2026 -F end_date=15-12-2026 -F request_to=osf -F field_id=8248bb0c-a37c-423c-9ce6-36c592f79906
```

```json
{
  "data": {
    "id": "e24e74e5-2933-4527-b7a3-4f8aa28dbfd5",
    "wo_number": "0005/WO/PO/2026",
    "status": "waiting_approval",
    "current_level": 0,
    "current_layer": 1,
    "created_date": "25-11-2026",
    "attachment_count": 0
  },
  "status": "success",
  "code": "00",
  "message": "Create work order succeed"
}
```

**A2d next number after create (counter not moved)**: user `phi.wo.po.pic`, HTTP 200

```bash
curl -X GET "{{base_url}}/api/v1/work-order/next-number" -H "Authorization: Bearer <token of phi.wo.po.pic>"
```

```json
{
  "data": {
    "sequence_number": "0006",
    "wo_number": "0006/WO/PO/2026",
    "department": "Production Operations"
  },
  "status": "success",
  "code": "00",
  "message": "Get next work order number succeed"
}
```

**A4 request_to po (simple schedule)**: user `phi.wo.po.pic`, HTTP 200

```bash
curl -X POST "{{base_url}}/api/v1/work-order/phss" -H "Authorization: Bearer <token of phi.wo.po.pic>" -F title=CT\ A4\ po -F description=Scope\ of\ works\ -\ create\ test -F urgency_level=important -F category=well_test -F start_date=01-12-2026 -F end_date=15-12-2026 -F request_to=po -F field_id=8248bb0c-a37c-423c-9ce6-36c592f79906
```

```json
{
  "data": {
    "id": "79aaef58-59c1-4974-a6ce-31f508e7b186",
    "wo_number": "0006/WO/PO/2026",
    "status": "waiting_approval",
    "current_level": 0,
    "current_layer": 1,
    "created_date": "25-11-2026",
    "attachment_count": 0
  },
  "status": "success",
  "code": "00",
  "message": "Create work order succeed"
}
```

**A5 category without approval**: user `phi.wo.po.pic`, HTTP 200

```bash
curl -X POST "{{base_url}}/api/v1/work-order/phss" -H "Authorization: Bearer <token of phi.wo.po.pic>" -F title=CT\ A5\ choke -F description=Scope\ of\ works\ -\ create\ test -F urgency_level=important -F category=well_test -F start_date=01-12-2026 -F end_date=15-12-2026 -F request_to=osf -F field_id=8248bb0c-a37c-423c-9ce6-36c592f79906 -F category=choke_adjustment
```

```json
{
  "data": {
    "id": "89d2607e-408a-4126-b88f-03be831f2809",
    "wo_number": "0007/WO/PO/2026",
    "status": "waiting_approval",
    "current_level": 0,
    "current_layer": 1,
    "created_date": "25-11-2026",
    "attachment_count": 0
  },
  "status": "success",
  "code": "00",
  "message": "Create work order succeed"
}
```

**A6 zone9 with a PEP field**: user `phi.wo.po.pic`, HTTP 200

```bash
curl -X POST "{{base_url}}/api/v1/work-order/zone9" -H "Authorization: Bearer <token of phi.wo.po.pic>" -F title=CT\ A6\ zone9 -F description=Scope\ of\ works\ -\ create\ test -F urgency_level=important -F category=well_test -F start_date=01-12-2026 -F end_date=15-12-2026 -F request_to=osf -F field_id=a3988f9d-b43a-490c-9d36-22a7ea8083ce
```

```json
{
  "data": {
    "id": "c300756f-3f1d-4a3e-a191-f677f12fb38d",
    "wo_number": "0008/WO/PO/2026",
    "status": "waiting_approval",
    "current_level": 0,
    "current_layer": 1,
    "created_date": "25-11-2026",
    "attachment_count": 0
  },
  "status": "success",
  "code": "00",
  "message": "Create work order succeed"
}
```

**A7 pep with a PEP field**: user `phi.wo.po.pic`, HTTP 200

```bash
curl -X POST "{{base_url}}/api/v1/work-order/pep" -H "Authorization: Bearer <token of phi.wo.po.pic>" -F title=CT\ A7\ pep -F description=Scope\ of\ works\ -\ create\ test -F urgency_level=important -F category=well_test -F start_date=01-12-2026 -F end_date=15-12-2026 -F request_to=osf -F field_id=a3988f9d-b43a-490c-9d36-22a7ea8083ce
```

```json
{
  "data": {
    "id": "35fb46b5-d8e7-41e7-8a99-7afd8bb71185",
    "wo_number": "0009/WO/PO/2026",
    "status": "waiting_approval",
    "current_level": 0,
    "current_layer": 1,
    "created_date": "25-11-2026",
    "attachment_count": 0
  },
  "status": "success",
  "code": "00",
  "message": "Create work order succeed"
}
```

**A8a next number (setup)**: user `phi.wo.po.pic`, HTTP 200

```bash
curl -X GET "{{base_url}}/api/v1/work-order/next-number" -H "Authorization: Bearer <token of phi.wo.po.pic>"
```

```json
{
  "data": {
    "sequence_number": "0010",
    "wo_number": "0010/WO/PO/2026",
    "department": "Production Operations"
  },
  "status": "success",
  "code": "00",
  "message": "Get next work order number succeed"
}
```

**A8b wo_number = the next number**: user `phi.wo.po.pic`, HTTP 200

```bash
curl -X POST "{{base_url}}/api/v1/work-order/phss" -H "Authorization: Bearer <token of phi.wo.po.pic>" -F title=CT\ A8\ own\ number -F wo_number=0010/WO/PO/2026 -F description=Scope\ of\ works\ -\ create\ test -F urgency_level=important -F category=well_test -F start_date=01-12-2026 -F end_date=15-12-2026 -F request_to=osf -F field_id=8248bb0c-a37c-423c-9ce6-36c592f79906
```

```json
{
  "data": {
    "id": "481db909-34d8-4751-ba64-4e95132d500f",
    "wo_number": "0010/WO/PO/2026",
    "status": "waiting_approval",
    "current_level": 0,
    "current_layer": 1,
    "created_date": "25-11-2026",
    "attachment_count": 0
  },
  "status": "success",
  "code": "00",
  "message": "Create work order succeed"
}
```

**A9 two files**: user `phi.wo.po.pic`, HTTP 200

```bash
curl -X POST "{{base_url}}/api/v1/work-order/phss" -H "Authorization: Bearer <token of phi.wo.po.pic>" -F title=CT\ A9\ files -F description=Scope\ of\ works\ -\ create\ test -F urgency_level=important -F category=well_test -F start_date=01-12-2026 -F end_date=15-12-2026 -F request_to=osf -F field_id=8248bb0c-a37c-423c-9ce6-36c592f79906 -F files=@/private/tmp/claude-501/-Users-hafidhidayatullah-Stuffs-Grounds-OceanInovasi-phi-phiDev/fa08d967-8bce-4eb2-ac30-368a7f240259/scratchpad/files/a.pdf -F files=@/private/tmp/claude-501/-Users-hafidhidayatullah-Stuffs-Grounds-OceanInovasi-phi-phiDev/fa08d967-8bce-4eb2-ac30-368a7f240259/scratchpad/files/g.png
```

```json
{
  "data": {
    "id": "88282fd9-991e-4dd4-a8b8-bb72ceed494d",
    "wo_number": "0011/WO/PO/2026",
    "status": "waiting_approval",
    "current_level": 0,
    "current_layer": 1,
    "created_date": "25-11-2026",
    "attachment_count": 2
  },
  "status": "success",
  "code": "00",
  "message": "Create work order succeed"
}
```

**A10a draft with 2 files (setup)**: user `phi.wo.po.pic`, HTTP 200

```bash
curl -X POST "{{base_url}}/api/v1/work-order/draft" -H "Authorization: Bearer <token of phi.wo.po.pic>" -F title=CT\ A10\ draft -F description=Scope\ of\ works\ -\ create\ test -F urgency_level=important -F category=well_test -F start_date=01-12-2026 -F end_date=15-12-2026 -F request_to=osf -F field_id=8248bb0c-a37c-423c-9ce6-36c592f79906 -F files=@/private/tmp/claude-501/-Users-hafidhidayatullah-Stuffs-Grounds-OceanInovasi-phi-phiDev/fa08d967-8bce-4eb2-ac30-368a7f240259/scratchpad/files/a.pdf -F files=@/private/tmp/claude-501/-Users-hafidhidayatullah-Stuffs-Grounds-OceanInovasi-phi-phiDev/fa08d967-8bce-4eb2-ac30-368a7f240259/scratchpad/files/b.pdf
```

```json
{
  "data": {
    "id": "fb6f7c62-5da7-4dcb-bfbd-47116e32155d",
    "wo_number": "0012/WO/PO/2026",
    "status": "draft",
    "current_level": 0,
    "current_layer": 0,
    "created_date": "25-11-2026",
    "attachment_count": 2
  },
  "status": "success",
  "code": "00",
  "message": "Save work order draft succeed"
}
```

**A10b create from the draft with 3 new files (5 in total)**: user `phi.wo.po.pic`, HTTP 200

```bash
curl -X POST "{{base_url}}/api/v1/work-order/phss" -H "Authorization: Bearer <token of phi.wo.po.pic>" -F id=fb6f7c62-5da7-4dcb-bfbd-47116e32155d -F title=CT\ A10\ from\ draft -F description=Scope\ of\ works\ -\ create\ test -F urgency_level=important -F category=well_test -F start_date=01-12-2026 -F end_date=15-12-2026 -F request_to=osf -F field_id=8248bb0c-a37c-423c-9ce6-36c592f79906 -F files=@/private/tmp/claude-501/-Users-hafidhidayatullah-Stuffs-Grounds-OceanInovasi-phi-phiDev/fa08d967-8bce-4eb2-ac30-368a7f240259/scratchpad/files/c.pdf -F files=@/private/tmp/claude-501/-Users-hafidhidayatullah-Stuffs-Grounds-OceanInovasi-phi-phiDev/fa08d967-8bce-4eb2-ac30-368a7f240259/scratchpad/files/d.pdf -F files=@/private/tmp/claude-501/-Users-hafidhidayatullah-Stuffs-Grounds-OceanInovasi-phi-phiDev/fa08d967-8bce-4eb2-ac30-368a7f240259/scratchpad/files/e.pdf
```

```json
{
  "data": {
    "id": "fb6f7c62-5da7-4dcb-bfbd-47116e32155d",
    "wo_number": "0012/WO/PO/2026",
    "status": "waiting_approval",
    "current_level": 0,
    "current_layer": 1,
    "created_date": "25-11-2026",
    "attachment_count": 5
  },
  "status": "success",
  "code": "00",
  "message": "Create work order succeed"
}
```

**A11 all optional fields**: user `phi.wo.po.pic`, HTTP 200

```bash
curl -X POST "{{base_url}}/api/v1/work-order/phss" -H "Authorization: Bearer <token of phi.wo.po.pic>" -F title=CT\ A11\ optional -F description=Scope\ of\ works\ -\ create\ test -F urgency_level=important -F category=well_test -F start_date=01-12-2026 -F end_date=15-12-2026 -F request_to=osf -F field_id=8248bb0c-a37c-423c-9ce6-36c592f79906 -F wbs=\[\"101\",\"102\"\] -F budget_type=\[\"abo_routine\"\] -F rkap_id=7e6608da-d068-43d7-a0e5-03bd6299f51f -F area_id=79cbb997-1b75-4b82-8288-056890bd7a93 -F location=Well\ pad\ 12 -F pic_ids=\[\"0b000000-0000-0000-0000-000000000601\",\"0b000000-0000-0000-0000-000000000602\"\] -F function=production -F type_service=routine -F production_gain_gas=1.5 -F production_gain_oil=20 -F loss_avoidance_gas=0.5 -F loss_avoidance_oil=3 -F lpo_potential_gas=0.2 -F lpo_potential_oil=1
```

```json
{
  "data": {
    "id": "c1aed93a-2031-458f-88ef-35892aacc75e",
    "wo_number": "0013/WO/PO/2026",
    "status": "waiting_approval",
    "current_level": 0,
    "current_layer": 1,
    "created_date": "25-11-2026",
    "attachment_count": 0
  },
  "status": "success",
  "code": "00",
  "message": "Create work order succeed"
}
```

**B1 missing description**: user `phi.wo.po.pic`, HTTP 400

```bash
curl -X POST "{{base_url}}/api/v1/work-order/phss" -H "Authorization: Bearer <token of phi.wo.po.pic>" -F title=x -F urgency_level=important -F request_to=osf -F field_id=8248bb0c-a37c-423c-9ce6-36c592f79906 -F start_date=01-12-2026 -F end_date=15-12-2026
```

```json
{"status": "failed", "code": "01", "message": "Required to submit: description"}
```

**B2 only title (all others missing)**: user `phi.wo.po.pic`, HTTP 400

```bash
curl -X POST "{{base_url}}/api/v1/work-order/phss" -H "Authorization: Bearer <token of phi.wo.po.pic>" -F title=x
```

```json
{"status": "failed", "code": "01", "message": "Required to submit: description, urgency_level, request_to, field_id, start_date, end_date"}
```

**B3 end_date before start_date**: user `phi.wo.po.pic`, HTTP 400

```bash
curl -X POST "{{base_url}}/api/v1/work-order/phss" -H "Authorization: Bearer <token of phi.wo.po.pic>" -F title=x -F description=d -F urgency_level=important -F request_to=osf -F field_id=8248bb0c-a37c-423c-9ce6-36c592f79906 -F start_date=15-12-2026 -F end_date=01-12-2026
```

```json
{"status": "failed", "code": "01", "message": "end_date must be on or after start_date"}
```

**B4 date not DD-MM-YYYY**: user `phi.wo.po.pic`, HTTP 200

```bash
curl -X POST "{{base_url}}/api/v1/work-order/phss" -H "Authorization: Bearer <token of phi.wo.po.pic>" -F title=x -F description=d -F urgency_level=important -F request_to=osf -F field_id=8248bb0c-a37c-423c-9ce6-36c592f79906 -F start_date=2026-12-01 -F end_date=15-12-2026
```

```json
{
  "data": {
    "id": "a9346658-e807-49b6-96ab-05d9f720344b",
    "wo_number": "0014/WO/PO/2026",
    "status": "waiting_approval",
    "current_level": 0,
    "current_layer": 1,
    "created_date": "25-11-2026",
    "attachment_count": 0
  },
  "status": "success",
  "code": "00",
  "message": "Create work order succeed"
}
```

**B5 request_to not in config**: user `phi.wo.po.pic`, HTTP 400

```bash
curl -X POST "{{base_url}}/api/v1/work-order/phss" -H "Authorization: Bearer <token of phi.wo.po.pic>" -F title=x -F description=Scope\ of\ works\ -\ create\ test -F urgency_level=important -F category=well_test -F start_date=01-12-2026 -F end_date=15-12-2026 -F request_to=xyz -F field_id=8248bb0c-a37c-423c-9ce6-36c592f79906
```

```json
{"status": "failed", "code": "01", "message": "request_to 'xyz' is not a Request To code of work_order.request_to"}
```

**B6 budget_type not in list**: user `phi.wo.po.pic`, HTTP 400

```bash
curl -X POST "{{base_url}}/api/v1/work-order/phss" -H "Authorization: Bearer <token of phi.wo.po.pic>" -F title=x -F description=Scope\ of\ works\ -\ create\ test -F urgency_level=important -F category=well_test -F start_date=01-12-2026 -F end_date=15-12-2026 -F request_to=osf -F field_id=8248bb0c-a37c-423c-9ce6-36c592f79906 -F budget_type=\[\"other\"\]
```

```json
{"status": "failed", "code": "01", "message": "budget_type must be one of abibd, abinbd, abo_routine, abo_non_routine"}
```

**B7 title longer than 255**: user `phi.wo.po.pic`, HTTP 400

```bash
curl -X POST "{{base_url}}/api/v1/work-order/phss" -H "Authorization: Bearer <token of phi.wo.po.pic>" -F title=TTTTTTTTTTTTTTTTTTTTTTTTTTTTTTTTTTTTTTTTTTTTTTTTTTTTTTTTTTTTTTTTTTTTTTTTTTTTTTTTTTTTTTTTTTTTTTTTTTTTTTTTTTTTTTTTTTTTTTTTTTTTTTTTTTTTTTTTTTTTTTTTTTTTTTTTTTTTTTTTTTTTTTTTTTTTTTTTTTTTTTTTTTTTTTTTTTTTTTTTTTTTTTTTTTTTTTTTTTTTTTTTTTTTTTTTTTTTTTTTTTTTTTTTTTTTTTTT -F description=Scope\ of\ works\ -\ create\ test -F urgency_level=important -F category=well_test -F start_date=01-12-2026 -F end_date=15-12-2026 -F request_to=osf -F field_id=8248bb0c-a37c-423c-9ce6-36c592f79906
```

```json
{"status": "failed", "code": "01", "message": "title must be at most 255 characters"}
```

**B8a unknown field_id**: user `phi.wo.po.pic`, HTTP 400

```bash
curl -X POST "{{base_url}}/api/v1/work-order/phss" -H "Authorization: Bearer <token of phi.wo.po.pic>" -F title=x -F description=Scope\ of\ works\ -\ create\ test -F urgency_level=important -F category=well_test -F start_date=01-12-2026 -F end_date=15-12-2026 -F request_to=osf -F field_id=00000000-0000-0000-0000-0000000000f1
```

```json
{"status": "failed", "code": "01", "message": "field_id '00000000-0000-0000-0000-0000000000f1' was not found"}
```

**B8b unknown rkap_id**: user `phi.wo.po.pic`, HTTP 400

```bash
curl -X POST "{{base_url}}/api/v1/work-order/phss" -H "Authorization: Bearer <token of phi.wo.po.pic>" -F title=x -F description=Scope\ of\ works\ -\ create\ test -F urgency_level=important -F category=well_test -F start_date=01-12-2026 -F end_date=15-12-2026 -F request_to=osf -F field_id=8248bb0c-a37c-423c-9ce6-36c592f79906 -F rkap_id=00000000-0000-0000-0000-0000000000f2
```

```json
{"status": "failed", "code": "01", "message": "rkap_id '00000000-0000-0000-0000-0000000000f2' was not found"}
```

**B9 unknown user in pic_ids**: user `phi.wo.po.pic`, HTTP 400

```bash
curl -X POST "{{base_url}}/api/v1/work-order/phss" -H "Authorization: Bearer <token of phi.wo.po.pic>" -F title=x -F description=Scope\ of\ works\ -\ create\ test -F urgency_level=important -F category=well_test -F start_date=01-12-2026 -F end_date=15-12-2026 -F request_to=osf -F field_id=8248bb0c-a37c-423c-9ce6-36c592f79906 -F pic_ids=\[\"00000000-0000-0000-0000-0000000000f3\"\]
```

```json
{"status": "failed", "code": "01", "message": "pic_ids not found: 00000000-0000-0000-0000-0000000000f3"}
```

**B10 PHSS field on pep**: user `phi.wo.po.pic`, HTTP 400

```bash
curl -X POST "{{base_url}}/api/v1/work-order/pep" -H "Authorization: Bearer <token of phi.wo.po.pic>" -F title=x -F description=Scope\ of\ works\ -\ create\ test -F urgency_level=important -F category=well_test -F start_date=01-12-2026 -F end_date=15-12-2026 -F request_to=osf -F field_id=8248bb0c-a37c-423c-9ce6-36c592f79906
```

```json
{"status": "failed", "code": "01", "message": "field_id '8248bb0c-a37c-423c-9ce6-36c592f79906' is not in working area pep"}
```

**B11 working_area abc**: user `phi.wo.po.pic`, HTTP 400

```bash
curl -X POST "{{base_url}}/api/v1/work-order/abc" -H "Authorization: Bearer <token of phi.wo.po.pic>" -F title=x -F description=Scope\ of\ works\ -\ create\ test -F urgency_level=important -F category=well_test -F start_date=01-12-2026 -F end_date=15-12-2026 -F request_to=osf -F field_id=8248bb0c-a37c-423c-9ce6-36c592f79906
```

```json
{"status": "failed", "code": "01", "message": "Invalid working area, must be 'zone9', 'phss' or 'pep'"}
```

**B12 six files**: user `phi.wo.po.pic`, HTTP 400

```bash
curl -X POST "{{base_url}}/api/v1/work-order/phss" -H "Authorization: Bearer <token of phi.wo.po.pic>" -F title=x -F description=Scope\ of\ works\ -\ create\ test -F urgency_level=important -F category=well_test -F start_date=01-12-2026 -F end_date=15-12-2026 -F request_to=osf -F field_id=8248bb0c-a37c-423c-9ce6-36c592f79906 -F files=@/private/tmp/claude-501/-Users-hafidhidayatullah-Stuffs-Grounds-OceanInovasi-phi-phiDev/fa08d967-8bce-4eb2-ac30-368a7f240259/scratchpad/files/a.pdf -F files=@/private/tmp/claude-501/-Users-hafidhidayatullah-Stuffs-Grounds-OceanInovasi-phi-phiDev/fa08d967-8bce-4eb2-ac30-368a7f240259/scratchpad/files/b.pdf -F files=@/private/tmp/claude-501/-Users-hafidhidayatullah-Stuffs-Grounds-OceanInovasi-phi-phiDev/fa08d967-8bce-4eb2-ac30-368a7f240259/scratchpad/files/c.pdf -F files=@/private/tmp/claude-501/-Users-hafidhidayatullah-Stuffs-Grounds-OceanInovasi-phi-phiDev/fa08d967-8bce-4eb2-ac30-368a7f240259/scratchpad/files/d.pdf -F files=@/private/tmp/claude-501/-Users-hafidhidayatullah-Stuffs-Grounds-OceanInovasi-phi-phiDev/fa08d967-8bce-4eb2-ac30-368a7f240259/scratchpad/files/e.pdf -F files=@/private/tmp/claude-501/-Users-hafidhidayatullah-Stuffs-Grounds-OceanInovasi-phi-phiDev/fa08d967-8bce-4eb2-ac30-368a7f240259/scratchpad/files/f.pdf
```

```json
{"status": "failed", "code": "01", "message": "A work order takes at most 5 files (0 already attached)"}
```

**B13a exe file**: user `phi.wo.po.pic`, HTTP 400

```bash
curl -X POST "{{base_url}}/api/v1/work-order/phss" -H "Authorization: Bearer <token of phi.wo.po.pic>" -F title=x -F description=Scope\ of\ works\ -\ create\ test -F urgency_level=important -F category=well_test -F start_date=01-12-2026 -F end_date=15-12-2026 -F request_to=osf -F field_id=8248bb0c-a37c-423c-9ce6-36c592f79906 -F files=@/private/tmp/claude-501/-Users-hafidhidayatullah-Stuffs-Grounds-OceanInovasi-phi-phiDev/fa08d967-8bce-4eb2-ac30-368a7f240259/scratchpad/files/bad.exe
```

```json
{"status": "failed", "code": "01", "message": "File 'bad.exe': only PDF, DOC, DOCX, XLS, XLSX, JPG and PNG are accepted"}
```

**B13b empty file**: user `phi.wo.po.pic`, HTTP 400

```bash
curl -X POST "{{base_url}}/api/v1/work-order/phss" -H "Authorization: Bearer <token of phi.wo.po.pic>" -F title=x -F description=Scope\ of\ works\ -\ create\ test -F urgency_level=important -F category=well_test -F start_date=01-12-2026 -F end_date=15-12-2026 -F request_to=osf -F field_id=8248bb0c-a37c-423c-9ce6-36c592f79906 -F files=@/private/tmp/claude-501/-Users-hafidhidayatullah-Stuffs-Grounds-OceanInovasi-phi-phiDev/fa08d967-8bce-4eb2-ac30-368a7f240259/scratchpad/files/empty.pdf
```

```json
{"status": "failed", "code": "01", "message": "File 'empty.pdf' must be larger than 0 and at most 10 MB"}
```

**B14 wo_number wrong department**: user `phi.wo.po.pic`, HTTP 400

```bash
curl -X POST "{{base_url}}/api/v1/work-order/phss" -H "Authorization: Bearer <token of phi.wo.po.pic>" -F title=x -F wo_number=0099/WO/OSF/2026 -F description=Scope\ of\ works\ -\ create\ test -F urgency_level=important -F category=well_test -F start_date=01-12-2026 -F end_date=15-12-2026 -F request_to=osf -F field_id=8248bb0c-a37c-423c-9ce6-36c592f79906
```

```json
{"status": "failed", "code": "01", "message": "wo_number must be NNNN/WO/PO/2026"}
```

**B15 wo_number ahead of the next number**: user `phi.wo.po.pic`, HTTP 400

```bash
curl -X POST "{{base_url}}/api/v1/work-order/phss" -H "Authorization: Bearer <token of phi.wo.po.pic>" -F title=x -F wo_number=0999/WO/PO/2026 -F description=Scope\ of\ works\ -\ create\ test -F urgency_level=important -F category=well_test -F start_date=01-12-2026 -F end_date=15-12-2026 -F request_to=osf -F field_id=8248bb0c-a37c-423c-9ce6-36c592f79906
```

```json
{"status": "failed", "code": "01", "message": "wo_number 0999/WO/PO/2026 is ahead of the next work order number 0015/WO/PO/2026"}
```

**B18 JSON body, not multipart**: user `phi.wo.po.pic`, HTTP 400

```bash
curl -X POST "{{base_url}}/api/v1/work-order/phss" -H "Authorization: Bearer <token of phi.wo.po.pic>" -H Content-Type:\ application/json -d \{\"title\":\"x\"\}
```

```json
{"status": "failed", "code": "01", "message": "The body must be multipart/form-data"}
```

**C0 save draft (setup)**: user `phi.wo.po.pic`, HTTP 200

```bash
curl -X POST "{{base_url}}/api/v1/work-order/draft" -H "Authorization: Bearer <token of phi.wo.po.pic>" -F title=CT\ C\ draft -F description=Scope\ of\ works\ -\ create\ test -F urgency_level=important -F category=well_test -F start_date=01-12-2026 -F end_date=15-12-2026 -F request_to=osf -F field_id=8248bb0c-a37c-423c-9ce6-36c592f79906
```

```json
{
  "data": {
    "id": "0359da97-91f2-409e-b710-6748b60f7dc5",
    "wo_number": "0015/WO/PO/2026",
    "status": "draft",
    "current_level": 0,
    "current_layer": 0,
    "created_date": "25-11-2026",
    "attachment_count": 0
  },
  "status": "success",
  "code": "00",
  "message": "Save work order draft succeed"
}
```

**C1 create from another user's draft**: user `phi.wo.po.senior`, HTTP 403

```bash
curl -X POST "{{base_url}}/api/v1/work-order/phss" -H "Authorization: Bearer <token of phi.wo.po.senior>" -F id=0359da97-91f2-409e-b710-6748b60f7dc5 -F title=x -F description=Scope\ of\ works\ -\ create\ test -F urgency_level=important -F category=well_test -F start_date=01-12-2026 -F end_date=15-12-2026 -F request_to=osf -F field_id=8248bb0c-a37c-423c-9ce6-36c592f79906
```

```json
{"status": "failed", "code": "01", "message": "Only the creator can change this work order draft"}
```

**C2 create with unknown id**: user `phi.wo.po.pic`, HTTP 404

```bash
curl -X POST "{{base_url}}/api/v1/work-order/phss" -H "Authorization: Bearer <token of phi.wo.po.pic>" -F id=00000000-0000-0000-0000-0000000000f4 -F title=x -F description=Scope\ of\ works\ -\ create\ test -F urgency_level=important -F category=well_test -F start_date=01-12-2026 -F end_date=15-12-2026 -F request_to=osf -F field_id=8248bb0c-a37c-423c-9ce6-36c592f79906
```

```json
{"status": "failed", "code": "01", "message": "Work order not found"}
```

**C3a create from the draft (first time)**: user `phi.wo.po.pic`, HTTP 200

```bash
curl -X POST "{{base_url}}/api/v1/work-order/phss" -H "Authorization: Bearer <token of phi.wo.po.pic>" -F id=0359da97-91f2-409e-b710-6748b60f7dc5 -F title=CT\ C\ from\ draft -F description=Scope\ of\ works\ -\ create\ test -F urgency_level=important -F category=well_test -F start_date=01-12-2026 -F end_date=15-12-2026 -F request_to=osf -F field_id=8248bb0c-a37c-423c-9ce6-36c592f79906
```

```json
{
  "data": {
    "id": "0359da97-91f2-409e-b710-6748b60f7dc5",
    "wo_number": "0015/WO/PO/2026",
    "status": "waiting_approval",
    "current_level": 0,
    "current_layer": 1,
    "created_date": "25-11-2026",
    "attachment_count": 0
  },
  "status": "success",
  "code": "00",
  "message": "Create work order succeed"
}
```

**C3b create from the same draft again**: user `phi.wo.po.pic`, HTTP 400

```bash
curl -X POST "{{base_url}}/api/v1/work-order/phss" -H "Authorization: Bearer <token of phi.wo.po.pic>" -F id=0359da97-91f2-409e-b710-6748b60f7dc5 -F title=x -F description=Scope\ of\ works\ -\ create\ test -F urgency_level=important -F category=well_test -F start_date=01-12-2026 -F end_date=15-12-2026 -F request_to=osf -F field_id=8248bb0c-a37c-423c-9ce6-36c592f79906
```

```json
{"status": "failed", "code": "01", "message": "Only a draft can be changed; this work order is waiting_approval"}
```

**D1 wo_number already used**: user `phi.wo.po.pic`, HTTP 422

```bash
curl -X POST "{{base_url}}/api/v1/work-order/phss" -H "Authorization: Bearer <token of phi.wo.po.pic>" -F title=x -F wo_number=0001/WO/PO/2026 -F description=Scope\ of\ works\ -\ create\ test -F urgency_level=important -F category=well_test -F start_date=01-12-2026 -F end_date=15-12-2026 -F request_to=osf -F field_id=8248bb0c-a37c-423c-9ce6-36c592f79906
```

```json
{"status": "failed", "code": "01", "message": "wo_number 0001/WO/PO/2026 is already used by another action plan, please get the next work order number again"}
```


### WO-T06: Delete draft
`POST /work-order/{id}/delete`
- Soft delete.
- Only the creator (403). Only a Draft (400). Not found = 404.
- The WO number is not given back (a gap in the sequence is OK).
- Writes a "deleted" history row.

Code (25 Nov, staged): `WorkOrderFormService.DeleteDraftAsync`, history action `deleted`. A second delete gives 404.

Test result:
- Status: **Pass** (all cases give the expected result).
- User: phi.wo.po.pic (creator), phi.wo.po.senior (not the creator). Both are Production Operations users from `mock_auth_sessions` on dev.
- Date: 25 Nov 2026. Local WebApi (`feat/work-order-draft`) on the dev DB, after `seed_work_order_config.sql`. Quartz kept in RAM for the run (local change, not staged).
- Cases:

**save draft to delete**: user `phi.wo.po.pic`, HTTP 200

```bash
curl -X POST "{{base_url}}/api/v1/work-order/draft" -H "Authorization: Bearer <token of phi.wo.po.pic>" -F title=WO\ curl\ test\ T06 -F description=Scope\ of\ works\ -\ curl\ test -F urgency_level=important -F request_to=osf -F category=well_test -F field_id=8248bb0c-a37c-423c-9ce6-36c592f79906 -F start_date=01-12-2026 -F end_date=15-12-2026 -F budget_type=\[\"abo_routine\"\] -F wbs=\[\"101\"\] -F pic_ids=\[\"0b000000-0000-0000-0000-000000000601\"\]
```

```json
{
    "data": {
        "id": "ddf4b884-8d0e-4eea-9b92-9463a2cea4f4",
        "wo_number": "0003/WO/PO/2026",
        "status": "draft",
        "current_level": 0,
        "current_layer": 0,
        "created_date": "25-11-2026",
        "attachment_count": 0
    },
    "process_time": "3483.98ms",
    "status": "success",
    "code": "00",
    "message": "Save work order draft succeed"
}
```

**delete (not the creator, 403)**: user `phi.wo.po.senior`, HTTP 403

```bash
curl -X POST "{{base_url}}/api/v1/work-order/ddf4b884-8d0e-4eea-9b92-9463a2cea4f4/delete" -H "Authorization: Bearer <token of phi.wo.po.senior>"
```

```json
{
    "error_data": {
        "title": "Failed",
        "description": "Only the creator can change this work order draft",
        "icon": "https://storage.googleapis.com/phi-dev-bucket/assets/failed-icon.png",
        "primary_text": "OK",
        "secondary_text": "",
        "primary_link": "",
        "secondary_link": "",
        "dismissed_link": ""
    },
    "process_time": "1723.74ms",
    "status": "failed",
    "code": "01",
    "message": "Only the creator can change this work order draft"
}
```

**delete (owner)**: user `phi.wo.po.pic`, HTTP 200

```bash
curl -X POST "{{base_url}}/api/v1/work-order/ddf4b884-8d0e-4eea-9b92-9463a2cea4f4/delete" -H "Authorization: Bearer <token of phi.wo.po.pic>"
```

```json
{
    "data": {
        "id": "ddf4b884-8d0e-4eea-9b92-9463a2cea4f4",
        "wo_number": "0003/WO/PO/2026",
        "status": "draft",
        "current_level": 0,
        "current_layer": 0,
        "created_date": "25-11-2026",
        "attachment_count": 0
    },
    "process_time": "1071.24ms",
    "status": "success",
    "code": "00",
    "message": "Delete work order draft succeed"
}
```

**delete again (404)**: user `phi.wo.po.pic`, HTTP 404

```bash
curl -X POST "{{base_url}}/api/v1/work-order/ddf4b884-8d0e-4eea-9b92-9463a2cea4f4/delete" -H "Authorization: Bearer <token of phi.wo.po.pic>"
```

```json
{
    "error_data": {
        "title": "Failed",
        "description": "Work order not found",
        "icon": "https://storage.googleapis.com/phi-dev-bucket/assets/failed-icon.png",
        "primary_text": "OK",
        "secondary_text": "",
        "primary_link": "",
        "secondary_link": "",
        "dismissed_link": ""
    },
    "process_time": "555.77ms",
    "status": "failed",
    "code": "01",
    "message": "Work order not found"
}
```

**delete a submitted WO (400)**: user `phi.wo.po.pic`, HTTP 400

```bash
curl -X POST "{{base_url}}/api/v1/work-order/e0fcfec9-6c8e-4e2e-9b64-2704363738c3/delete" -H "Authorization: Bearer <token of phi.wo.po.pic>"
```

```json
{
    "error_data": {
        "title": "Failed",
        "description": "Only a draft can be changed; this work order is waiting_approval",
        "icon": "https://storage.googleapis.com/phi-dev-bucket/assets/failed-icon.png",
        "primary_text": "OK",
        "secondary_text": "",
        "primary_link": "",
        "secondary_link": "",
        "dismissed_link": ""
    },
    "process_time": "547.83ms",
    "status": "failed",
    "code": "01",
    "message": "Only a draft can be changed; this work order is waiting_approval"
}
```


### WO-T07: WO details and allowed actions
`GET /work-order/{id}`
- Return the header, the PICs, the attachments, the current Level / Layer, and the copied steps.
- Return the list of actions that this user can do now. Use the WO state only (status, Level / Layer, user in the copied approvers):
  - Level 0 Layer 1 / 2: Approve, Modify, Reject.
  - Level 1 / 2 with no approval flow: Approve, Set Approval Flow.
  - Level 1 / 2 with an approval flow: Approve, Modify, Reject (Reject hidden when `no_reject` = true).
  - Level 1 Approved: Transfer, Disposition. Level 2 Approved: Disposition only.
  - Modification Review / Rejection Review: the decision buttons, for the Manager of that step.
  - **26 Nov (PR #1548 review):** `create_project` in `project_preparation`, `project_approval` and `on_going` (one WO can have many projects), only for a disposition PIC of the WO or a user of the department of the WO's current Level. `no_reject` stays in the response but is always false.

### WO-T08: Approval history and modification comparison
`GET /work-order/{id}/histories`
- Return each cycle: Received Date, Action Date, Duration, Remarks, actor.
- Return the Modification Comparison: the before and after value of each changed field.

### WO-T09: Attachments: list, add and delete
`POST /work-order/{id}/attachments`, `POST /work-order/{id}/attachments/{attachmentId}/delete`
- Max 5 files for each WO, 10 MB each, PDF / DOC / DOCX / XLS / XLSX / JPG / PNG.
- Delete = soft delete.
- Open: who can add or delete, and in which status (only the creator in Draft is the proposal).

**Get Work Order Attachments (Notion #7, added 27 Nov):** `GET /work-order/{working_area}/{id}/attachments`
- Built: PR #1547 (`c8746cab`, merged 26 Nov) and PR #1558 (`26823010`, merged 27 Nov; route with `working_area`). Code: `WebApi/Services/WorkOrders/WorkOrderAttachmentsEndpoint.cs` (`GetWorkOrderAttachments`), `WorkOrderAttachmentsService.ListAsync`.
- Bruno: `Work Order/Get Work Order Attachments.yml` (branch `feat/work-order` of `phi-phantom-collections`), 3 live examples.
- Used by: the Attachment tab of the WO details (`04` section 5).

Business logic:
1. `working_area` must be `phss`, `pep` or `zone9`. Other value = 400 "Invalid working area". Only the value is checked. The WO is not filtered by the working area.
2. The `R3ComponentFilter` runs first (auth on the group).
3. The caller must see the WO (`IWorkOrdersService.IsVisibleAsync`, the same rule as the details). Not visible = 404 "Work order not found".
4. The WO must exist and not be deleted (`deleted_at` null). Else 404 "Work order not found".
5. The list = the `work_order_attachments` rows of the WO with `deleted_at` null, sorted by `created_at` (oldest first). Deleted files do not show.
6. No permission check (TD39). Every user who sees the WO gets the list. The FE decides which buttons show.
7. No history row. The call does not change data.

Response item:

| Field | Value |
|---|---|
| `id` | attachment id (lowercase GUID) |
| `file_name` | the original file name |
| `file_url` | `{bucket}/{object}` in MinIO (public-read bucket) |
| `file_size` | bytes |
| `description` | text; `""` when empty (never null) |
| `created_by` | `{ id, full_name }` of the uploader (`full_name` null when the user row is missing) |
| `created_at` | `dd-MM-yyyy HH:mm:ss` |
| `updated_at` | `dd-MM-yyyy HH:mm:ss`; = `created_at` when never edited |

Responses: 200 `data` = list (empty list when the WO has no files), message "Get work order attachments succeed". 400 wrong `working_area`. 404 WO missing, deleted or not visible.

Test: `06` A3 (1 item), A11 (2 items, other user). Live curl 27 Nov on dev (`phi.wo.po.pic`): 1 file, 5 files, 404.

Acceptance:
- Given a WO with 5 live files and 1 deleted file, when a user who sees the WO calls the list, then the result is 200 with the 5 live files, oldest first.
- Given an unknown WO id, when a user calls the list, then the result is 404 "Work order not found".

### WO-T10: Approve and bulk approve
`POST /work-order/{id}/approve` { remarks }, `POST /work-order/approve/bulk` { ids[] }
- The user must be in the copied approvers of the current step.
- Level 0: Layer 1 → Layer 2. Layer 2 → Level 1, Waiting Approval.
- Level 1 / 2: the Senior approves. Status = Approved. This works without an approval flow.
- Bulk: approve each WO that passes the checks. Return the failed ids with the reason.
- Approval process (TD18): use the shared tables like the Action Plan: `approval_processes` (`reference_id` = WO id, flow `Work Order`), `approval_logs` (`initiate` / `approve` / `reject`), `approval_process_levels` (SLA per layer). The route must come from the approval route list rule (category `work_order`, my department). Details: `03` section 2.5.

Acceptance:
- Given a WO at Level 0 Layer 1, when a user not in the step approves, then the result is 403 and nothing changes.

**Built 25 Nov (PHI-2996, branch `feat/work-order-approval-l0` on `feat/work-order-draft`, staged; 45 WO unit tests pass; curl pass, see WO-T12):**
- Create now does TD20: it copies the flow (`approvers[]` wins, else `approval_route_id`, else the steps the draft saved) to `work_order_approvers` (Level 0, stage 1) and opens `approval_processes` `Work Order Level 0` (`latest_approval_level` = first layer), an `initiate` log and the Layer 1 timer. No flow = 400. A route must be category `work_order`. This replaces the WO-T05 "no approval logic" rule.
- `POST /work-order/{id}/approve` { remarks? ≤ 500 }: caller in the copied approvers of the current step (Level 0, current layer, newest stage), else 403. Layer 1 → Layer 2; last layer → Level 1 Layer 1, `waiting_approval`, process `approved`. Each step: close the open timer (`approved`), `approve` log, `approved` history row (Level 0, that layer, notes = remarks), open the next timer.
- 400: not `waiting_approval`, not Level 0 (Level 1 / 2 are later), no active Level 0 process (WOs made before this change).
- Not built: bulk approve, Level 1 / 2 approve, notifications, my-approval list (WO-T23).

### WO-T11: Modify
`POST /work-order/{id}/modify` { changed fields, remarks }
- Level 0 (TD23, as Jira): Layer 1 modifies → status Modification Review at Level 0 Layer 2 (the change is a proposal). Layer 2 can also modify by itself (Self Modify: change applied and approved).
- Level 1 / 2: needs the approval flow of that Level first. Save the change as a proposal (history snapshot). Status = Modification Review (Manager of that department).

### WO-T12: Reject
`POST /work-order/{id}/reject` { remarks }
- Remarks are required, max 500 characters.
- **28 Nov (TD45, replaces TD43):** a final reject by the Level 0 Manager (Layer 2 or later; direct, or Reject in `rejection_review`) gives `rejected` at Level 0 **Layer 0** (returned, `WorkOrderReturned.Is`), not `draft`. The creator gets detail `actions` `edit`, `submit`; update draft and Create with `id` accept it (same WO number, a new cycle at Level 0 Layer 1); its files can change; Delete draft is refused. It stays visible to the department and the approvers and counts as Rejected WO. Every other `rejected` WO (Level 1 / 2, one-layer Level 0) is final: no actions; update / submit / file changes = 400. Tests: `RejectionConfirm_ByTheLevel0Manager_RejectedAndReturnedToTheRequestor`, `Reject_ByTheLevel0Manager_Returned_ThenEditAndResubmitSameNumber`, `Level1Reject_ManagerConfirms_Rejected`, `WorkOrderAttachmentTests.FinalRejectedWorkOrder_Rejected` / `ReturnedWorkOrder_CanAdd` (117 WO tests pass, 28 Nov). PR #1562.
- **27 Nov (TD41):** no reject route. By the approver of the current step (Level 0: Layer 1 or 2; Level 1 / 2: the Layer 1 Senior of the flow). When the Level has a next layer (the Manager): `rejection_review` at that layer; the Senior's timer closes `rejected`, the Manager's timer opens; history `reject_requested`; banner `rejected`; N11 to the Manager. No next layer (the Manager rejects): `rejected` at once, Level process `rejected`, N6 / N12. Code: `WorkOrderApprovalService.Reject.cs`. Tests: `Reject_BySenior_GoesToTheManagerOfTheLevel_NotFinal`, `Reject_ByTheManager_IsFinalAtOnce`, `Reject_Rules`, `Level1Reject_ManagerConfirms_Rejected`. The rest of this section is history.
- Level 0: goes through the approval route category `wo_reject_level_0` (TD21): open a reject process with its users; after its last level → Rejected; a "no" → back to the Level 0 approval. Open: route members, one route for each department?
- ~~Level 1 / 2: needs the approval flow first, and `no_reject` must be false. Status = Rejection Review (Manager of that department).~~
- **26 Nov (TD34), built in PR #1548 (`872e64e8`):** every Level works like Level 0. Level 1 / 2: the Layer 1 Senior of the flow asks (the flow is required); the round runs on the `wo_reject_level_1` / `_2` route of that Level's department (target / transfer); process `Work Order Reject Level N`; all route levels confirm → `rejected` (final); one cancel → back to `waiting_approval` at the layer that asked. No route (or no active user) → 400, and the details page hides Reject.

**Built 25 Nov (PHI-2997, same branch, staged; tested, results below). Decision taken without an answer from the user, to confirm:** the ticket title "Reject by Lv 0 Layer 2" is read as: only the Level 0 **Layer 2 Manager** (an approver of that step) can reject, and the reject is **final**. This does **not** use the TD21 reject route (`wo_reject_level_0`).

> **26 Nov, user: keep TD21.** The reading above is refused. The Level 0 reject must go through the `wo_reject_level_0` route: Reject → `rejection_review` · L0 + a `Work Order Reject Level 0` process; the last reject level confirms → `rejected`; a refusal → back to `waiting_approval` · L0, same layer (`02` section 8.1a). Who can start the reject: the Level 0 approver of the current step (Layer 1 Senior or Layer 2 Manager, WO-2.3). Rework this before the PR. The confirm / refuse step is WO-T14.

**Reworked 26 Nov (staged on `feat/work-order-approval-l0`, on top of `5a2ae8a4`; not built, tests not run):**
- `POST /work-order/{id}/reject` { remarks (required, ≤ 500) }: by a copied approver of the current Level 0 step (Layer 1 **or** 2). Finds the active `wo_reject_level_0` route with `department_id` = the WO `requestor_department` (none, or no active user → 400). Copies its users to `work_order_approvers` as a new stage (Level 0, layer = route level, `sla_hours` from the route template or the global default). Opens `approval_processes` "Work Order Reject Level 0" (initiate log + level 1 timer). The Level 0 process stays active; its open timer closes `rejected` and gets a `reject` log. WO → `rejection_review`, Level 0, `current_layer` = first reject level. History `reject_requested` (layer = the asking layer, TD25).
- `POST /work-order/{id}/rejection/decision` { decision: confirm | cancel, remarks? }: by a user of the current reject level (newest stage), else 403. Only `rejection_review` at Level 0, else 400. **27 Nov (TD42): removed; the Manager uses Approve (`POST /work-order/{id}/approve` or bulk #3) / Reject (#13).**
  - confirm: next reject level (history `reject_confirmed`), or after the last one → `rejected`, reject process `approved`, Level 0 process `rejected`, history `rejected`.
  - cancel: reject process `rejected`; the Level 0 approvers are copied again as a new stage; WO → `waiting_approval` at the layer that asked (from `reject_requested`); its timer opens again; history `reject_refused`.
- Code: `WorkOrderApprovalService.Reject.cs` (new, partial class). Tests: `Reject_ByLayer1_OpensTheRejectRound_NotFinal`, `RejectionConfirm_ByEveryRejectLevel_RejectsTheWorkOrder`, `RejectionCancel_GoesBackToTheLayerThatAsked_WithAFreshCopyOfItsApprovers`, `Reject_Rules` (replace the two old Layer 2 tests).
- Curl rows J1 / J4 above show the old behavior; run them again after the build.
- Before the test on dev: make a `wo_reject_level_0` route for Production Operations (Data Config). The route `department_id` must be the same text as `work_orders.requestor_department`.
- Not built: notifications (N6 / N12), Level 1 / 2 reject (WO-T12 Level 1, WO-T14 target Managers).
- `POST /work-order/{id}/reject` { remarks (required, ≤ 500) } → `rejected`, Level 0 process `rejected`, timer closed `rejected`, `reject` log, `rejected` history row.
- Layer 1 reject → 400 ("only the Layer 2 Manager can reject"). Not an approver of the step → 403.

Test result (PHI-2996 + PHI-2997, curl, 25 Nov 2026):

- Status: **Pass** (21 calls, all expected). Unit tests: 45 WO tests pass.
- Users: `phi.wo.po.pic` (creator), `phi.wo.po.senior` (Layer 1), `phi.wo.po.manager` (Layer 2). Production Operations, from `mock_auth_sessions`.
- Env: local WebApi (`feat/work-order-approval-l0`) on the dev DB; Quartz in RAM by a local change, reverted after.
- Setup on dev (kept): approval route "WO PO Level 0 (curl test 25 Nov)", category `work_order` (**change it to `wo_approve_level_0`**, TD34), department Production Operations, Layer 1 = senior (2 days), Layer 2 = manager (1 day).
- DB check: 0016 (route) Level 0 Layer 1 → Layer 2 → Level 1 Layer 1, process `approved`, logs initiate / approve "OK from Senior" / approve "OK from Manager", timers 2 d and 1 d closed `approved`, history submitted / approved@0.1 / approved@0.2. 0017 (approvers[]) → `rejected`, process `rejected`, reject log "Out of budget this year", Layer 2 timer `rejected`. 0018 (from draft) got the draft steps; C1 / C2 saved no WO.
- Found and fixed after the run: C5 (draft, no flow in the request) cleared the draft route, so the Layer 1 timer took the global 3 days, not the route 2 days. Create now keeps the draft route; unit test added. Not re-run with curl.
- Test rows on dev (keep): 0016–0018/WO/PO/2026.

| # | Case | User | HTTP | Result |
|---|---|---|---|---|
| S1 | create work_order approval route (setup) | `phi.wo.po.pic` | 200 | Pass |
| C1 | create without a flow (400) | `phi.wo.po.pic` | 400 | Pass |
| C2 | create with a non work_order route (400) | `phi.wo.po.pic` | 400 | Pass |
| C3 | create with the work_order route | `phi.wo.po.pic` | 200 | Pass |
| P1 | approve by a user not on the route (403) | `phi.wo.po.pic` | 403 | Pass |
| P2 | approve by the Layer 2 Manager at Layer 1 (403) | `phi.wo.po.manager` | 403 | Pass |
| P3 | approve, unknown id (404) | `phi.wo.po.senior` | 404 | Pass |
| P4 | approve, remarks over 500 (400) | `phi.wo.po.senior` | 400 | Pass |
| J1 | reject by Layer 1 Senior (400) | `phi.wo.po.senior` | 400 | Pass |
| P5 | Layer 1 Senior approves (to Layer 2) | `phi.wo.po.senior` | 200 | Pass |
| J2 | reject by Layer 2 Manager without remarks (400) | `phi.wo.po.manager` | 400 | Pass |
| P6 | Layer 2 Manager approves (to Level 1) | `phi.wo.po.manager` | 200 | Pass |
| P7 | approve at Level 1 (400, later ticket) | `phi.wo.po.senior` | 400 | Pass |
| C4 | create with approvers[] (Senior L1, Manager L2) | `phi.wo.po.pic` | 200 | Pass |
| P8 | Layer 1 Senior approves (to Layer 2) | `phi.wo.po.senior` | 200 | Pass |
| J3 | reject by a user not on the step (403) | `phi.wo.po.senior` | 403 | Pass |
| J4 | Layer 2 Manager rejects (final) | `phi.wo.po.manager` | 200 | Pass |
| P9 | approve a rejected WO (400) | `phi.wo.po.manager` | 400 | Pass |
| D1 | save draft with the route (setup) | `phi.wo.po.pic` | 200 | Pass |
| C5 | create from the draft, no flow in the request (uses the saved steps) | `phi.wo.po.pic` | 200 | Pass |
| P10 | approve an old WO with no Level 0 process (403: no copied approvers) | `phi.wo.po.senior` | 403 | Pass |

Cases (error responses show status, code and message only):

**S1 create work_order approval route (setup)**: user `phi.wo.po.pic`, HTTP 200

```bash
curl -X POST "{{base_url}}/api/v1/approval-routes" -H "Authorization: Bearer <token of phi.wo.po.pic>" -H Content-Type:\ application/json -d \{\"title\":\"WO\ PO\ Level\ 0\ \(curl\ test\ 25\ Nov\)\",\"description\":\"Work\ Order\ Level\ 0\ test\ route,\ PO\",\"category\":\"work_order\",\"approvers\":\[\{\"level\":1,\"sla_days\":2,\"users\":\[\{\"id\":\"0b000000-0000-0000-0000-000000000602\"\}\]\},\{\"level\":2,\"sla_days\":1,\"users\":\[\{\"id\":\"0b000000-0000-0000-0000-000000000604\"\}\]\}\]\}
```

```json
{"status": "success", "code": "00", "message": "Create approval route succeed"}
```

**C1 create without a flow (400)**: user `phi.wo.po.pic`, HTTP 400

```bash
curl -X POST "{{base_url}}/api/v1/work-order/phss" -H "Authorization: Bearer <token of phi.wo.po.pic>" -F title=AP\ C1\ no\ flow -F description=Scope\ -\ approval\ test -F urgency_level=important -F request_to=osf -F category=well_test -F field_id=8248bb0c-a37c-423c-9ce6-36c592f79906 -F start_date=01-12-2026 -F end_date=15-12-2026
```

```json
{"status": "failed", "code": "01", "message": "approvers or approval_route_id is required: the Level 0 approval flow has no approver"}
```

**C2 create with a non work_order route (400)**: user `phi.wo.po.pic`, HTTP 400

```bash
curl -X POST "{{base_url}}/api/v1/work-order/phss" -H "Authorization: Bearer <token of phi.wo.po.pic>" -F title=AP\ C2\ spk\ route -F approval_route_id=aa39ca0b-bf7e-45c7-aeda-076f4d549e71 -F description=Scope\ -\ approval\ test -F urgency_level=important -F request_to=osf -F category=well_test -F field_id=8248bb0c-a37c-423c-9ce6-36c592f79906 -F start_date=01-12-2026 -F end_date=15-12-2026
```

```json
{"status": "failed", "code": "01", "message": "approval_route_id 'aa39ca0b-bf7e-45c7-aeda-076f4d549e71' was not found, is not active, or is not a work_order route"}
```

**C3 create with the work_order route**: user `phi.wo.po.pic`, HTTP 200

```bash
curl -X POST "{{base_url}}/api/v1/work-order/phss" -H "Authorization: Bearer <token of phi.wo.po.pic>" -F title=AP\ C3\ route -F approval_route_id=fdd227a4-7bdc-4f41-be94-3602614b039d -F description=Scope\ -\ approval\ test -F urgency_level=important -F request_to=osf -F category=well_test -F field_id=8248bb0c-a37c-423c-9ce6-36c592f79906 -F start_date=01-12-2026 -F end_date=15-12-2026
```

```json
{
  "data": {
    "id": "8a7bb428-e2fb-46dc-b6e9-a958ca4524a7",
    "wo_number": "0016/WO/PO/2026",
    "status": "waiting_approval",
    "current_level": 0,
    "current_layer": 1,
    "created_date": "25-11-2026",
    "attachment_count": 0
  },
  "status": "success",
  "code": "00",
  "message": "Create work order succeed"
}
```

**P1 approve by a user not on the route (403)**: user `phi.wo.po.pic`, HTTP 403

```bash
curl -X POST "{{base_url}}/api/v1/work-order/8a7bb428-e2fb-46dc-b6e9-a958ca4524a7/approve" -H "Authorization: Bearer <token of phi.wo.po.pic>" -H Content-Type:\ application/json -d \{\"remarks\":\"x\"\}
```

```json
{"status": "failed", "code": "01", "message": "You are not an approver of the current step of this work order"}
```

**P2 approve by the Layer 2 Manager at Layer 1 (403)**: user `phi.wo.po.manager`, HTTP 403

```bash
curl -X POST "{{base_url}}/api/v1/work-order/8a7bb428-e2fb-46dc-b6e9-a958ca4524a7/approve" -H "Authorization: Bearer <token of phi.wo.po.manager>" -H Content-Type:\ application/json -d \{\}
```

```json
{"status": "failed", "code": "01", "message": "You are not an approver of the current step of this work order"}
```

**P3 approve, unknown id (404)**: user `phi.wo.po.senior`, HTTP 404

```bash
curl -X POST "{{base_url}}/api/v1/work-order/00000000-0000-0000-0000-0000000000a1/approve" -H "Authorization: Bearer <token of phi.wo.po.senior>" -H Content-Type:\ application/json -d \{\}
```

```json
{"status": "failed", "code": "01", "message": "Work order not found"}
```

**P4 approve, remarks over 500 (400)**: user `phi.wo.po.senior`, HTTP 400

```bash
curl -X POST "{{base_url}}/api/v1/work-order/8a7bb428-e2fb-46dc-b6e9-a958ca4524a7/approve" -H "Authorization: Bearer <token of phi.wo.po.senior>" -H Content-Type:\ application/json -d \{"remarks":"<501 x>"\}
```

```json
{"status": "failed", "code": "01", "message": "remarks must be at most 500 characters"}
```

**J1 reject by Layer 1 Senior (400)**: user `phi.wo.po.senior`, HTTP 400

```bash
curl -X POST "{{base_url}}/api/v1/work-order/8a7bb428-e2fb-46dc-b6e9-a958ca4524a7/reject" -H "Authorization: Bearer <token of phi.wo.po.senior>" -H Content-Type:\ application/json -d \{\"remarks\":\"no\ budget\"\}
```

```json
{"status": "failed", "code": "01", "message": "At Level 0 only the Layer 2 Manager can reject; this work order is at Layer 1"}
```

**P5 Layer 1 Senior approves (to Layer 2)**: user `phi.wo.po.senior`, HTTP 200

```bash
curl -X POST "{{base_url}}/api/v1/work-order/8a7bb428-e2fb-46dc-b6e9-a958ca4524a7/approve" -H "Authorization: Bearer <token of phi.wo.po.senior>" -H Content-Type:\ application/json -d \{\"remarks\":\"OK\ from\ Senior\"\}
```

```json
{
  "data": {
    "id": "8a7bb428-e2fb-46dc-b6e9-a958ca4524a7",
    "wo_number": "0016/WO/PO/2026",
    "status": "waiting_approval",
    "current_level": 0,
    "current_layer": 2
  },
  "status": "success",
  "code": "00",
  "message": "Approve work order succeed"
}
```

**J2 reject by Layer 2 Manager without remarks (400)**: user `phi.wo.po.manager`, HTTP 400

```bash
curl -X POST "{{base_url}}/api/v1/work-order/8a7bb428-e2fb-46dc-b6e9-a958ca4524a7/reject" -H "Authorization: Bearer <token of phi.wo.po.manager>" -H Content-Type:\ application/json -d \{\"remarks\":\"\ \ \"\}
```

```json
{"status": "failed", "code": "01", "message": "remarks is required"}
```

**P6 Layer 2 Manager approves (to Level 1)**: user `phi.wo.po.manager`, HTTP 200

```bash
curl -X POST "{{base_url}}/api/v1/work-order/8a7bb428-e2fb-46dc-b6e9-a958ca4524a7/approve" -H "Authorization: Bearer <token of phi.wo.po.manager>" -H Content-Type:\ application/json -d \{\"remarks\":\"OK\ from\ Manager\"\}
```

```json
{
  "data": {
    "id": "8a7bb428-e2fb-46dc-b6e9-a958ca4524a7",
    "wo_number": "0016/WO/PO/2026",
    "status": "waiting_approval",
    "current_level": 1,
    "current_layer": 1
  },
  "status": "success",
  "code": "00",
  "message": "Approve work order succeed"
}
```

**P7 approve at Level 1 (400, later ticket)**: user `phi.wo.po.senior`, HTTP 400

```bash
curl -X POST "{{base_url}}/api/v1/work-order/8a7bb428-e2fb-46dc-b6e9-a958ca4524a7/approve" -H "Authorization: Bearer <token of phi.wo.po.senior>" -H Content-Type:\ application/json -d \{\}
```

```json
{"status": "failed", "code": "01", "message": "This work order is at Level 1; only Level 0 approval is available"}
```

**C4 create with approvers[] (Senior L1, Manager L2)**: user `phi.wo.po.pic`, HTTP 200

```bash
curl -X POST "{{base_url}}/api/v1/work-order/phss" -H "Authorization: Bearer <token of phi.wo.po.pic>" -F title=AP\ C4\ approvers -F approvers=\[\{\"level\":1,\"sla_days\":2,\"user_id\":\[\"0b000000-0000-0000-0000-000000000602\"\]\},\{\"level\":2,\"sla_days\":1,\"user_id\":\[\"0b000000-0000-0000-0000-000000000604\"\]\}\] -F description=Scope\ -\ approval\ test -F urgency_level=important -F request_to=osf -F category=well_test -F field_id=8248bb0c-a37c-423c-9ce6-36c592f79906 -F start_date=01-12-2026 -F end_date=15-12-2026
```

```json
{
  "data": {
    "id": "1f55cb34-e53f-4598-a7be-324c9543f8ab",
    "wo_number": "0017/WO/PO/2026",
    "status": "waiting_approval",
    "current_level": 0,
    "current_layer": 1,
    "created_date": "25-11-2026",
    "attachment_count": 0
  },
  "status": "success",
  "code": "00",
  "message": "Create work order succeed"
}
```

**P8 Layer 1 Senior approves (to Layer 2)**: user `phi.wo.po.senior`, HTTP 200

```bash
curl -X POST "{{base_url}}/api/v1/work-order/1f55cb34-e53f-4598-a7be-324c9543f8ab/approve" -H "Authorization: Bearer <token of phi.wo.po.senior>" -H Content-Type:\ application/json -d \{\}
```

```json
{
  "data": {
    "id": "1f55cb34-e53f-4598-a7be-324c9543f8ab",
    "wo_number": "0017/WO/PO/2026",
    "status": "waiting_approval",
    "current_level": 0,
    "current_layer": 2
  },
  "status": "success",
  "code": "00",
  "message": "Approve work order succeed"
}
```

**J3 reject by a user not on the step (403)**: user `phi.wo.po.senior`, HTTP 403

```bash
curl -X POST "{{base_url}}/api/v1/work-order/1f55cb34-e53f-4598-a7be-324c9543f8ab/reject" -H "Authorization: Bearer <token of phi.wo.po.senior>" -H Content-Type:\ application/json -d \{\"remarks\":\"no\"\}
```

```json
{"status": "failed", "code": "01", "message": "You are not an approver of the current step of this work order"}
```

**J4 Layer 2 Manager rejects (final)**: user `phi.wo.po.manager`, HTTP 200

```bash
curl -X POST "{{base_url}}/api/v1/work-order/1f55cb34-e53f-4598-a7be-324c9543f8ab/reject" -H "Authorization: Bearer <token of phi.wo.po.manager>" -H Content-Type:\ application/json -d \{\"remarks\":\"Out\ of\ budget\ this\ year\"\}
```

```json
{
  "data": {
    "id": "1f55cb34-e53f-4598-a7be-324c9543f8ab",
    "wo_number": "0017/WO/PO/2026",
    "status": "rejected",
    "current_level": 0,
    "current_layer": 2
  },
  "status": "success",
  "code": "00",
  "message": "Reject work order succeed"
}
```

**P9 approve a rejected WO (400)**: user `phi.wo.po.manager`, HTTP 400

```bash
curl -X POST "{{base_url}}/api/v1/work-order/1f55cb34-e53f-4598-a7be-324c9543f8ab/approve" -H "Authorization: Bearer <token of phi.wo.po.manager>" -H Content-Type:\ application/json -d \{\}
```

```json
{"status": "failed", "code": "01", "message": "Only a work order in waiting_approval can be approved or rejected; this work order is rejected"}
```

**D1 save draft with the route (setup)**: user `phi.wo.po.pic`, HTTP 200

```bash
curl -X POST "{{base_url}}/api/v1/work-order/draft" -H "Authorization: Bearer <token of phi.wo.po.pic>" -F title=AP\ D1\ draft -F approval_route_id=fdd227a4-7bdc-4f41-be94-3602614b039d -F description=Scope\ -\ approval\ test -F urgency_level=important -F request_to=osf -F category=well_test -F field_id=8248bb0c-a37c-423c-9ce6-36c592f79906 -F start_date=01-12-2026 -F end_date=15-12-2026
```

```json
{
  "data": {
    "id": "f12b04c7-2761-4017-a507-4ea78828841e",
    "wo_number": "0018/WO/PO/2026",
    "status": "draft",
    "current_level": 0,
    "current_layer": 0,
    "created_date": "25-11-2026",
    "attachment_count": 0
  },
  "status": "success",
  "code": "00",
  "message": "Save work order draft succeed"
}
```

**C5 create from the draft, no flow in the request (uses the saved steps)**: user `phi.wo.po.pic`, HTTP 200

```bash
curl -X POST "{{base_url}}/api/v1/work-order/phss" -H "Authorization: Bearer <token of phi.wo.po.pic>" -F id=f12b04c7-2761-4017-a507-4ea78828841e -F title=AP\ D1\ from\ draft -F description=Scope\ -\ approval\ test -F urgency_level=important -F request_to=osf -F category=well_test -F field_id=8248bb0c-a37c-423c-9ce6-36c592f79906 -F start_date=01-12-2026 -F end_date=15-12-2026
```

```json
{
  "data": {
    "id": "f12b04c7-2761-4017-a507-4ea78828841e",
    "wo_number": "0018/WO/PO/2026",
    "status": "waiting_approval",
    "current_level": 0,
    "current_layer": 1,
    "created_date": "25-11-2026",
    "attachment_count": 0
  },
  "status": "success",
  "code": "00",
  "message": "Create work order succeed"
}
```

**P10 approve an old WO with no Level 0 process (403: no copied approvers)**: user `phi.wo.po.senior`, HTTP 403

```bash
curl -X POST "{{base_url}}/api/v1/work-order/e0fcfec9-6c8e-4e2e-9b64-2704363738c3/approve" -H "Authorization: Bearer <token of phi.wo.po.senior>" -H Content-Type:\ application/json -d \{\}
```

```json
{"status": "failed", "code": "01", "message": "You are not an approver of the current step of this work order"}
```

### WO-T13: Modification decision
- Level 0 (TD23): the Level 0 Layer 2 Manager approves (apply the change, WO goes to Level 1) or rejects (drop the proposal; back to which layer is open, G34).
`POST /work-order/{id}/modification/decision` { decision: approve | reject, remarks } **27 Nov (TD42): removed; the Manager uses Approve (`POST /work-order/{id}/approve` or bulk #3) / Reject (#13).**
- Manager of the target (or assigned) department:
  - Approve → go to the Manager of the requestor department.
  - Reject → drop the proposal. Back to Waiting Approval (Senior).
- Manager of the requestor department:
  - Approve → copy the proposal into the WO. Status = Approved.
  - Reject → drop the proposal. Status = Approved with the old values.

### WO-T14: Rejection decision
`POST /work-order/{id}/rejection/decision` { decision: confirm | cancel, remarks } **27 Nov (TD42): removed; the Manager uses Approve (`POST /work-order/{id}/approve` or bulk #3) / Reject (#13).**
- **27 Nov (TD41):** by the Manager (current layer) of the same Level, else 403; only `rejection_review`, else 400. confirm → `rejected` (final), Level process `rejected`, history `rejected`, N6 / N12. cancel → `waiting_approval` at the layer that asked (from `reject_requested`), its timer opens again, history `reject_refused`, banner `rejection_not_accepted`. Tests: `RejectionConfirm_ByTheManager_RejectsTheWorkOrder`, `RejectionCancel_ByTheManager_BackToTheSenior_RejectionNotAccepted`, `Level1Reject_ManagerCancels_BackToTheSenior`, `Notifications_Reject_ToTheManager_ThenRejectedToEveryone`.
- ~~**26 Nov (TD34), built in PR #1548:** the decision is made by the users of the current level of the Level's reject route (copied as the newest stage of that Level). `confirm` → the next reject level, or after the last one → `rejected`; `cancel` → back to `waiting_approval` at the layer that asked. Same on Level 0, 1 and 2.~~
- ~~Manager of the target (or assigned) department: "Yes, Reject" → the Manager of the requestor department; "No, Cancel" → back to the Senior. Manager of the requestor department: Accept → Rejected; Refuse → back to the Senior with `no_reject` = true.~~ Replaced by the route round (TD34, to confirm). `no_reject` is no longer set by any action; a Transfer still clears it.

### WO-T15: Set Approval Flow (Level 1 / 2)
`POST /work-order/{id}/approval-flow` { approval_route_id }
- Allowed only in Waiting Approval, at Level 1 or Level 2, for a user of the department of that Level.
- Copy the steps of the selected route into `work_order_approvers` for that Level.
- **26 Nov (TD34):** the route must be an active `wo_approve_level_1` (Level 1) / `wo_approve_level_2` (Level 2) route of that Level's department, with at least one Layer 1 user. Or `approvers[]` (wins).
- **26 Nov (G38, user): automatic.** When the WO arrives at Level 1 (Level 0 done) or Level 2 (Transfer), the newest active route of that category + department is copied at once (process `Work Order Level N`, Layer 1 timer, `approval_flow_set`). No route = no flow; this endpoint with an empty body then picks it (400 when there is still no route). Built in `71930aea`.
- After this, the Senior can use Modify and Reject (27 Nov, TD41: Reject needs no route).
- **26 Nov (PR #1548 review): active users only.** A deleted or `inactive` user is never copied into a flow (automatic pick, this endpoint, the Level 0 route, `approvers[]`). A route with no active Layer 1 user counts as no flow, so the department can still approve or set a flow. A Level 0 route with no active Layer 1 user is refused at submit (400).
- Success message: "Set work order approval flow succeed".

### WO-T16: Approvers of a step (users by permission + department)
`GET /work-order/{id}/approvers?level=&layer=`, and `GET /users/by-permission/{permissionId}?department=`
- List the users who hold the permission of the layer, in the department of that Level.
- Add the optional `department` filter to `/users/by-permission`.
- The Retina-only permission list comes from config, not from code.
- Every user in the list can review. No position check.

### WO-T17: Transfer options and Transfer
`GET /work-order/{id}/transfer-options`, `POST /work-order/{id}/transfer` { department, sub_unit, notes? }
- Options: the department list for the target department, and the sub-units (PE / PO / RAM / WO-WS).
- Transfer only at Level 1, only in Approved. Notes are optional.
- Status = Waiting Approval at Level 2. The assigned department then uses Set Approval Flow.
- Level 2 cannot transfer. Only one transfer.
- Open: does Transfer also take a PIC (Figma) (`03` section 5 item 4)?

### WO-T18: Disposition
`POST /work-order/{id}/disposition` { work_type, pic_ids[], notes? }
- Only in Approved (Level 1 or Level 2).
- Work Type rules:
  - ABI/BD: only Projects and PO.
  - ABI/NBD: only OSF.
  - ABO Routine and ABO Non Routine: all departments.
- Status = Project Preparation.

### WO-T19: Project prefill
`GET /work-order/{id}/project-prefill`
- Return the values for the "Create Project" form:
  - description = WO title;
  - project number = WO number;
  - category / class from the project class mapping; **26 Nov: category = `other` for now; `work_type` = `routine` / `non_routine` from the disposition (ABO Routine / ABO Non Routine; ABI = null)**;
  - field, RKAP, WBS, department, schedule type.
- The project is made by the changed project endpoint (WO-T22).
- **26 Nov (PR #1548 review):** allowed in `project_preparation`, `project_approval` and `on_going` (the same as Create Project). Only a disposition PIC of the WO or a user of the department of the WO's current Level; anyone else gets 403.

### WO-T20: WO number format from config
- `WorkOrderNumbers` reads the format from `custom_configurations`, not from code.
- The WO and the Action Plan use the same counter.

### WO-T21: Action Plan link to the WO
`POST /well-surveilence/action-plans/{pep|phss}/submit` accepts `work_order_id`
- The AP takes the WO number. It does not make a new number.
- The AP uses the approval route of the WO.
- Decided 26 Nov (TD32): **one AP per WO**. The link is `work_orders.action_plan_source` + `action_plan_id` only (PR #1523). No `work_order_id` on the AP tables, no new migration.
- `work_order_id` in the AP submit body is optional. When it is set: check that the WO exists and has no other AP (else 400), then write `action_plan_source` / `action_plan_id` on the WO.
- Decided 26 Nov (TD33): Well Surveillance can still make an AP without a WO. Then the AP makes its own WO number, as today (shared counter with the WO). The ~50 dev APs that already have a WO number stay as they are (no clean-up).
- Risk: the AP submit is live on prod. Without `work_order_id` the submit must work as today.
- TD30 (WO detail `action_plan` block, Modify of all AP fields) reads the same link.

**Built 28 Nov** (PR #1562, commit `440e96ce`; built in `.worktrees/wo-t26`):
- `ActionPlanApproval/ActionPlanWorkOrderLink.cs`: `FindAsync` (null when no `work_order_id`; else 400 for: not found, not in the AP working area (`fields.working_area` of the WO field), already has an AP, not the caller's WO, rejected and not returned) and `Link` (writes `action_plan_source` / `action_plan_id`, `updated_at` / `updated_by`).
- `ActionPlanApprovalSubmit.StampAsync(…, linkedWoNumber, …)`: a linked AP takes the WO number, `requires_approval = false`, approved at once with one cycle, path `work_order` (new `ActionPlanApprovalRules.PathWorkOrder`). "Assign to" is not required. The sent `wo_number` is ignored.
- `ActionPlanPhssService` / `ActionPlanPepService.SubmitAsync`: find the WO before the save, link it in the same transaction. `work_order_id` (Guid?) on both submit DTOs.
- Decision TD48 (to confirm): the AP of a WO skips the PO review pool; only the WO creator can link.
- Tests: `ActionPlanApprovalTests.WorkOrderLink.cs` (5): PEP and PHSS link, second AP 400, the 4 refusals, no `work_order_id` unchanged. Build 0 errors; AP + WO tests 412 / 412; full suite 5,995 + 3 known failures.
- Live curl (local WebApi + dev DB): `po.pic` creates `0074/WO/PO/2026` (PHSS field); `po.senior` AP submit = 400 "Only the creator of work order 0074/WO/PO/2026 can add its action plan"; `po.pic` on `/pep/submit` = 400 "… is not in working area pep"; `po.pic` PHSS choke submit = 200 `approved`, `work_order_number` `0074/WO/PO/2026`; second AP = 400 "… already has an action plan". DB: `work_orders.action_plan_source = phss`, `action_plan_id = f9a4ff39-…`, cycle path `work_order`.
- Not in scope: the WO detail `action_plan` block reads the Create form snapshot (simple schedule), not the linked AP (TD30 / F4 own work); the AP WO skip of the project approval (WO-T22).

### WO-T22: Project changes for a WO project
`POST /projects/{projectId}`, `POST /projects/submit`, `POST /projects/approval`, Project Finish
- Accept `work_order_id` and set the origin = work order.
- WBS is optional when `work_order_id` is set.
- An Action Plan WO skips the project approval. The project goes to In Progress.
- Schedule type from the WO department: detailed (Projects, OSF) or simple (others). No `.mpp`.
- Project approved → WO On Going. Project rejected → WO Project Preparation.
- Finish: the WO parameter update is required. All schedules of the WO finished → WO Completed.
- Open: project approvers for a WO project (Q36).
- **26 Nov (PR #1548 review): who can make the project.** `POST /projects` with `work_order_id`: the WO must be in `project_preparation`, `project_approval` or `on_going`, and the caller must be a disposition PIC of the WO or a user of the department of its current Level (department context, else `users.department`). Else 403. Reason: the WO status follows its projects, so a project of another department must not move it.
- **26 Nov (PR #1552, open): notifications of a WO project (TD17, in-app only).**
  - N18 `phantom_iac_wo_project_returned`: an approver returns (revise) the project → the project PICs and the project creator, with the project number and the reason. Not the approver.
  - N19 `phantom_iac_wo_completed`: the WO moves to `completed` → the requestor and the Senior Officer (Layer 1 of Level 0).
  - Both are saved in the same save as the action, so a failed action sends nothing.
  - The project approval request (`ApprovalNotifier`) sends no email when the project has a `work_order_id`; the in-app notification stays.
- **Done 26 Nov (PR #1548, `872e64e8`):** new column `projects.work_type` (`routine` / `non_routine`, nvarchar(20) null, migration `20261125200717_AddProjectWorkType`); new category `other` (like Fasprod: no sub category, no rig); project create / update accept `work_type`, detail and list return it. The migration is not applied on the dev DB yet (7 dev-DB integration tests fail with "Invalid column name 'work_type'" until it runs).

### WO-T23: My approval list: WO steps
`GET /my-approval-list`
- Add the WO steps where the user is a copied approver of the current step.

### WO-T24: Export (all levels)
`GET /work-order/{id}/export?format=` ([PHI-3053](https://digiitphi.atlassian.net/browse/PHI-3053))
- From the PRD: the "Export" button is on Details Work Order on **every level**, for every user who can open the WO. After the user approved, Export is the only button. It is also in the Modification Comparison modal.
- The PRD section "Work Order - All Levels - Export" is empty: no format and no content yet.
- Open (G35): format (PDF as the FE asked in G28, or CSV "Section, Field, Value" as Knowledge Documents WO-9.1), and the content (fields, approval history, attachment list?). Level 2 changes must stay hidden from Level 1 users (G9).

### WO-T25: List: `can_approve` flag for each row (bulk-approve checkbox)
`GET /api/v1/work-order/{working_area}` (list, #2): add `can_approve` (bool) to each item.

**Why (FE request, 28 Nov):** after the Senior bulk-approves, the rows stay in the list with status `waiting_approval` (the WO now waits at the Manager). The Senior can still select them, and a second bulk approve fails for each one. The FE needs a flag to show the checkbox only when this user can approve the WO now. The FE must not copy the rule: the backend gives it.

**Rule (single source of truth):** `can_approve = true` exactly when the detail `actions` of `GET /work-order/{working_area}/{id}` for the same user contains `approve`. Use the same code for both; do not write a second copy of the rule.

The rule today (`WorkOrdersService.Detail.cs`, `ActionsAsync` / `WaitingActions` / `ModificationActionsAsync` / `RejectionActions`; steps = the newest stage of each Level, `NewestStepsAsync`):

| WO state | `approve` when |
|---|---|
| `waiting_approval`, Level 0 | the user is a copied approver of (Level 0, `current_layer`) |
| `waiting_approval`, Level 1 / 2, the Level has no steps (no flow yet) | the user is in the department of the Level (Level 1 = the `request_to` department via the config map; Level 2 = `transferred_to_department`) — this is the `approve` + `set_approval_flow` case |
| `waiting_approval`, Level 1 / 2, with steps | the user is a copied approver of (`current_level`, `current_layer`) **and** `current_layer = 1` |
| `modification_review`, `rejection_review` | the user is a copied approver of (`current_level`, `current_layer`) (the Manager's decision, TD42) |
| any other status (`draft`, `approved`, `rejected`, project statuses, …) | never |

**Build steps:**
1. Base: branch off `feat/PHI-2997-wo-no-decision-endpoints` (PR #1562; the review-state approve of TD42 is there). Name: `feat/PHI-3107-wo-list-can-approve`. Base the PR on `phi-dev` after #1562 merges, or on #1562's branch while it is open.
2. Extract the approve part of the detail rule into one pure static helper (for example `WorkOrderActionRules.CanApprove(WorkOrder wo, IReadOnlyList<WorkOrderApprover> newestSteps, Guid me, bool myLevelDepartment)`). Make `ActionsAsync` use it, so the detail output does not change (the existing detail tests must still pass unchanged).
3. In `WorkOrdersService.GetListAsync` (`WorkOrdersService.cs`), after the page query: select also `CurrentLevel`, `CurrentLayer`, `RequestTo`, `TransferredToDepartment` in the row projection; load the approver rows for the page ids in **one** query (`work_order_approvers` where `work_order_id in page ids`), keep the newest stage per (WO, Level); compute the user's departments once (same as `MyDepartmentsAsync`) and the Request To map once; then set `CanApprove` per row with the helper. No query per row. Page size max is 100.
4. Add to `WorkOrderListItemDto` (`WorkOrderListDto.cs`): `[JsonPropertyName("can_approve")] public bool CanApprove { get; set; }` with a summary that names the rule.
5. Update the endpoint description of the list (`WorkOrdersEndpoint.cs`, `GetList`): "can_approve = the caller can approve this WO now (same rule as detail actions `approve`); the FE shows the bulk-approve checkbox only when true."
6. Keep every method at cognitive complexity ≤ 15 (CLAUDE.md). Extract helpers if `GetListAsync` grows.

**Tests** (in-memory, follow `WorkOrderFormTests` helpers `SubmittedAsync`, `AtLevel1Async`, `List(db, user, dept)`, `Approval(db, user)`):
- Level 0 Layer 1: Senior `true`, Manager `false`, requestor `false`.
- After the Senior approves (Layer 2): Senior `false`, Manager `true` (the FE case).
- After a bulk approve by the Senior of 2 WOs: both rows `false` for the Senior.
- Level 1 without a flow: a user of the target department `true`; a Level 0 user `false`.
- Level 1 with a flow at Layer 1: the target Senior `true`; the target Manager `false`.
- `rejection_review` and `modification_review`: the Manager of the current layer `true`; the Senior `false`.
- `approved`, `rejected`, `draft`: `false` for everyone.
- Consistency test: for a few states, `row.CanApprove == detail.Actions.Contains("approve")` for the same user.

**Done when:**
- `dotnet build` has 0 errors; `dotnet test --filter WorkOrder` all pass (117 before this ticket).
- Live curl on the local WebApi + dev DB (mock tokens from `mock_auth_sessions`, users `phi.wo.po.senior` / `phi.wo.po.manager`): the list before and after a Senior bulk approve shows `can_approve` flip from Senior to Manager. Put the requests and responses (tokens as `<token of user>`) in the PR description.
- Bruno: add `can_approve` to the examples of `Work Order/Get Work Order List.yml` (repo `phi-phantom-collections`, branch `feat/work-order`).
- Docs: this ticket's Status, a row in `01-Decision-Log.md` section 2, and `can_approve` in `04-Endpoint-Figma-Screens.md` (list screen).
- Commit message starts with `[PHI-3107]`. Stage only; commit / push only when the user says so.

**Built 28 Nov (staged, not committed):**
- `Logics/Services/WorkOrders/WorkOrderActionRules.cs` (new): `LevelDepartment`, `InCurrentStep`, `CanApprove`. The detail `ActionsAsync` / `WaitingActions` / `ModificationActionsAsync` / `RejectionActions` gate on `CanApprove`, so the detail output does not change.
- `WorkOrdersService.GetListAsync`: the row projection adds `CurrentLevel`, `CurrentLayer`, `RequestorDepartment`; `ApprovableIdsAsync` loads the approver rows of the page in one query (only for rows in `waiting_approval` / `modification_review` / `rejection_review`), my departments once, the Request To map once.
- `WorkOrderListItemDto.CanApprove` (`can_approve`); list endpoint description updated.
- Tests (`WorkOrderFormTests`): `List_CanApprove_Level0_FollowsTheCurrentLayer`, `List_CanApprove_AfterABulkApprove_OffForTheSenior`, `List_CanApprove_Level1_NoFlow_ThenTheSeniorOfTheFlow`, `List_CanApprove_ReviewStates_TheManagerOfTheCurrentLayer`, `List_CanApprove_ClosedStates_OffForEveryone` (each checks `can_approve == detail actions contains approve`).
- Live curl (local WebApi + dev DB, WO `0066/WO/PO/2026`): before the bulk approve `po.senior` true / `po.manager` false; after `po.senior`'s bulk approve `po.senior` false / `po.manager` true; detail actions agree. The requests and responses for the PR description are in the session scratchpad (`pr_t25_curl.md`).
- Bruno `Get Work Order List.yml`: `can_approve` in every example row (staged).
- Note: TD44 (no flow on arrival) changed the Level 1 no-flow case to the department user who sets the flow; the rule above still holds (approve + set_approval_flow).

**Not in scope:** a per-row `actions` array (possible later, for a bulk reject); hiding rows from the list (the user still sees and tracks the WO); changes to the bulk approve endpoint (its `failed[{ id, reason }]` stays as the safety net for two users at the same time).

---

### WO-T26: FE feedback 28 Nov: no Reject after `rejection_not_accepted`; Set Approval Flow not in the History tab
Bugs from the FE test on dev (28 Nov), checked against the dev DB and PR #1562 head.

**Bug 1: Reject is still offered after the Manager refused a reject.**
- Seen on `0067/WO/PO/2026` (`47835423-afb8-43e4-9766-6db30f6ab2e3`): `reject_requested` (Level 0 Layer 1) → `reject_refused` (Level 0 Layer 2) → `waiting_approval` at the Senior, banner `rejection_not_accepted`. Detail `actions` still has `reject`.
- Expected (FE, and the team doc Lv 1 "Reject - Cancel Reject": the Senior can Modify or Approve): after `rejection_not_accepted`, the actions are `approve`, `modify` only. Same rule on every Level (TD41 "same on every Level").
- Cause (PR #1562 head): `work_orders.no_reject` exists, but no code sets it to `true` (dev shows `0` after `reject_refused`). Only `WorkOrderApprovalService.After.cs` resets it to `false`. `WorkOrdersService.Detail.cs` `WaitingActions` returns `approve, modify, reject` at Level 0 and ignores the flag; Level 1 / 2 read it.

**Bug 2: "Set the approval flow" shows as a step in the History tab.**
- Seen on `0069`, `0070`, `0071/WO/PO/2026`: the History tab lists `approval_flow_set` ("Set the approval flow of Level 1", `WorkOrderHistoryWalker.Describe`, added by `OnOther` → `AddActivity`).
- Expected (FE): setting the flow is not an approval step; leave it out of the History tab. The detail `approval_process` is not affected.

**Not a bug on PR #1562 (dev runs `phi-dev` `5df925d9`, which still picks the Level 1 flow automatically, G38):** on `0069`, `0070`, `0071` the FE saw a full Level 1 table and revision cycle right after Level 0 ended, and `approval_flow_set` in the same second as the last Level 0 step. TD44 on PR #1562 removes the automatic pick: the Level 1 entry is empty, actions `approve, set_approval_flow`, also after a Manager Self Modify (`ToLevel1`). These are fixed when #1562 is merged and deployed; recheck them on dev then.

**Build steps:**
1. Branch off `feat/PHI-2997-wo-no-decision-endpoints` (PR #1562) in a new worktree under `.worktrees/`. The `wo-approval-l0` worktree is used by WO-T25 (`feat/PHI-3107-wo-list-can-approve`); do not switch it.
2. `WorkOrderApprovalService.Reject.cs`: where `reject_refused` is written (the Manager does not approve the reject, back to `waiting_approval` at the Senior), set `wo.NoReject = true`. Every Level.
3. `WorkOrdersService.Detail.cs` `WaitingActions`: at Level 0 return `approve, modify` when `wo.NoReject`, else `approve, modify, reject` (same as Level 1 / 2). Check `WorkOrderActionRules` (WO-T25) still agrees.
4. `RejectAsync`: when `wo.NoReject` and the WO is in `waiting_approval`, throw `InvalidOperationException` ("This work order had a reject that the Manager did not approve; Modify or Approve it") → 400. Not in `modification_review` / `rejection_review` (the Manager's decision).
5. Check that `no_reject` resets to `false` when the WO leaves the Level (`After.cs`), and on a new cycle (Level 0 return / resubmit, TD45). Add the reset where it is missing.
6. `WorkOrderHistoryWalker`: skip `approval_flow_set` in the History tab items (no `AddActivity`). Keep the DB row and its use in `Advance` (the received date).
7. Keep every method at cognitive complexity ≤ 15.

**Tests** (in-memory, `WorkOrderFormTests` helpers):
- Level 0: Senior rejects → Manager refuses → detail actions = `approve, modify`; `POST /reject` by the Senior → 400; Approve and Modify still work.
- Level 1 with a flow: the same case, same result.
- After the WO moves to the next Level (or Level 0 return + resubmit), `reject` is back in the actions.
- History tab: after Set Approval Flow, no item for `approval_flow_set`; the next approval's received date is unchanged.

**Done when:**
- Build 0 errors; `dotnet test --filter WorkOrder` all pass.
- Live curl (local WebApi + dev DB, `phi.wo.*` mock tokens): the reject-refused case shows `actions` without `reject` and a 400 on a second reject; the History tab has no flow-set item. Requests and responses (tokens as `<token of user>`) in the PR description.
- Docs: this ticket's Status, a row in `01-Decision-Log.md` section 2; update `06` test #3.2 (cancel reject) for the new actions.
- Commit message starts with the Jira key (create one under epic PHI-2465, or use `[PHI-2997]`). Stage only; commit / push only when the user says so.

**Built 28 Nov** (PR #1562, commit `f1e42ec6`, on top of `7d4b4d52`; built in `.worktrees/wo-t26`):
- `WorkOrderApprovalService.Reject.cs`: `RefuseRejectionAsync` sets `wo.NoReject = true`; `RejectingStepsAsync` checks the flag before the Level 0 branch, so every Level gives the 400.
- `WorkOrdersService.Detail.cs` `WaitingActions`: one rule for every Level (`approve, modify` when `NoReject`). `WorkOrderActionRules.CanApprove` is not changed (Approve only).
- Resets: Level 0 → Level 1 by approve (`WorkOrderApprovalService.cs`) and by the Manager Self Modify (`ToLevel1`), on a new cycle (`WorkOrderFormService.Promote`: submit / resubmit). Transfer already reset it.
- `WorkOrderHistoryWalker.OnOther`: returns for `approval_flow_set` (no `AddActivity`); `Advance` is not changed.
- The flag holds for the whole Level: after a refused reject at Level 0, the Level 0 Manager (Layer 2) also gets `approve, modify` only.
- Tests: extended `RejectionCancel_ByTheManager_BackToTheSenior_RejectionNotAccepted`, `Level1Reject_ManagerCancels_BackToTheSenior`, `Reject_ByTheLevel0Manager_Returned_ThenEditAndResubmitSameNumber`, `RequestorSide_ActivitiesAndSubmissions_OldestFirst`. Build 0 errors; WO tests 122 / 122.
- Live curl (local WebApi + dev DB, WO `0073/WO/PO/2026`): Senior reject → Manager approve (not accepted) → Senior actions `approve, modify`, banner `rejection_not_accepted`; second reject **400** "This work order had a reject that the Manager did not approve; Modify or Approve it"; Senior approve → Manager (L0 / L2) actions `approve, modify` → Manager approve → `osf.senior` actions `approve, set_approval_flow` → set flow → `approve, modify, reject`; histories have no flow-set item. Full table in the PR #1562 description.

**Review PR #1562 (AgieAja, 28 Nov, changes requested on `f1e42ec6`)**, fixed in `d6aeaaa1`:
- [Medium] Save Draft → Submit gave an empty revision cycle 1 (`current_cycle` = 2): `SplitCycles` now starts a new cycle only on a resubmit. Test `Submit_Draft_OneRevisionCycle_ThenAReturnAndResubmit_Two`.
- The Approve / Reject descriptions: a confirmed reject at Level 0 returns the WO (TD45); Level 1 / 2 is final. The `DepartmentUsersAsync` summary moved back to the method.
- Open: bulk approve in `modification_review` / `rejection_review` (limit to `waiting_approval`?). Waits for the PO.

**Not in scope:** the doc gaps of the 28 Nov reread (Level 0 Senior reject goes straight back to the requestor; Level 0 Manager reject of a modification = WO rejected; requestor Manager refuses a Level 1 change → back to the Level 1 Senior). They need a decision first.

---

### WO-T27: FE feedback 28 Nov: after the disposition, the WO PIC list shows only the disposition PICs
Feedback from the FE test on dev (28 Nov), checked against the dev DB and PR #1562 head.

**Seen:** `0072/WO/PO/2026` (`0774b1ef-b6d2-497e-97e7-6f77e17267b7`), requestor Production Operations, Request To OSF.
- `osf.senior` made the disposition (status `project_preparation`, Level 1) with one PIC, `PHI.WO.OSF.PIC`.
- `work_order_pics` has 2 rows: `requestor` = `PHI.PO` (the requestor, from the Create form) and `disposition` = `PHI.WO.OSF.PIC`.
- `GET /work-order/phss/{id}` returns both rows in `pics`.

**Expected (FE):** after the disposition the WO belongs to the PIC of the target department. The WO PIC list shows only the disposition PICs. `PHI.PO` is not in the list.

**Cause (PR #1562 head):**
- `WorkOrderApprovalService.After.cs` `DisposeAsync` adds the disposition PICs (`AddPics`). It keeps the requestor rows.
- `WorkOrdersService.Detail.cs` (detail, ~line 204) reads every `work_order_pics` row of the WO and maps all of them to `pics`. It does not look at `assigned_from`.
- `WorkOrderExportService.cs` (~line 64) also takes every PIC.

**Rule (TD49):** `pics` = the PICs of the newest assignment only. Order: `disposition` > `transfer` > `requestor`.
- Draft to Approved: the requestor PICs.
- After a Transfer (no disposition yet): the transfer PICs. **To confirm with FE / PO.** The feedback names only the disposition.
- After the disposition: the disposition PICs only.

**Build steps:**
1. Branch off `feat/PHI-2997-wo-no-decision-endpoints` (PR #1562) in a new worktree under `.worktrees/`. Do not switch `wo-approval-l0` or `wo-t26`.
2. Add one helper, for example `WorkOrderPics.Current(IEnumerable<WorkOrderPic>)`: return the rows of the highest `assigned_from` that has rows (order above). CC ≤ 5.
3. `WorkOrdersService.Detail.cs`: map `pics` from the helper. Keep `assigned_from` on each item.
4. `WorkOrderExportService.cs`: use the same helper.
5. Do not delete the requestor rows. Keep the DB rows:
   - the requestor rows are the Create form values (Edit Draft and resubmit use them, `WorkOrderFormService.Children.cs`);
   - the History tab text reads the transfer and disposition PICs (`WorkOrdersService.Histories.cs`);
   - project access and the project prefill read the disposition PICs only (no change).
6. Do not change the visibility rule or the notifications (N15 still goes to the disposition PICs and the requestor).

**Tests** (in-memory, `WorkOrderFormTests` helpers):
- Before the disposition: detail `pics` = the requestor PICs.
- After the disposition: detail `pics` = the disposition PICs only; the DB still has the requestor rows.
- After a Transfer, before the disposition: detail `pics` = the transfer PICs (if TD49 is confirmed).
- Edit Draft after a Level 0 return (TD45): the form still gets the requestor PICs.

**Done when:**
- Build 0 errors; `dotnet test --filter WorkOrder` all pass.
- Live curl (local WebApi + dev DB): `0072/WO/PO/2026` detail `pics` has only `PHI.WO.OSF.PIC`. Requests and responses (tokens as `<token of user>`) in the PR description.
- Docs: this ticket's Status; `03` endpoint #10 (the `pics` rule); `06` Test #1 (after the disposition, the PIC list = OSF PIC); a row in `01-Decision-Log.md` section 2.
- Commit message starts with the Jira key (create one under epic PHI-2465, or use `[PHI-2997]`). Stage only; commit / push only when the user says so.

**Built 28 Nov** (PR #1562, commit `08defc2a`; built in `.worktrees/wo-t27`):
- New `WorkOrderPics.Current` (`Logics/Services/WorkOrders/WorkOrderPics.cs`): the rows of the newest assignment that has rows, order disposition > transfer > requestor; empty when none.
- `WorkOrdersService.Detail.cs` maps `pics` from it (each item keeps `assigned_from`); `WorkOrderExportService.cs` uses it too. No DB row is deleted; Edit Draft, the History tab, project access, prefill, visibility and notifications are not changed.
- Transfer PICs before a disposition: built as TD49 says (**to confirm with FE / PO**).
- Tests: `DetailPics_RequestorUntilTheDisposition_ThenOnlyTheDispositionPics`, `DetailPics_AfterATransfer_OnlyTheTransferPics`, `CurrentPics_NewestAssignmentFirst_EmptyWhenNone`, and a check in `Reject_ByTheLevel0Manager_Returned_ThenEditAndResubmitSameNumber` (a returned WO keeps the requestor PICs). Build 0 errors; WO tests 130 / 130.
- Live curl (local WebApi + dev DB): `GET /work-order/phss/0774b1ef-b6d2-497e-97e7-6f77e17267b7` as `osf.senior` and `po.pic` = 200, `pics` = only `WO OSF PIC` (`assigned_from` `disposition`). The DB still has 2 rows (`PHI.PO` requestor, `PHI.WO.OSF.PIC` disposition).

**Not in scope:** the Create Disposition modal and its user list; who can open the WO; changes to the project PICs.

---

### WO-T28: FE request 29 Nov: decision actions in the review states
The FE needs one decision action for the Manager in a review state, not `approve` + `reject` (TD42, PR #1562).

**Seen on dev (29 Nov):**
- `0078/WO/PO/2026` (`ee3a1195-9975-4212-b8b2-28b02cf32dda`): `rejection_review`, Level 0 Layer 2. The Manager got `approve, reject`.
- `0079/WO/PO/2026` (`2524ae30-6ca8-41d0-a345-e2607b22ab2d`): `modification_review`, Level 0 Layer 2, after a Senior Modify. The Manager got `approve, reject, modify`.

**Rule (TD50):** detail `actions` for the Manager of the review step:
- `rejection_review` → `rejection_decision`.
- `modification_review`, Level 0 proposal at Level 0 → `modification_decision`, `modification_modify` (Self Modify, TD23).
- `modification_review`, other cases (Level 1 / 2 proposal) → `modification_decision`.
- Other users: no actions. Other states: no change.
- The endpoints stay as TD42: the decision modal calls `POST /work-order/{id}/approve` (accept the change / refuse the reject) or `POST /work-order/{working_area}/{id}/reject` (drop the change / confirm the reject). `modification_modify` calls the Modify endpoint. No decision endpoints come back.
- The list `can_approve` (WO-T25) does not change: it is true for the Manager in a review state.

**Built 29 Nov (PR #1569, commit `121e1238`):**
- `WorkOrdersService.Detail.cs`: `RejectionActions`, `ModificationActionsAsync`, the `actions` summary.
- `WorkOrdersEndpoint.cs`: Approve and Reject descriptions name the new actions.
- Tests: `Reject_*` (rejection_review), `Level1Modify_BothManagersApprove_*` and `Level0Modify_ManagerApproves_*` (modification_review), `SameAsDetail` (a decision action counts as approve). WO tests 131 / 131.
- Live curl (local WebApi on this branch + dev DB, 29 Nov): `phi.wo.po.manager` gets `["rejection_decision"]` on `0078` and `["modification_decision", "modification_modify"]` on `0079`; `phi.wo.po.senior` gets `[]` on both.

**Done when:** committed, PR to `phi-dev`, merged and deployed; the FE sees the new actions on `0078` and `0079`. Docs: `04` section 1 actions list, `06` tests for the review states.

**Not in scope:** new endpoints; bulk approve in a review state (open review question on PR #1562).

**Open, FE decides (29 Nov):** on `0079/WO/PO/2026` a Level 0 Senior Modify starts a new revision cycle (`current_cycle` 2, cycle 1 `revised`). This is `phi-dev` behaviour, not WO-T28. No ticket until the FE says one cycle is expected.

---

### WO-T29: FE feedback 29 Nov: Level 0 Manager Self Modify must look like Approve
**Seen (FE):** `f401b16f-3f64-428b-9851-ac2af6b0545e`, the Level 0 Manager did a Self Modify (TD23). The FE says the result must be the same as an Approve: the current cycle progress, the approval history and the WO PIC are empty when the WO arrives at Level 1. (Dev DB and dev API did not answer on 29 Nov, so the WO rows are not checked yet.)

**Reproduced (in-memory test on `phi-dev` `474e2c6f`, Senior approves, then the Manager approves or Self Modifies; WO now `waiting_approval` Level 1 Layer 1, no flow):**

| Block | After Approve | After Self Modify |
|---|---|---|
| `approval_process.current_cycle` | 2 | **3** |
| cycles | 1 `done` (L0 Layer 1, 2), 2 current (empty) | 1 **`revised`** (L0 Layer 1, 2), 2 `done` (L0 Layer 2 + **Layer 1 `waiting`**), 3 current (empty) |
| History tab | #1 `submission` | #1 `submission`, **#2 `modification`** |
| `pics` | requestor PIC | requestor PIC (same) |
| `actions` (Manager) | `[]` | `[]` (same) |

**Cause:**
- `WorkOrderApprovalProcessBuilder.SplitCycles` ends a cycle at every `modified` row. The Self Modify writes `modified` (to_status `waiting_approval`) and then `approved` one tick later (`WorkOrderApprovalService.Modify.cs`, Level 0 path). So the `approved` row opens a new cycle. `SplitOffEarlierLevels` then moves it out, with the copied Layer 1 step shown as `waiting`.
- `WorkOrderHistoryWalker.OnModified`: a Self Modify (not a proposal) still sets the version to `needs_revision` and opens a new `modification` submission.

**Fix:**
1. `SplitCycles`: end a cycle only at a proposal: `modified` with `ToStatus == modification_review` (the walker already uses this test). A Self Modify does not end a cycle.
2. `WorkOrderHistoryWalker.OnModified`: for a Self Modify (not a proposal), add the approval as `approved` (as today) and do not open a new submission. Keep the change in the Modification Comparison.
3. Keep CC ≤ 15.

**Tests:** Self Modify at Level 0 → detail equals the Approve case (`current_cycle` 2, cycle 1 `done`, current cycle empty); History tab has 1 submission; Modification Comparison has 1 item.

**Open (decide before building):**
- **WO PIC empty at Level 1?** The FE wants it empty, but the Approve path also shows the requestor PIC. TD49 (WO-T27) says the requestor PICs show until a Transfer or Disposition. If the FE is right, TD49 changes to "no PIC while the target department has not picked one". Decision needed.
- **History tab empty at Level 1?** After an Approve, the History tab still lists the Level 0 submission for a requestor-side user. If the FE means "empty for the target department user", check `IsHidden` with an OSF user on dev when the dev DB is back.
- The Senior proposal case (`0079`, new cycle) stays as it is (FE decides, WO-T28 note).


**Seen on dev (29 Nov, `e973cfec-b730-4fb4-ac59-b13ebadc8e96`, `0083/WO/PO/2026`, as `phi.wo.osf.senior`):** the same bug from the Manager's `modification_modify` (Manager modifies the Senior proposal). History rows:

| created_at | action | from → to | Level / Layer | actor |
|---|---|---|---|---|
| 07:51:22 | submitted | draft → waiting_approval | 0 / 1 | PHI.PO |
| 07:53:12 | modified | waiting_approval → modification_review | 0 / 1 | PO Senior (proposal) |
| 08:08:17.947 | modified | modification_review → waiting_approval | 0 / 2 | PO Manager |
| 08:08:17.947 | approved | modification_review → waiting_approval | 0 / 2 | PO Manager |
| 09:57:15 | approval_flow_set | waiting_approval | 1 / 1 | OSF PIC |

Detail: `current_cycle` 4. Cycle 1 `revised` (Senior, correct: proposal). Cycle 2 `revised` (Manager). Cycle 3 `done` with Senior + Manager **both `waiting`** (phantom). Cycle 4 current (OSF Senior `in_progress`). Expected after the fix: cycle 1 `revised` (proposal), cycle 2 `done` (Manager), cycle 3 current. `actions` = `approve`, `modify`, `reject` (correct). `pics` = requestor PIC (TD49, open point below).
---

### WO-T30: User request 29 Nov: remove `attachment` and `attachments` from the WO detail
**Request:** the user asked to remove `attachment` and `attachments` from `GET /work-order/{working_area}/{id}` (#10, Notion #6).

**Why it is safe:** the Attachment tab already has its own list, `GET /work-order/{working_area}/{id}/attachments` (Notion #7, WO-T09). It gives more fields (created_by, created_at, updated_at).

**Change (staged, `.worktrees/wo-t30`):**
- `WorkOrdersService.Detail.cs`: removed the `Attachment` and `Attachments` properties, the `WorkOrderDetailAttachmentDto` class and the `work_order_attachments` query in `GetDetailAsync` (one query less).
- `WorkOrdersEndpoint.Actions.cs`: the detail description no longer lists the files and points to the Attachment tab list.

**FE impact:** a screen that reads `attachment` / `attachments` from the detail (for example the Modify prefill of the file) must call the Attachment list.

**Tests:** no test reads these fields. Build and run the WO tests before the PR (not done, no build unless asked).

**Done when:** the detail JSON has no `attachment` / `attachments`; the Attachment list still works.

### WO-T31: Level 1 / 2 review: the Manager `received_date` is the Senior's
**Seen on dev (29 Nov, `e973cfec-b730-4fb4-ac59-b13ebadc8e96`, `0083/WO/PO/2026`):** the OSF PIC set the Level 1 flow at 09:57:15. The OSF Senior asked for a reject at 10:13:19 (`reject_requested`, `rejection_review`, Level 1 Layer 2). In `approval_process`, the OSF Manager shows `received_date` 09:57:15. Expected: 10:13:19 (the time the review came to the Manager).

**Not a bug (same check):** the user asked why a Manager appears after the reject on a "single level" flow.
- `work_order_approvers` stage 2 has 2 rows: OSF Senior Layer 1 and OSF Manager Layer 2. The `approval_flow_set` row has `notes` NULL, so the request sent an `approvers` list with both users and no `approval_route_id`. The OSF route on dev also has both layers.
- `FlowStepsAsync` saves the request as sent. It adds no user.
- With a 2-layer flow, a Senior reject goes to the Level's Manager (Layer 2). With a Layer 1-only flow, it goes to the requestor Manager (the last Level 0 layer, `MoveToRequestorManagerAsync`). So a Manager reviews in both cases.

**Cause:** `WorkOrderApprovalProcessBuilder.ActedLevel` gives every approver the entry's `received` (the first row of the Level). `Approver()` uses it for the Manager too.

**Fix:** for a user of a later layer (the Manager during a review), use the time of the row that moved the WO to that layer (`reject_requested` / the proposal `modified`). The duration uses the same time. Keep CC ≤ 15.

**Tests:** Level 1 flow with 2 layers, Senior asks for a reject at T2 → Manager `received_date` = T2, Senior `received_date` = T1.

**Done when:** the dev detail of `0083` shows the OSF Manager received at 10:13:19.

### WO-T32: Detail shows a duplicate level 1 when a Level 1 proposal is back at Level 0
**Seen on dev (29 Nov, `03c4ff83-5ec7-4b6f-88f3-68da261192d8`, `0090/WO/PO/2026`, as `phi.wo.osf.manager`):** status `modification_review`, Level 0 Layer 2 (the requestor Manager reviews the OSF proposal). `revision_cycles[0]` lists `level` 1 (PO Senior), 2 (PO Manager), **1** (OSF Manager). Cycle 2 = PO Manager `in_progress`.

History rows: `submitted` (0/1, PHI.PO) → `approved` (0/1, PO Senior) → `approved` (0/2, PO Manager) → `approval_flow_set` (1/1, OSF PIC; the flow has only OSF Manager at Layer 1) → `modified` → `modification_review` (1/1, OSF Manager, proposal).

**Cause:** `03a1ccba` (29 Nov, pushed straight to `phi-dev`) numbers `levels[].level` by the Layer only (1 Senior, 2 Manager), with `EntryKey = (level, layer)`. `538f3435` shows only the current Level's rows, but `CurrentLevelRows` returns **every** row at Level 0. A Level 1 proposal moves the WO back to Level 0 (`MoveToRequestorManagerAsync`), so the Level 1 Layer 1 entry is listed with the Level 0 entries and gets `level` 1 again.

**Fix (choose one, then build):**
1. Recommended: `CurrentLevelRows` at Level 0 keeps only the Level 0 rows. The Level 1 proposal stays in the History tab and in `approval_status` (the banner). Same rule as `538f3435` ("one department at a time").
2. Or give the entry of another Level its department number again (3 / 4), only in this review case.

**Tests:** a Level 1 Senior proposal reaches the requestor Manager → no two entries with the same `level` in one cycle; `current_fe_level` = 2.

**Done when:** the `0090` detail shows no duplicate `level`.

### WO-T33: Target department Manager Modify = auto approve (TD51)
**Rule (user, 29 Nov):** "on targeted department if level 2 modify then auto approve". At Level 1 / 2, a Modify by the last layer of the Level's flow (the Manager, Layer 2) is a Self Modify: the change is applied and the Level is approved at once, as TD23 at Level 0.

**Today (`WorkOrderApprovalService.Modify.cs`, Level 1 / 2 path):** every Modify at Level 1 / 2 is a proposal. The Senior proposes → the Level's Manager → the requestor Manager (X5). The Level's Manager in the review gets only `modification_decision` (TD50); `modification_modify` is only for a Level 0 proposal.

**Build:**
1. Level 1 / 2 Modify by a user of the last layer of the Level's flow: apply the change, write `modified` (to_status `approved`) and `approved` one tick later, status `approved` at that Level (the same end state as a Level 1 / 2 approve). Notify as an approve.
2. The Level's Manager during the review of the Senior proposal (`modification_review`, Level 1 / 2 Layer 2): also offer `modification_modify` (Manager changes the proposal and approves; no requestor Manager review). To confirm with the FE.
3. Keep the Senior proposal (a layer with a layer after it) as today.
4. WO-T29 fix must treat this `modified` row as a Self Modify (not a proposal: to_status is not `modification_review`).
5. Keep CC ≤ 15.

**Decided (user, 29 Nov):** a Manager Modify is approved at once, no requestor review. In a one-layer flow (as `0090`) the Layer 1 user is the last layer = the Manager: auto approve.

**Tests:** 2-layer Level 1 flow, the Manager modifies at Layer 2 review → `approved`, values applied, no Level 0 step; Senior modify → still a proposal.

**Done when:** a target Manager Modify ends `approved` with the new values, and the detail / History show one approve.

### WO-T34: Transfer `department` must be a department name (FE question, 29 Nov)

**Question (FE, 29 Nov, Bruno "Transfer Work Order" `"department": "Project"`):** send the user department, or the same value as Request To?

**Answer:** the department **name**, as in `users.department` and the `value` of `work_order.request_to` (`Project`, `Operation & Surface Facilities`, `Production Operations`, …). Not the `request_to` code (`projects`, `osf`, `po`).
- Why: Level 1 maps the `request_to` code to the name (`WorkOrderConfig.LevelDepartmentAsync`). Level 2 uses `transferred_to_department` as it is. The flow route (`department_id`), the Level 2 users (N13, `my-approval-list`, Set Approval Flow) and the list Incoming tab all compare it with the department name.
- The options come from `GET /work-order/{id}/transfer-options` → `departments` (names) and `sub_units` (codes, e.g. `PE`).

**Today (`WorkOrderApprovalService.After.cs` `ValidTransferTargetAsync`):** the value only must not be empty and not the Level 1 department. The allowed list comes from `custom_configurations` `work_order.transfer_departments`; **dev has no such row**, so any text is accepted and `transfer-options` returns `departments: []`.

**Dev evidence (29 Nov):**
- `0094/WO/PO/2026` (`06a88458`): `transferred_to_department = projects` (the code) → `waiting_approval` · L2 · Layer 1. No department `projects` exists, so no user can set the flow or act: stuck.
- `0060/WO/PO/2026` (`1b1691b0`): `OSF` (an abbreviation, not a department) → `approved` · L2.
- 10 other transferred WOs use `Project` (correct).

**Built (user, 29 Nov: "validate string department same as request_to"), staged, not built or run:**
- `WorkOrderApprovalService.After.cs` `RequestToDepartmentAsync`: the value must equal a `work_order.request_to` **value** (case-insensitive, stored in the config spelling). A Request To **code** (`projects`) is accepted and stored as its name (`Project`). Anything else = 400 `department must be one of …`. No `request_to` row = old behaviour (any text).
- The Level 1 check and the `work_order.transfer_departments` check run after it, on the name (`osf` from an OSF WO = 400 "must not be the Level 1 department").
- `transfer-options`: no `transfer_departments` row = the other Request To department names (was `[]`).
- Endpoint descriptions updated. Tests: `Transfer_Department_MustBeARequestToDepartment`, `TransferOptions_WithoutConfig_ListTheOtherRequestToDepartments`; the test `request_to` config gets `projects` → `Project`.
- Not done: dev data of `0094` / `0060` (item 3 below).
- **"Projects" with s (user, 29 Nov: "use projects with s for all department value", "only change on scope of workorder", "use existing custom_configurations"):** no code rule. The name comes only from `custom_configurations` `work_order.request_to` (code `projects` → value `Projects`). `seed_work_order_config.sql`: new rows get `Projects`; an idempotent UPDATE changes an existing `"value":"Project"`. With that row, Level 1 of `request_to = projects`, the Transfer value and `transfer-options` are `Projects`; `Project` = 400.
  - **Dev:** the row still says `Project` (seed not run). After it runs, 34 users and 306 approval routes that say `Project` do not match a Projects WO by name (Incoming tab, "my departments", the Level route by `department_id`, the 278 users for N3) until they say `Projects`. Prod logins carry `Projects` (note in `ContractSharesService`).

**Build plan (first version):**
1. `ValidTransferTargetAsync`: accept a `request_to` code too and map it to the name (same map as Level 1); reject a value that is not a known department name (from `work_order.request_to` values, or `users.department`) with 400 `department must be one of …`.
2. Seed `work_order.transfer_departments` on dev and prod (key = Level 1 department name, value = allowed names), so `transfer-options` returns the list for the FE dropdown (`05` seeds).
3. Dev data: set `0094` to `Project` (and `0060` to the intended department), or cancel them.
4. Keep CC ≤ 15.

**Tests:** transfer with `projects` → stored `Project`; with `OSF` / unknown → 400; with `Project` → 200 (as today).

**Done when:** the FE dropdown shows the names from `transfer-options`, and an unknown value cannot get a WO stuck.

### WO-T35: Notification link must open the detail page (FE feedback, 29 Nov)

**Feedback:** from the notif center the link is `https://phantom-web.inproms.com/ipms/work-order/00698a6c-…`. It must be `https://phantom-web.inproms.com/ipms/work-order/phss/detail/00698a6c-…/overview`.

**Cause:** `WorkOrderNotifier.StageAsync` builds every WO notification link (N1–N19, and N18 through it) as `{WebBaseUrl}/work-order/{id}`. No working area, no `/detail/…/overview`.

**Dev evidence:** `0097/WO/PO/2026` (`00698a6c`, field PHSS): `notifications.web_link` = `https://phantom-web.inproms.com/ipms/work-order/00698a6c-…`. 581 dev rows have a WO link without `/detail/` (older ones are relative `/work-order/{id}`).

**Fix (staged, `.worktrees/wo-t35`):** `WorkOrderNotifier.DetailLinkAsync` → `{WebBaseUrl}/work-order/{working_area}/detail/{id}/overview`. `working_area` = the WO field's `fields.working_area` in lower case (`pep` / `phss`); no field or another value = `zone9` (the Create rule: zone9 = no field). One method, so every WO notification gets it.

**Not changed:** the links already saved in `notifications`. If wanted, a one-off SQL can rewrite them (needs the field of each WO).

**Tests:** `WorkOrderFormTests` notification test: the disposition link ends with `/work-order/phss/detail/{id}/overview`. Not built or run.

**Done when:** a new WO notification opens the detail page from the notif center.

**Also (user, 29 Nov: "color code on notification reject must be danger"):** `phantom_iac_wo_rejection_approval` (N11, Senior reject → Manager) and `phantom_iac_wo_returned` (TD45, Level 0 Manager reject → requestor) were `warning`; now `danger`, like `phantom_iac_wo_rejected` and `phantom_iac_wo_modification_rejected`. Seed `seed_work_order_notification_templates.sql` changed in the same worktree; **dev `notification_templates` updated 29 Nov**. A notification reads the color from its template, so old rows show `danger` too. `rejection_cancelled` ("Rejection Not Accepted") stays `info`: not a reject.

### WO-T36: No API gives the projects of a WO (check, 29 Nov)

**Report:** WO `0097/WO/PO/2026` (`00698a6c`): the WO project is not shown to `phi.wo.prj.pic`, a user who reads projects.

**Checked on dev (29 Nov, token of `phi.wo.prj.pic`):**
- Project `9442c7b4` (draft, `department_id = Project`, `work_order_id = 00698a6c`) **is** returned: `GET /projects` (in the list of 1187), `GET /projects?status=draft`, `GET /projects/9442c7b4-…` (with `work_order_id`). So the project list and detail are not the problem for this user.
- `GET /work-order/phss/00698a6c-…` (detail) has **no project field**: only `actual_start_date` / `actual_end_date` / `actual_duration`, taken from the projects. `actions` = `create_project`.
- `GET /projects` has **no `work_order_id` filter**, and `search=0097` does not find it.
- So the FE has no API to list "the projects of this WO" on the WO page.

**Also (rule, not decided):** the project list shows only projects of the user's own departments. The WO requestor (PO) and a disposition PIC of another department (`R3TEST.indana`, SDA 1) do not see a Projects-department WO project.

**Data check (29 Nov, all 7 live WO projects on dev):** the list scope is `users.department` only (ADR-0008, `R3ComponentFilter.ResolveUserAndScopesAsync`); `POST /projects` sets `department_id` = the **creator's** department (`AddProject`), not the WO's.

| WO | Project | `projects.department_id` | Creator (department) | WO Level department | Disposition PICs |
|---|---|---|---|---|---|
| 0024, 0030, 0036, 0042, 0048 | 5 projects | Project | `phi.wo.prj.pic` (Project) | Project | `phi.wo.prj.pic` (Project) |
| **0092** | `204deed0` (draft) | **Operation & Surface Facilities** | `phi.wo.osf.manager` (OSF) | **Project** (transferred) | `PHI.PROJECTS` (Project) |
| 0097 | `9442c7b4` (draft) | Project | `phi.wo.prj.manager` (Project) | Project | `R3TEST.rinaldy` (Project), `R3TEST.indana` (**SDA 1**) |

- `0097`: department matches, so `phi.wo.prj.pic` sees it (confirmed by the API). `R3TEST.indana` (SDA 1) does not.
- `0092`: **mismatch**. An OSF user made the project of a WO that was transferred to Projects (TD39 removed the department check on Create Project). The project is OSF's: the Projects disposition PIC and Projects users do not see it; OSF users do.

**Build options (fix only if asked):**
0. `POST /projects` with `work_order_id`: set `department_id` = the WO's Level department (the disposition department), not the creator's. Fix `0092` (`204deed0` → `Project`) by SQL.
1. `GET /projects?work_order_id={id}` filter (same department scope), or
2. a `projects` block on the WO detail: `[{id, project_number, name, status}]` for the live projects (`deleted_at` null), no department scope (the reader already sees the WO).
- Decide whether the requestor and the other-department PICs may open the project detail (today: 404 / not in the list).

**Done when:** the WO page lists its projects for the users who see the WO.

### WO-T37: "To the requestor" notifications = creator + current PICs of the right department (TD52)

**Rule (user, 29 Nov):** "PIC not on same department, pic will not receive notification"; "if PIC requestor will receive notification only when not transfer or disposition"; "after that creator and PIC from that department get notification".

| WO state | Who gets the "to the requestor" notifications |
|---|---|
| No transfer / disposition PICs yet | creator + requestor PICs with `users.department` = `requestor_department` |
| After a Transfer (no disposition yet) | creator + transfer PICs with `users.department` = `transferred_to_department` |
| After a Disposition | creator + disposition PICs with `users.department` = the Level department (Level 1: Request To name; Level 2: transfer department) |

A PIC of another department is never told (e.g. `0097`: `R3TEST.indana`, SDA 1, as requestor PIC of a PO WO and as disposition PIC of a Projects disposition). The actor never gets a copy.

**Today (`phi-dev` `ed7930ae`):** every "to the requestor" notification goes to `wo.CreatedBy` only. The requestor PICs (`work_order_pics.assigned_from = requestor`, set on the Create form) are never told. Places (14):
- `WorkOrderApprovalService.Notify.cs`: N2 `ApprovedLevel1`, N4 `ApprovedLevel2`, the `requestor` list (line ~71).
- `.Target.cs`: N8 `ApprovedTarget`.
- `.After.cs`: N14 `Transferred`, N15 `DispositionCreated` (`pics.Append(wo.CreatedBy)`).
- `.Modify.cs`: N5 `Modified`, the Self Modify / `ModificationApproved` list (line ~206).
- `.Reject.cs`: `Returned`, `Rejected` (×2), `RejectionCancelled`.
- `WorkOrderProjectStatus.cs`: N19 `Completed`.

**Dev evidence:** `0097/WO/PO/2026`: requestor PICs `R3TEST.ALIF` (PO) and `R3TEST.indana` (SDA 1); ALIF got no notification; indana got only N15 as a **disposition** PIC.

**Department:** a PIC of another department is told today (N15 → `R3TEST.indana`); the send (`WorkOrderNotifier.ActiveAsync`) and `GET /notifications/mine` have no department filter. TD52 adds the filter.

**Build (fix only if asked):**
1. One helper, e.g. `RequestorAudienceAsync(wo)` = `wo.CreatedBy` + `WorkOrderPics.Current` (newest assignment, TD49) filtered to users of the matching department (table above).
2. Use it in the 14 places instead of `wo.CreatedBy`.
3. N13 `TransferredIn` and N15 `DispositionCreated` (sent to the picked PICs): keep only the picked PICs of the department that holds the WO.
4. N14 `Transferred` / N15 to the requestor side: the requestor PICs get this last one (the audience is read before the new PIC rows are saved). To confirm.
5. Keep CC ≤ 15.

**Tests:** before a Transfer a PO requestor PIC gets N2 / N4 / N8, an SDA 1 requestor PIC does not; after a Disposition the disposition PIC of the Level department gets N19, the requestor PIC and an other-department disposition PIC do not; the creator always does.

**Done when:** each notification reaches the creator and only the current PICs of the department that holds the WO.

**Built (user, 29 Nov: "yes"), staged, not built or run:**
- `WorkOrderNotifier.RequestorAudienceAsync(wo)`: creator + `WorkOrderPics.Current` (saved rows) of the right department: requestor PICs → `requestor_department`; transfer / disposition PICs → `transferred_to_department`, else the Level 1 department. `OfDepartmentAsync(ids, department)`: users of that department.
- Used in the 14 places (Notify N2 / N4 / modification decision list; Target N8; After N14 / N15; Modify N5 / Self Modify; Reject Returned / Rejected ×2 / Rejection Not Accepted; `WorkOrderProjectStatus` N19). `Rejected` to the approvers on a return now excludes the whole requestor side.
- N13 `TransferredIn`: picked PICs only of the transfer department. N15 `DispositionCreated`: picked PICs only of the Level department + the requestor side.
- N14 / N15 to the requestor side: the audience is read before the new PIC rows are saved, so the requestor PICs get this last one (proposal kept).
- Tests (`WorkOrderFormTests`): `Notifications_FollowTheSteps_AndNeverGoToTheActor` now expects the requestor PIC (`Other`) to get N2, N4, N8 and one N15 (not as a disposition PIC of PO); new `RequestorAudience_RequestorPicsOfTheRequestorDepartment_ThenTheDispositionPicsOfTheLevel` (an other-department requestor PIC is left out; after the Disposition = creator + the PO disposition PIC).

### WO-T38: Upload several attachments in one request (user, 29 Nov)

**Request:** "enhance upload attachment work order can multiple"; "check on create work order and modify work order check param files".

**Figma / Bruno:** the Create form has "Drag & drop file … Maks. x file" (several files). The Attachment tab has no "Add file" button (list, Edit description, Delete). Bruno: Create / Save Draft / Update Draft send `files`, Modify sends `file`, "12 Add Work Order Attachments" sends `files` + `descriptions` (JSON array).

**Checked (`phi-dev` `ed7930ae`):**
1. **Create / Save Draft / Update Draft / Modify:** `WorkOrderForm.Parse` takes **every file part, any key** (`[.. form.Files]`), so several files already work. Rules: max 5 per WO (counting the saved ones), 10 MB each, PDF / DOC / DOCX / XLS / XLSX / JPG / PNG.
2. **But these 4 routes had no request size limit**, so the server default applies: **30,000,000 bytes**. Proved on dev (29 Nov, `phi.wo.po.pic`, `POST /work-order/draft/{random id}`): 1 × 1 MB → 404 (form read, WO not found); **4 × 9 MB = 36 MB → 400 "Request body too large. The max request body size is 30000000 bytes."** The rules allow 50 MB.
3. **`POST …/attachments`** read only the key `files` (`GetFiles("files")`): `files[]`, `file`, `files[0]` gave "At least one file is required". Descriptions: one JSON array only.

**Fix (staged, not built or run):**
- `WorkOrdersEndpoint.MaxFormRequestBytes` = 5 × 10 MB + 2 MB; `RequestSizeLimit` on Save Draft, Update Draft, Create and Modify (the attachments route already had 5 × 10 MB + 1 MB).
- `WorkOrderAttachmentsForm.Parse` (new): the attachments route takes every file part, any key, in order; descriptions = one JSON array field, or one field per file (`descriptions` / `descriptions[]` / `description` repeated).
- Endpoint descriptions updated (several files, any key; Modify "files are optional").
- Tests (`WorkOrderAttachmentTests`): `Form_EveryFileKeyCounts_InOrder`, `Form_Descriptions_JsonArrayOrOneFieldPerFile`, `Add_SeveralFilesInOneRequest_WithRepeatedDescriptions`.

**Not checked:** a proxy in front of the API may have its own limit above 36 MB (the 36 MB request reached the API). Test 5 × 10 MB after deploy.

**Done when:** Create / Modify with 5 files of up to 10 MB is accepted, and the attachments route takes `files[]` with one description per file.

### WO-T39: Create Project only for the disposition PICs (PHI-3153, QA 29 Nov)

**Report ([PHI-3153](https://digiitphi.atlassian.net/browse/PHI-3153), Bug, Medium, label `be`, To Do):** `0126/WO/PO/2026` (`67d2505c`), Project Preparation at Level 1 (OSF). `PHI.WO.OSF.SENIOR` and `PHI.WO.OSF.MANAGER` (not disposition PICs) get detail `actions: ["create_project"]`. Expected: only the disposition PIC (`r3test.agungeka`); others see Export only. Also for Level 2 (Projects).

**Checked (dev + `phi-dev` `ed7930ae`):**
- `0126`: `project_preparation`, Level 1, `request_to = osf`, `disposition_work_type = abinbd`. PICs: `PHI.WO.PO.PIC` (requestor), `R3TEST.agungeka` (OSF, **disposition**).
- `WorkOrdersService.Detail` `BuildActionsAsync`: `_ when AcceptsProjects(wo) => ["create_project"]` (status `project_preparation` / `project_approval` / `on_going`) for **every caller who sees the WO**. No PIC check.
- This is **by decision TD39** (27 Nov, user): no permission / PIC / department check in the WO backend; the FE decides who sees Create Project. Test `CreateProject_AnyUserWhoSeesTheWorkOrder` pins it. Before TD39 (`c3de24ac`): a disposition PIC or a user of the Level department.

**Conflict:** PHI-3153 asks the backend to give `create_project` only to the disposition PICs. TD39 says the backend does not check; the FE does. Decide one:
1. **Follow PHI-3153 (change TD39 for this action):** `create_project` only when the caller is a **current disposition PIC** (`work_order_pics.assigned_from = disposition`, TD49). Same rule in `POST /projects` with `work_order_id` (403 otherwise) and the project prefill. Update the test.
2. **Keep TD39:** the FE hides the button unless the user is in detail `pics` with `assigned_from = disposition`. Close PHI-3153 as FE / by design.

**Note:** with option 1, a WO with only another-department disposition PICs still works (the PIC makes the project); the Level Senior / Manager cannot make it for them.

**Done when:** the decision is in `01`, and the Senior / Manager of `0126` do not see Create Project.

**Decided (user, 29 Nov, TD53):** option 1 for the action only: "only PIC that can create. i prefer use param action for FE to show and hide button create PROJECT".

**Built (staged, not built or run):**
- `WorkOrdersService.Detail` `BuildActionsAsync`: `create_project` only when `AcceptsProjects(wo)` **and** `IsDispositionPicAsync(wo.Id, me)` (a `work_order_pics` row with `assigned_from = disposition` for the caller). Others get `[]` (the FE still shows Export).
- ~~`POST /projects` with `work_order_id` and `GET …/project-prefill` are **not** changed (TD39 stays for them).~~ **30 Nov (user: "fix on BE code"):** both are guarded too: `ProjectsService.ValidWorkOrderForProjectAsync` → `PHE.Common.Exceptions.ForbiddenException` → `POST /projects` **403** "Only a disposition PIC of work order … can create its project"; `GetProjectPrefillAsync` → new `WorkOrderForbiddenException` → **403** (mapped in `WorkOrdersEndpoint.RunAsync`). Test `CreateProject_OnlyTheDispositionPics` also checks the prefill 403.
- Endpoint description updated.
- Test `CreateProject_AnyUserWhoSeesTheWorkOrder` → `CreateProject_OnlyTheDispositionPics`: the disposition PIC gets `create_project`; the creator and the Level user who made the disposition get `[]`.
- Level 2: same rule (disposition PICs of the WO).
- **TD54 (30 Nov, in the same PR #1588):** `disposition` in `actions` only with casbin 275 "Process Work Order" (`WorkOrderPermissions.HasAsync`); `POST …/disposition` 403 without it. Test `Disposition_NeedsTheProcessPermission`; the test setup grants 275 to `PoUser` / `ProjectUser`.

### WO-T40: Level 2 Set Approval Flow empty after a Transfer (PHI-3149)

**Report ([PHI-3149](https://digiitphi.atlassian.net/browse/PHI-3149), High, To Do, BE-Hafidz):** after a Transfer from OSF to Projects, the Projects Senior opens Set Approval Flow: "No options data", and the FE sends no approval-routes request. The detail shows Request To "-". Level 1 works.

**Cause:** the FE maps `transferred_to_department` from a Request To **code** to the department name, then loads the routes. The Transfer stores the **name** (`Project`), so the FE got nothing.

**Fixed:** `53dd376d` on `phi-dev` (29 Nov, branch `fix/PHI-3149-transfer-department-code`): the detail sends `transferred_to_department` as the Request To code (the DB keeps the name; the backend compares the name with the route department). Dev check 29 Nov: `0143/WO/PO/2026` (`f81342b1`, `waiting_approval` · L2, DB `Project`) → detail `"transferred_to_department": "projects"`, `actions: ["approve", "set_approval_flow"]`. Routes on dev: `WO Project PHSS (dev 27 Nov)` / `PEP`, `department_id = Project`.

**Risk with WO-T34:** the WO-T34 seed changes the `projects` value to `Projects`. The FE would then map `projects` → `Projects` and find no route (routes say `Project`). Run that seed only together with the route / user data change (see WO-T34).

**Open:** "Request To -" after the Transfer is a FE label (the detail still has `request_to = osf`, `request_to_department`). QA retest and move the Jira ticket.

### WO-T41: WO WBS length check like Project (PHI-3154 point 6)

**Report ([PHI-3154](https://digiitphi.atlassian.net/browse/PHI-3154), PRD defect for PO, point 6):** the WO form shows "Max. 20 character" (like Add Project), but the WO API accepts a WBS longer than 20.

**Checked (`phi-dev`):** `WorkOrderForm.Parse` reads `wbs` (JSON list); `WorkOrderFormService.WbsJson` stores it with **no length check**. Project backend: `ProjectsService` `Wbs must not exceed 16 characters` (lines ~1947, ~2544). So the FE text (20) and the Project API (16) differ, and a WO WBS of 17–20 characters fails later on Add Project.

**Build (fix only if asked):** each WBS item in Create / Draft / Modify: max N characters, 400 `wbs item must not exceed N characters`. **Decide N:** 16 (Project API, so the WBS always carries to the project) or 20 (FE text; then the Project API must also take 20).

### PHI-3154 points 1–5 (PRD only, no code)

QA says dev is right and the PRD must change. Checked against our decisions:
1. Level 0 Manager rejects a Senior modify → back to the Senior (`waiting_approval` · L0 · Layer 1), old values: matches WO-T13 / G34.
2. Level 1: before the flow Approve / Set Approval Flow; after it Modify / Reject / Approve; a Layer 1 reject → `rejection_review` → Manager confirms: matches TD41 / TD44.
3. Level 0 Senior reject → `rejection_review`; Manager Approve = rejected, "Do not approve rejection" = back to the Senior: matches TD41 / TD42 / TD45 / TD47.
4. Level 1 / 2 Manager reject = final; Manager modify = approved at once: matches TD41 / TD51 (WO-T33).
5. Only the disposition PIC may Create Project: decided 29 Nov (TD53, WO-T39): the detail `actions` gives `create_project` only to the disposition PIC.

### WO-T42: Estimation Cost from Create Project is not saved (PHI-3618)

**Report:** the Create Project form (from a WO and from Project Monitoring) sends `estimation_cost`; `POST /projects` gives 201, but the value is not in the DB or the detail (`bugdet_forecast` "0.00").

**Checked (`phi-dev` `ce9e1396`):** `AddProjectRequest` / `UpdateProjectRequest` have no `estimation_cost` property. The JSON reader ignores the value. `projects.budget_forecast` (float) exists, but no create path writes it.

**Decision (30 Nov):** the user gave no answer, so we used the recommended option. We add no new column.

**Fix:** Add / Update Project write `estimation_cost` (USD) to `projects.budget_forecast`. Update with no `estimation_cost` keeps the old value. A negative, NaN or infinite value → 400 `estimation_cost must be 0 or more`. Detail gives `estimation_cost` (number) next to `bugdet_forecast`. Test `ProjectEstimationCostTests`.

**Old data (user 30 Nov):** leave the 47 dev projects that already have `budget_forecast` (1,000 to 2×10¹⁴) as they are.

**FE ([PHI-3619](https://digiitphi.atlassian.net/browse/PHI-3619)):** change the "Rp" prefix to USD. The BE stores a number with no currency.

### WO-T43: WO Number "-" on Project Details (PHI-3631)

**Report:** project `PN301126016` (from `0252/WO/PO/2026`) shows WO Number "-". The detail gives only `work_order_id`.

**Fix:** `GET /projects/{id}` gives `wo_number` (from `work_orders.wo_number`; null when the project has no WO). Test `ProjectDetailWoNumberTests`. **FE:** show `wo_number`; hide the row when `work_order_id` is null (PRD).

### WO-T44: overview `in_review` after the Level is approved (PHI-3632)

**Report:** the Work Order Overview cards do not match the PRD (QA table per account).

**Checked (dev DB 30 Nov):** `in_review` excluded only `rejected` / `approved` / `completed`. After a Level is approved, its last approver row stays at (`current_level`, `current_layer`), so the card also counted the WOs in `project_preparation`, `project_approval` and `on_going`. This explains all QA numbers: OSF Manager 21 = 7 + 14 `project_preparation`; Project Manager 31 = 5 + 12 + 13 `on_going` + 1 `project_approval`; OSF Senior 17 = 13 + 4; Project Senior 9 = 0 + 9.

**Fix:** `in_review` counts only `waiting_approval`, `modification_review`, `rejection_review` (the My Task List list). Test `InReview_CountsOnlyTheReviewStatuses`.

**Not changed (by design, the `GetOverviewAsync` rule):** `in_review` = waits for me (a PIC gets 0); `submit_wo` = mine and `waiting_approval`. QA wants counts for the whole department. The PO must decide this.

**FE:** call `GET /overview` again after Create / Approve / Reject / Modify.

### WO-T44 follow-up: one scope for the overview cards (PHI-3632, 1 Dec)

**Jira comment (QA, 1 Dec 00:24, "as confirm mas Dany"):** Total = Received + Submit; Received = all Incoming; In Review = everything in a review process; Submit = all Outgoing; Rejected = rejected in Incoming + Outgoing.

**Before (phi-dev after #1599):** In Review = the 3 review statuses **and** an approver row of mine at (current_level, current_layer), newest stage, so a PIC always had 0. Submit = mine and `waiting_approval`. Total = every visible WO (my drafts included).

**Built (TD56, `f5a53f5b`, PR #1610):** `WorkOrdersService.GetOverviewAsync`
- `received_wo`: unchanged (the Incoming tab rule).
- `submit_wo`: the Outgoing tab without drafts (`created_by = me` or `requestor_department` is mine; status not `draft`).
- `total_wo` = `received_wo` + `submit_wo`.
- `in_review`: visible (Incoming + Outgoing), status `waiting_approval` / `modification_review` / `rejection_review`, whoever must act.
- `rejected_wo`, `draft_wo`: unchanged.
- Tests: `Zone9_CountsEveryVisibleRow`, `Phss_FiltersByFieldWorkingArea`, `Regulator_IsScopedToItsOwnDepartments` updated; `InReview_ReadsOnlyTheLatestStage` replaced by `InReview_CountsTheReviewForEveryoneInScope_NotOnlyMyTurn`.

**FE (from the ticket):** call `GET …/overview` again after Create / Approve / Reject / Modify.

### WO-T45: Level 1 Layer 1 approve skips the Layer 2 Manager (PHI-3234)

**Report ([PHI-3234](https://digiitphi.atlassian.net/browse/PHI-3234), High, To Do):** OSF Senior sets a 2-layer flow (Senior → Manager) on `0189/WO/PO/2026` and approves. The WO is `approved` at once; the OSF Manager gets no Approve action.

**Checked (`phi-dev`):** `WorkOrderApprovalService.Target.cs` `ApproveTargetAsync`: a Level 1 / 2 approve by the Senior sets `approved` at once (`current_layer = 1`) and closes the Level process. The Layer 2 Manager acts at Level 1 / 2 only on a Senior Modify (`modification_review`) or Reject (`rejection_review`). This is the WO-T10 / WO-T15 design (`02` section 8.1a).

**Result:** not a bug. QA comment 30 Nov: "INVALID (as discussed with team)"; QA test cases and automation follow this rule. No code change.

**Docs fixed:** `09-ScenarioTest.md` Test #1 and #1.1 said the Senior approve goes to Layer 2 and the Manager approves; Test #2.5 said the Manager can modify after a Senior approve. All three now follow the code.

**Open:** close the Jira ticket (status To Do). QA also asks about the dev route "WO Project PHSS (dev 27 Nov)" with OSF users: data, confirm separately.

### WO-T46: Level 1 N3 only to the Set Approval Flow holders (PHI-3388)

**Report ([PHI-3388](https://digiitphi.atlassian.net/browse/PHI-3388), Medium):** WO `0242/WO/PO/2026` enters Level 1 OSF; only `PHI.WO.GM` gets N3 "Incoming Work Order Request". OSF Senior gets nothing, but sees Set Approval Flow / Approve.

**Rule (QA comment 30 Nov, "as discussed with team"):** N3 goes to the users of the Level department who hold Set Approval Flow (278) in casbin (TD40). Senior and Manager get "Work Order Approval Request" after the flow is set, when the WO reaches their layer. Level 2 is the same with N13. QA checked `0243`–`0248` on dev; automation `@phantomWebWorkOrderLv1-001` passes.

**Result:** not a bug. Jira is Done. No code change. `09-ScenarioTest.md` Test #1 now says who gets N3 and who does not.

**Note:** the Senior still sees Set Approval Flow / Approve without 278, because the backend checks the department, not the permission (TD39). This is the agreed rule.

### WO-T47: Modify does not change Request To and Field (user 1 Dec)

**Report (user; QA [PHI-3668](https://digiitphi.atlassian.net/browse/PHI-3668) 1 Dec, tagged "FE - Indana"):** after a Modify, `request_to` and the field stay the same on Detail Overview. The FE is not the cause: the BE drops both values.

**Checked (`phi-dev` `aa166a63`):**
- `WorkOrderFormService.Proposal.cs` `Overlay` copies every changed field into the proposal **except `request_to` and `field_id`**. The comment says "Fields a Modify cannot change are not copied" (`45ca02aa`, 26 Nov). No TD or gap records this rule.
- `ApplyProposal` also keeps `wo.RequestTo` (and the approval route) when it applies the proposal.
- The endpoint takes the same multipart form as Create (`04` section 10), so the FE sends both values. The BE drops them **with no error**: the response is 200, and the proposal, the Modification Comparison and the WO keep the old values.
- Dev DB: the newest `modified` histories (`0009/WO/PROJECTS`, `0214`–`0230/WO/PO`, `0152`) all have the old `request_to` / `field_id` in the snapshot.
- Side risk: `area_id` **is** copied, but `field_id` is not, and `ValidateReferencesAsync` checks only that the area exists, not that it belongs to the field (`areas.field_id`). A Modify to an area of another field saves an area that does not match the WO field.

**Origin (proof, checked 1 Dec):**
- Both rules came in one commit, `45ca02aa` (mnhafid with Claude, 26 Nov 02:30, PR #1548, WO-T11). The lines were never different: `git log -S` finds no other commit.
- The session log (`c41b7a35`, 25 Nov 18:31) shows Claude wrote them while doing "do all ticket now". The interface comment says "Request To, field, approvers, route, WO number and the Action Plan keys do not change". No user message in that session asked for this.
- No source asked for it: the WO-T11 row had no rule; `02` WO-3.3 says "the form opens with WO fields and Action Plan fields"; `04` section 10 says Modify sends "the same fields as Create". No TD or G row records the lock.
- So it was an implementation guess, and nobody flagged it as "to confirm".

**Why Request To is locked:** it sets the target department (Level 1), `schedule_kind` (project / simple), the route and the notifications. At Level 1 / 2 the WO already sits at the target department, so a new Request To has no meaning there.

**Decide (fix only if asked):**
- `field_id`: (a) editable on Modify (check working area like Submit, the area must belong to the field, and the Action Plan target well must be in the field), or (b) locked.
- `request_to`: (a) locked on every Level, or (b) editable at Level 0 only (re-compute `schedule_kind`; Level 1 not opened yet).
- Either way: a locked value that differs from the WO → 400 `<field> cannot be changed by Modify` (no silent drop), and the FE disables the input. Add the area-in-field check on Create / Draft / Modify.

**Recommended:** Request To locked (a); Field editable at Level 0 only, with the checks above; 400 for a locked value.

**Decided 1 Dec (TD55, user: "editing request_to and field it can change on modify"):** both can change on Modify. Built (staged, not built or committed):
- `request_to`: `Overlay` copies it; `ApplyProposal` writes it (no longer restores the old value) and sets `schedule_kind` again from it (`ScheduleKindOf`, the same rule as Submit: OSF / Projects = `project`, others `simple`). An unknown code → 400 (`ValidateRequestToAsync`, as Create).
- PR #1610 review (`9a0431ef`): a changed `request_to` at Level 2 → 400 `request_to can be changed only at Level 0 or 1`; a `request_to` of the requestor department → 400 `request_to cannot be the requestor department` (Modify and Submit).
- 2 Dec (user, after a Projects PIC submit with `request_to = projects` failed): the requestor department rule is **removed**. Only the Level 2 rule stays. Staged in `.worktrees/phi-3668-request-to-own-dept` (branch `fix/PHI-3668-request-to-own-department`): `EnsureNotRequestorDepartmentAsync` deleted from Submit and Modify; test renamed `Modify_RequestTo_OnlyAtLevel0Or1_RequestorDepartmentAllowed`.
- 2 Dec, PR #1614 review (AgieAja, Medium): such a WO never showed in Incoming / `received_wo`, because both filters dropped WOs of my requestor department (G17; dev had 9: 4 at Level 1, 5 at Level 0). Fixed as the review proposed (TD57): `WorkOrdersService.GetListAsync` Incoming and `GetOverviewAsync` Received keep the requestor-department exclusion only on the approver / PIC path. Test `OwnDepartmentWorkOrder_IsIncomingFromLevel1_AndCountsOnce`. Release PR #1613 needs the same commit.
- `field_id`: `Overlay` copies it; `ApplyProposal` writes it. `ValidateFieldChangeAsync`: the new field must be in the working area of the old field; a WO with an Action Plan → 400 `field_id cannot be changed on a work order with an Action Plan` (its target well is in the old field).
- Area in field (Create, Draft, Modify): `ValidateAreaAsync` → 400 `area_id '…' is not in field_id '…'`.
- The change is a proposal like every other field: it reaches the WO only when the Modify is approved (or at once on a Self Modify / last-layer Modify, TD23 / TD51).
- Tests: `Modify_ChangesTheField_AndTheAreaOfThatField`, `Modify_ChangesTheRequestTo_AndTheScheduleKind`, `Modify_UnknownRequestTo_Is400`, `Modify_FieldRules`.

**Effects to know (not changed by this ticket):**
- Level 1 department = `request_to`. After a new Request To is applied, the **new** department owns Level 1: Incoming list, detail access, Transfer, Disposition. The copied Level 1 approvers of the old department stay in `work_order_approvers`.
- `schedule_kind` changes with it, so a `simple` WO moved to OSF / Projects becomes `project` (Create Project flow), and the reverse.
- QA case `0009/WO/PROJECTS/2026` (Projects → OSF at Level 1, then Disposition): with this fix the WO shows OSF and Southern; the disposition PICs and the project already made stay as they are.

### WO-T48: Work Order follows the department, not the working area (user 2 Dec)

- **Bug:** `GET /phantom-api/v1/work-order/phss/overview` = 404 for `mk.agung.sedayu`.
- **Cause:** `R3ComponentFilter` (FR-011) returns 404 "Not found" when the path or query names the other working area (`phss` / `pep`) than the active department's `organization.department_working_area`. The user has SDA 1 / SDA 2 departments (tied to one area) beside Projects. The WO handlers never return 404 and do not check permission seqs.
- **Decision (user):** "WO must depend on department" (TD58). The WO scope is already per department (Incoming / Outgoing / approver / PIC).
- **Reverted (2 Dec, user):** the cause is the environment config: `organization.department_working_area` is `[]` on Ocean dev and SDA 1 → PEP / SDA 2 → PHSS on the Pertamina env (`seed_org_structure.sql`; `oneoff_fix_sda_working_area_swap.sql` for an old swapped seed). PR #1616 reverts PR #1615. Release branch `release/20261130-wo-cross-area` had no PR.
- **Fix (reverted):** both WO route groups (`WorkOrdersEndpoint`, `WorkOrderAttachmentsEndpoint`) carry `AllowCrossAreaAccessAttribute`. Test `WorkOrderCrossAreaRouteTests.EveryWorkOrderRoute_AllowsCrossAreaAccess`.
- **Also seen on the user (`userict/mk.agung.sedayu.md`):** WO seqs 273–279 only in `Projects - WO`; no SDA WO role; `Super Admin` (130 seqs) has no WO seq; legacy roles (`Team Lead - …`, `Team Member - …`, `Manager - Project`) are read as fake departments by `SysRolePattern`.

### WO-T49: WO steps in My Task List and the badge (PHI-3819)

- **Bug (QA 3 Dec):** `phi.wo.po.senior` (0266/WO/PO/2026), `phi.wo.po.manager` (0267/WO/PO/2026, Level 0 Layer 2) and `phi.wo.osf.senior` (Level 1) got the N1 "Work Order Approval Request", but the Dashboard showed Need Approval 0 and an empty My Task List. `GET /my-task-badge` = `has_approvals: false`, `task_count: 0`.
- **Dev DB (3 Dec):** 0266/WO/PO/2026 is `waiting_approval`, Level 0 Layer 2; `PHI.WO.PO.MANAGER` is the copied approver of (0, 2, stage 1). So the WO waits for that user.
- **Cause:** WO-T23 built `BuildWorkOrderApprovalAsync` (`MyTaskListService.WorkOrder.cs`), but only `GET /my-approval-list` calls it. `GET /my-task-list` has no `work_order_approval` group and `ComputeBadgeAsync` does not count WOs.
- **Fix:** `MyTaskListResponse.work_order_approval` (same group and items as my-approval-list); `GetMyTaskListAsync` fills it; the badge counts it. The rule does not change: the user is a copied approver of (current Level, current Layer, newest stage) and the status is `waiting_approval`, `modification_review` or `rejection_review`.
- **Not in this fix:** Level 1 / 2 with no flow yet (the Level department can approve or Set Approval Flow, `WorkOrderActionRules.CanApprove`) is still not a task in the list. The badge cache keeps the old value until its TTL ends.
- **FE:** show the new `work_order_approval` group of `GET /my-task-list` on the Dashboard.
- **Test:** `MyTaskListWorkOrderTests` (not run yet).
- **PR:** [#1623](https://github.com/oceaninov/phantom/pull/1623) to `phi-dev` (3 Dec), commit `10589bab`.
- **API change (FE notified, 4 Dec):** new response group `work_order_approval` in `GET /my-task-list`; `GET /my-task-badge` has the same shape but now counts WO steps. No new request parameter. See `03` section 3.6 and Bruno `My Task List/Get My Task List.yml`.
- **Reopened by QA 6 Dec ("belum ada di my task list"). Check 7 Dec on the deployed dev API (`phantom-api.inproms.com`, PR #1623 merged 4 Dec):** `GET /my-task-list` as `phi.wo.po.senior` returns `work_order_approval` with 41 WOs (near_due 0268, 0269; 39 delayed). `GET /my-task-badge` = red, `task_count` 39, `has_approvals` true. So the BE is correct. The Dashboard does not show the new group yet: an FE task.
- **Bruno (7 Dec, staged):** real deployed responses (phi.wo.po.senior) in `My Task List/Get My Task List.yml` and `My Task List/Get My Approval List.yml` (new example "work order approval (PHI-3819)", `work_order` added to `approval_type`); the planned file `Get My Approval List (Work Order).yml` now has the real fields (`current_level`, `current_layer`, `delayed`, dd-MM-yyyy).
- **Check 16 Dec (user: "check WO bug that wo not show my task list"):** the PO part works on dev (`phi.wo.po.senior` 64 WO tasks, `phi.wo.po.manager` 41). The open part is the QA comment of 3 Dec (`phi.wo.osf.senior`): the "Not in this fix" case above. Dev DB: 12+ OSF WOs wait at Level 1 with 0 approvers (0331, 0322, 0321, ...), none in the OSF Senior's list (newest task 0246).
- **Fix 16 Dec (user: "fix it"):** `BuildWorkOrderApprovalAsync` also takes a `waiting_approval` WO at Level 1 / 2 with no approvers at that Level, for a user of the Level's department (Level 1 = `request_to` code or old name, Level 2 = `transferred_to_department`). Same rule as `WorkOrderActionRules.CanApprove`. A review status stays a copied-approver task. `MyDepartmentsAsync` moved to `WorkOrderConfig` (one copy for the WO list and the task list). The task list, the approval list and the badge share the builder.
    - Every user of the Level's department gets the task (as the approve button), not only the users with 278 who get N3.
    - Tests: 5 new in `MyTaskListWorkOrderTests`; task list + WO tests 280 / 280; full suite only the 27 known baseline failures.
    - Curl on dev 16 Dec (before = deployed, after = this branch): `phi.wo.osf.senior` WO tasks 20 → 50 (0331, 0322, 0321 in), badge `task_count` 20 → 39 (red = delayed); `phi.wo.po.senior` unchanged (2 + 62).
    - PR [#1702](https://github.com/oceaninov/phantom/pull/1702); Bruno [#280](https://github.com/oceaninov/phi-phantom-collections/pull/280) (docs note on My Task List / My Approval List). No response field change.

### WO-T50: One WO, one project (PHI-3821)

- **Bug (QA 3 Dec):** after the disposition PIC made a project from 0267/WO/PO/2026, the WO detail still showed Create Project. The PIC made a second project for the same WO.
- **Cause:** the code followed K15 (one WO, many projects). The detail gives `create_project` to a disposition PIC while the WO is `project_preparation`, `project_approval` or `on_going`. `POST /projects` checks the same and nothing more. A draft project keeps the WO in `project_preparation`, so the button stays.
- **Decision (user, 3 Dec):** one WO has one project. This replaces K15.
- **Fix:** a WO with a live project (not deleted, not canceled; the same filter as `WorkOrderProjectStatus.SyncAsync`) does not take a new one:
  - the detail does not give `create_project`;
  - the project prefill returns 400;
  - `POST /projects` with this `work_order_id` returns 400 ("Work order ... already has a project").
  - After the project is canceled, Create Project comes back.
- **Detail `project` (user, 3 Dec):** the WO detail has a new `project` object: the live project made from the WO, or null. Fields: `id`, `project_no`, `description`, `status`, `category`, `work_type`, `start_date`, `end_date` (dd-MM-yyyy), `is_simple_schedule`, `created_at`. When old data has 2 live projects, it shows the newest one.
- **Not in this fix:** the 2 projects that already exist on dev for 0267/WO/PO/2026 (cancel one by hand); no DB unique index, so 2 requests at the same time can still make 2 projects.
- **FE:** the button follows `actions` (no change). Show the `project` block on the WO detail (link to the project with `id`).
- **Test:** `WorkOrderFormTests.CreateProject_OneLiveProjectPerWorkOrder` (not run yet).
- **PR:** [#1624](https://github.com/oceaninov/phantom/pull/1624) to `phi-dev` (3 Dec), commit `41f7083a`.
- **API change (FE notified, 4 Dec):** new response field `project` in the WO detail; `actions` drops `create_project` while a live project exists; new 400 on the prefill and on `POST /projects` with `work_order_id`. No new request parameter. See `03` section 2.4.2 and Bruno (`Get Work Order Detail`, `Add Project`, `26 Get Work Order Project Prefill`).
- **Check 7 Dec on the deployed dev API:** 0267/WO/PO/2026 as `phi.wo.prj.senior`: `actions` = `[]`, `project` = PN03122026002 (draft); the prefill returns 400 "Work order 0267/WO/PO/2026 already has a project". Ready for QA. The 2 old drafts (PN03122026001, PN03122026002) still exist; cancel one.

### WO-T51: Modify modal blank (PHI-3820, FE)

- **Bug (QA 3 Dec, reopened 6 Dec):** `phi.wo.po.senior` (0266/WO/PO/2026) and `phi.wo.po.manager` (0267/WO/PO/2026) click Modify. The modal shows only the header, Cancel and Submit. Console: `TypeError: Cannot read properties of undefined (reading 'length') at remainingFileCount`.
- **Cause:** WO-T30 (user 29 Nov, PR #1610 merged 1 Dec, commit `d708ebd0`) removed `attachment` / `attachments` from the WO detail. The FE Modify form still reads the file count from the detail, so `attachments` is undefined and the form stops.
- **Check 7 Dec on the deployed dev API:** the detail of 0267/WO/PO/2026 has no `attachments` key. As decided.
- **Fix (BE, 7 Dec):** the FE repo is not available here (GitHub 404 for `oceaninov/phantom-fe`), so the BE gives the fields back. The WO detail returns `attachments` again (the live files, oldest first; always a list, `[]` when none) and `attachment` (the first file or `null`). Item fields: `id`, `file_name`, `file_url`, `file_size`, `file_type`, `description`. This reverses WO-T30 for these 2 fields. Branch `fix/PHI-3820-wo-detail-attachments`, staged. Test: `WorkOrderFormTests.Detail_Attachments_IsAListEvenWithoutFiles` (not run yet).
- **FE (advised, not required):** use `files ?? []` in `remainingFileCount`, so a missing field cannot break the form again.
- **Lesson:** a removed response field is an API change. The FE must get a note (see the 4 Dec process decision in `01`).

### WO-T52: Action Plan keys in Create Work Order (Bruno vs Figma vs code)

- **Check (7 Dec, user request):** Create Work Order (simple schedule) against Figma "Input Parameter" (node `18806-110894`, `04` section 12) and against `phi-dev` code (`WorkOrderForm.cs`).
- **Code today:** 5 multipart keys, each a JSON string: `artificial_lift_installation`, `choke_adjustment`, `sonolog_bjp_update`, `artificial_lift_update`, `well_test`. The backend checks only that the value is valid JSON. It does not check the inner fields, the Figma required fields, or the key against `category`. The value is stored only in the history snapshot; the detail `action_plan` reads it back (Modify prefill, TD30). Create does not make a real Action Plan.
- **Gaps:**
  1. **No agreed JSON per key.** Bruno (Create / Save Draft / Update Draft) shows only `well_test` = `{target_well_id, start_date, end_date, contract_id, well_test_type_id}`. These names differ from the Action Plan API (`well_id`, `well_test.well_test_type`). The other 4 keys have no example.
  2. **Figma required fields are not checked** by the backend (Power; Production + Pressure for installation; Prime Mover for Gas Lift = Q46; Bean / Choke Setting, Potential Gain, Relation Gain, Compressor for choke).
  3. **Sonolog in PHSS:** Figma shows Sonolog, but the PHSS Action Plan has no `sonolog` (PEP only). A PHSS WO with `sonolog_bjp_update` cannot become a real Action Plan.
  4. **Choke differs per working area:** PHSS `compressor_id`, PEP `production_destination_id`. Figma shows the PHSS form only.
  5. **`04` section 12 was stale:** it said the AP link is not built. It is built (`ActionPlanWorkOrderLink`, WO-T21): Action Plan submit with `work_order_id`, one AP per WO, creator only.
  6. **WLI:** a Request To code, but no parameter form in Figma.
- **Proposal (Bruno + docs, 7 Dec):** each WO key uses the real Action Plan submit names, so the same JSON can go to `POST /well-surveilence/action-plans/{pep|phss}/submit` later. Common: `well_id`, `start_date`, `end_date` (dd-MM-yyyy). Body per key:
  - `well_test`: `well_test{ well_test_action: "schedule", contract_id, contract_number, well_test_type }`
  - `artificial_lift_update`: `artificial_lift{ activity_type: "adjustment", action_mode: "adjustment_schedule", method, prime_mover, power, bean, thp, flowline_pressure, casing_pressure, separator_pressure, spmfreq, pump_size, pump_displacement, pump_efficiency, stroke_length, pump_intake_depth, submerging }`
  - `artificial_lift_installation`: `artificial_lift{ activity_type: "installation", action_mode: "installation_schedule", method, prime_mover, power, owned_by, contract_number, production, pressure }`
  - `sonolog_bjp_update` (PEP): `sonolog{ fluid_level, pump_intake }`
  - `choke_adjustment`: `choke{ bean_setting_id, choke_setting, gas, oil, relation_gain, compressor_id (PHSS) | production_destination_id (PEP) }`
- **Done (staged):** Bruno Create / Save Draft / Update Draft use the proposal for `well_test`, and the Create docs list all 5 keys; `04` section 12 updated.
- **Decisions (user, 7 Dec):**
  1. Q46: no validation. Prime Mover is not required by the backend.
  2. No backend check of the required fields per key, and no check of the key against `category`. The backend keeps any valid JSON (today's code). The FE shows the Figma required marks.
  3. Sonolog on a PHSS WO: the FE hides it. No backend change.
  4. `well_test_action` for "Well Test Update": `schedule` or `update`, both are valid.
- **Result:** no backend change for WO-T52. The work is Bruno + docs (done, staged) and the FE note.
- **FE:** send the keys with the proposed names. The backend stores any JSON today, so the FE can switch now with no backend change.

### WO-T53: linked Action Plan in the WO detail and Create
`GET /work-order/{working_area}/{id}`, `POST /work-order/{working_area}`, `POST /work-order/draft[/{id}]` → new `linked_action_plan`
- **Why:** after the 2 calls (Create WO, then Action Plan submit with `work_order_id`), the WO detail gave no sign of the real Action Plan. `work_orders.action_plan_source` / `action_plan_id` were set, but the response did not show them. Seen on dev with `0270/WO/PO/2026` → Action Plan `7e67718a-cfae-4647-97b2-6b1621e97d3b` (9 Dec).
- **Business logic:** read `action_plan_source` (`pep` / `phss`) and `action_plan_id`; load that row from `pep_action_plan` / `phss_action_plan` (not deleted). Return `id`, `source`, `action_plan_type`, `record_state`, `approval_status`, `well_id`, `start_date`, `end_date` (dd-MM-yyyy), `work_order_number`. No link, unknown source or a deleted Action Plan = `null`.
- **Create / Draft (user, "also add on create work order"):** the form response (`WorkOrderFormResponse`) gets the same `linked_action_plan`. A new WO has no link yet = `null`; a returned WO with a linked Action Plan gives it back on save / submit. Picked as the smallest change (the user did not answer in 60 s); other readings left open: Create makes the real Action Plan in one call, or Create takes `action_plan_source` + `action_plan_id` to link an existing one.
- `action_plan` (the Create / Modify JSON) does not change.
- **Code:** `WorkOrderLinkedActionPlan.OfAsync` (one lookup), used by `WorkOrdersService.Detail.cs` and `WorkOrderFormService.ResponseAsync`; DTO `WorkOrderLinkedActionPlanDto`. Test `Detail_LinkedActionPlan_FromTheWorkOrderLink` (not run).
- **FE:** show the Action Plan link / status from `linked_action_plan`; open it with `source` + `id`. Use `action_plan` only for the Modify prefill.

### WO-T54: 5 more Request To codes
`GET /work-order/form-options`, `POST /work-order/{working_area}`, `POST /work-order/draft[/{id}]` → `request_to`
- **Why:** user 9 Dec: the Request To list must have Drilling, Sangasanga, SDA 1, SDA 2 and Tanjung Field. Dev had only 6 codes: `osf`, `projects`, `po`, `wli`, `phss_field`, `sangatta_field`.
- **Change (config only, no code):** `custom_configurations` `work_order.request_to` gets 5 entries. The backend reads the list from this row, so Form Options, the `request_to` check, Level 1 and the Incoming tab take the new codes with no code change.

  | Code | Receiving department (`users.department`) | Users on dev (9 Dec) |
  |---|---|---|
  | `drilling` | Drilling | 5 |
  | `sangasanga` | Sangasanga | 0 |
  | `sda1` | Subsurface Development Area 1 | 10 |
  | `sda2` | Subsurface Development Area 2 | 9 |
  | `tanjung_field` | Tanjung Field | 0 |
- **Schedule:** all 5 are simple schedule (`ScheduleKindOf`: only `osf` / `projects` are project based).
- **Seed:** `seed_work_order_config.sql`: one idempotent `UPDATE` per code. It adds the entry at the end of the list. A row that has the key already does not change.
- **Open:**
  1. No dev user has the department "Sangasanga" or "Tanjung Field". A WO to these codes has no Level 1 approver until such users exist. Confirm the department names (same gap as G33 for PHSS Field / Sangatta Field / WLI).
  2. Dev row still has `projects` → "Project", but users have "Projects". The WO-T34 `UPDATE` in the seed was not run on dev.
- **FE:** read the list from Form Options; do not hard-code it. If the FE keeps a fixed list, add the 5 codes.
- **WO number short names (10 Dec, user: "add drilling and well interventions"):** `work_order_department_short_names` had `Drilling` → DRILLING already, and `WLI` → WLI. Users carry "Well Intervention", so their WO Create got 400 "has no work order short name". Added `Well Intervention` → WLI (same counter as `WLI`). Seed: `seed_work_order_config.sql` (JSON_MODIFY + OPENJSON guard); dev DB updated 10 Dec.
- **Open:** `request_to` `wli` maps to "WLI", but users carry "Well Intervention". The Incoming tab and Level 1 find nobody for `wli` until the value is "Well Intervention".

### WO-T55: names next to the ids in the WO detail `action_plan`
`GET /work-order/{working_area}/{id}` → `action_plan.<key>`
- **Why:** FE 11 Dec (file `WO_ACTION_PLAN_DETAIL_API_CHANGES.md`): the detail page shows an Action Plan section. `action_plan` gives only ids, so the FE must call option lists to show names.
- **Today (checked on `phi-dev` 5e6be757):** `WorkOrderApprovalProcessBuilder.ActionPlan` returns the stored snapshot of the newest Submitted / Modified history row, as sent by the FE. No name is added. Dev WO `0273`–`0280/WO/PO/2026` have the same shapes as the FE file.
- **Asked fields and source:**

  | Key | New field | Source |
  |---|---|---|
  | all except `sonolog_bjp_update` | `well_name` | `wells.well_name` by `well_id` |
  | `choke_adjustment` | `choke.bean_setting_name` | `custom_configurations` `action_plan_bean_setting` |
  | `choke_adjustment` | `choke.compressor_name` | `compressor_strategies.name` (same as the Action Plan detail) |
  | `well_test` | `well_test.contract_no`, `contract_title`, `contractor_name` | `contracts` + `contractors` by `contracts.contract_id` (same as `ActionPlanPhssService.LoadContractAsync`) |
  | `well_test` | `well_test.well_test_type_name` | `custom_configurations` `action_plan_well_test_type` |
  | `artificial_lift_installation` (WHC) | `artificial_lift.whc_type_name`, `compression_type_name` | **No config.** `ActionPlanWhc` has fixed codes: `mobile` / `permanent`, `1` / `0.5` |
- **Proposal:** add the names at read time in the detail, not on save. The stored snapshot stays as the FE sent it, so the history diff does not change. A Modify that changes the well or contract shows the new name with no extra work (FE rule "do not keep names from an earlier save").
- **Rules:** keep every stored field. Unknown id, deleted row or missing config key = name `null` (no 400). `compression_type` is stored as text (`"1"`), but the Action Plan uses a decimal, so match `1`, `1.0`, `0.5`. Max 4 small lookups per detail.
- **No backend change for the installation key shape:** Create / Modify check only the key names (`WorkOrderForm`), and store the JSON as text. Old rows with `prime_mover` / `power` stay.
- **Decided 11 Dec (user):** WHC type / compression type labels: the FE maps the codes. `sonolog_bjp_update`: no names (FE option).
- **Built 11 Dec:** `WorkOrderActionPlanNames.EnrichAsync` (new), called in `WorkOrdersService.Detail.cs` after `ActionPlan`. Max 4 queries (configs, wells, compressor, contract + contractor left join). A plan with a duplicate JSON key is left as stored (no 500). A name the FE stored itself is replaced by the current lookup. Unknown / soft-deleted id or missing config key = `null`; no id = no field. Plan by Sonnet, build by Haiku, review by Fable (approve with nits; 2 fixed).
- **Differs from the Action Plan detail (kept):** a soft-deleted compressor / contract gives `null` (the AP detail shows the name); an unknown config key gives `null` (the AP detail shows the key).
- **Tests:** `WorkOrderActionPlanNamesTests` (7). All `WorkOrder` tests 195/195.
- **Curl 11 Dec (local WebApi, dev DB, `phi.wo.po.pic`):** `0273` choke (SEM-1700, Bean Up, Anggana Breakdown), `0274` well test (90920262, Vendor 2 September, kontrak-PEP-IDR-2, Regular Well Test), `0276` / `0277` / `0280` `well_name` SEM-8050, `0275` sonolog unchanged: all match the DB.
- **Side effect:** the local run registered its Quartz job / trigger rows in the shared dev store at startup (twice), although `Quartz:Enabled` is false. No job fired.
- **FE:** read the names from the detail; keep sending ids only on Create / Modify. Map `whc_type`, `compression_type`, method and ownership yourself. A `null` name = the id is unknown or deleted.

### WO-T56: Create WO makes the Action Plan; update of a WO Action Plan
`POST /work-order/{working_area}`, `POST /work-order/draft/{id}`, `POST /well-surveilence/action-plans/{pep|phss}/{id}/update` (new), `.../submit`, `.../draft`, list, detail
- **Why:** user 12 Dec: "make endpoint update action plan", "add source on action plan, source can from WO and from Well", "create wo add action plan as optional and set action plan as waiting_approval and when submit ... validate wo is approved", "only from source = wo action plan can update".
- **Decisions (user 12–14 Dec):**
  - `source` = `work_order` | `well`; existing rows = `well`, except plans a WO already links to (backfill, 14 Dec).
  - WO Create stages the AP: draft, `waiting_approval`, WO number, link. Save As Draft of a WO makes no AP.
  - AP submit of a WO draft needs the WO approved or an execution status, then the normal AP approval (TD48 auto-approve removed).
  - Update: POST `.../{id}/update` (not PUT), only `source = work_order`, any user who can see it, no new approval. Locked: type, well, WO number, AL activity type / method. `pic_id` / `pic_ids` ignored ("no pic edit", 14 Dec); empty notes keep notes; `well_test_action` not locked; refused in `modify_in_approval` / `reject_in_approval`.
  - Returned WO (Update Draft / Create with `id`) updates the linked AP with the update rules; WO Modify does not touch the AP.
  - Final WO reject (14 Dec, `db3940a6`): the plan gets `record_state = rejected` + `approval_status = rejected`, keeps `source = work_order`, its WO number and the WO link; it is final (update / Update Draft / submit with `draft_id` → 400; review, history, route, diff → 404); it shows in `view=history`. The TD45 return does not touch it (replaces the 12 Dec "back to a well draft").
  - `waiting_approval` shows `status = routing`; the `status=routing` filter does not change. `assigned_department` as is.
  - WO-draft submit does not lock the AL activity type / method (14 Dec). `artificial_lift_update` → `adjustment` confirmed.
- **Built (staged, not built or tested):** migration `20261212090000_AddActionPlanSource` (+ backfill); `ActionPlanWorkOrderLink` (`ForSubmitAsync`, `StageDraft`, `EnsureLocked`, `ReleaseAsync`); `ActionPlan{Phss|Pep}Service.Update.cs`; `WorkOrderFormService.ActionPlan.cs`; reject release in `WorkOrderApprovalService.Reject.cs`. Tests: `ActionPlanUpdateTests`, `ActionPlanApprovalTests.WorkOrderLink`, `WorkOrderFormTests`, `ActionPlanDeriveStatusTests`.
- **Review (3 rounds, Opus + Fable judges; formal state model I1–I8 holds):** no open must-fix. Fixed 14 Dec: the backfill UPDATEs run in `EXEC(N'...')`. Open: the caller's `users` row is read up to 3–5 times per request (pre-existing `ActionPlanVisibility.ResolveAsync` + WO form) → separate ticket.
- **API change:** see `04` section 17 and the release log `releases/release-2026-12-07/04-enhancement-action-plan-from-work-order.md`.
- **Flow (user 14 Dec):** the plan is made at Create WO (when needed) and updated at Finish Project (WO-8.1, PHI-3705 pop-up "Parameter update for finishing the information") with the actual results.
- **FE:** call the update from the Finish Project pop-up, only for `source = work_order`; "Submit" of a WO draft only after the WO is approved; read `action_plan_source` / `action_plan_id` from the WO Create response.

### WO-T57: the WO Action Plan follows the WO execution (TD61)
WO disposition (`WorkOrderApprovalService.DisposeAsync`), Create Project (`ProjectsService.ValidWorkOrderForProjectAsync`), AP final reject (PO review reject, Reject round), AP submit, AP update
- **Why:** user 14 Dec (in Bahasa Indonesia, quoted):
  - "WO akan completed apapun action plan statusnya misal reject action plan wo akan otomatis completed. atau project nya finish dan action plan done."
  - "ketika send disposisi action plan waiting approval kalau tidak perlu maka on schedule"
  - "Setelah project finish maka update action plan data (Update ini ketika action plan dari WO dan Project harus sudah finish)"
  - "when action plan reject, and project not created, wo still done and cannot create project"
  - "can create project when action plan record status = on_schedule"
- **Flow:** WO approved → disposition submits the AP → AP approved (`on_schedule`) → Create Project → Finish Project → WO `completed` → AP update (Finish Project pop-up). If the AP is rejected first: WO `completed`, no project.
- **Rules (decided):**
  1. **Disposition submits the AP.** In the same save as the disposition, a linked AP with `record_state = draft` is submitted with the submit rules: `RequiresApproval` → `waiting_review` (status `routing`); no approval → `approved` (status `on_schedule`). The submitter is the disposition user. A WO without an AP: no change.
  2. **No manual submit.** Submit with `draft_id` of a `source = work_order` plan → 400. Disposition is the only submit (user 14 Dec: "No, disposition only"). Replaces the WO-T56 rule "AP submit of a WO draft needs the WO approved".
  3. **Create Project waits for the AP.** For a WO with an AP, `POST /projects` with `work_order_id` → 400 until the AP is `submitted` and `approved` (`on_schedule` or `overdue`; changed by the PR review, see below). A WO without an AP: as now.
  4. **AP final reject completes the WO.** Any final reject (`approval_status = rejected`: PO review reject or an all-agree Reject round, user 14 Dec "Any final reject") moves the WO to `completed` (history row `completed`). The existing guard then refuses Create Project ("A project can be made only from a work order after its disposition; this work order is completed"). The project sync does not move a completed WO back.
  5. **WO completes whatever the AP status.** Finish Project completes the WO as now (`WorkOrderProjectStatus`); it does not wait for the AP.
  6. **Update only after Finish Project.** `POST .../{id}/update` → 400 until the WO has a live project with status `finished`. A rejected plan stays final (400, TD60).
- **Decided 14 Dec (user answers 01, 04):**
  - O1: "`StatusOnSchedule = \"on_schedule\"`". Create Project needs the AP `record_state = submitted` and `ActionPlanCommon.DeriveStatus(approval_status, start, end, today) == on_schedule` exactly: approved (not routing, not rejected) and the end date (start date when no end date) is today or later. An `overdue` AP → 400.
  - O4: "yes". The WO `completed` by an AP reject sends N19 `phantom_iac_wo_completed`, as a project finish does.
  - User 03: "project cannot exist without action plan approved and status in StatusOnSchedule".
  - User 01 follow-up: "will impact on param action on response detail wo. Right?" Yes. The `on_schedule` rule goes into one shared check, used in 3 places that must agree: WO detail `actions` `create_project` (`WorkOrdersService.Detail.cs` `CanCreateProjectAsync`), `GET` Work Order Project Prefill (same file, the prefill guard), and `POST /projects` (`ProjectsService.ValidWorkOrderForProjectAsync`). A WO completed by an AP reject loses `create_project` already (`AcceptsProjects` excludes `completed`).
  - O3a: "it should not happen. Because Project cannot Lives without action approved." So a Reject round on a `source = work_order` AP whose WO has a live project → 400 (the AP stays approved while the project lives). Modify of that AP: not covered by the answer; default: allowed (the AP stays approved until the Modify is approved).
  - O3b: "yes, no action". `on_schedule` is checked only at Create Project; an AP that becomes `overdue` while the project runs changes nothing.
  - O2: "it should not happen. wo and action plan link when endpoint create wo have action plan on request body." The link is made only by `POST /work-order/{working_area}` with an Action Plan key (also Create with `id` of a returned WO). `work_order_id` on `POST .../action-plans/{pep|phss}/submit` and `.../draft` → 400 (the WO-T21 / WO-T53 link path, test D19, is removed). Plans linked before this change stay linked.
- **Code points (checked 14 Dec on `phi-dev` 4aed7ba0):** `DisposeAsync` (`WorkOrderApprovalService.After.cs:106`) does not touch the AP; `ValidWorkOrderForProjectAsync` (`ProjectsService.cs:2027`) checks only the WO status, PIC and one live project; `WorkOrderProjectStatus.Derive` completes the WO only from projects; the AP update (`ActionPlan{Phss|Pep}Service.Update.cs`) has no project check; `ActionPlanApprovalRules.RequiresApproval` decides rule 1.
- **API change (when built):** `work_order_id` on AP submit / draft → 400 (O2); new 400 messages on AP submit, AP Reject round, Create Project, project prefill and AP update; WO detail `create_project` follows the AP; the disposition response does not change; the AP after disposition shows `record_state = submitted`. Update `08-Changes.md`, `04` section 17, Bruno and the release log.
- **FE:** remove "Submit" of a WO plan on the Well menu; Create Project follows the detail `actions` (`create_project` only when the AP is `on_schedule`); hide Reject of a WO plan while its project lives; show the update in the Finish Project pop-up only after the project is finished.
- **Built (14 Dec):** PR [#1682](https://github.com/oceaninov/phantom/pull/1682), commit `2c888f33`. Sonnet plan, Haiku coders, Opus + Fable judges (3 rounds). Extra from the review: Create WO runs the in-memory submit checks on the Action Plan key (well, dates, type detail, WHC rules, SRP / ESP PIC), because the disposition submits without them; the plan's `department_id` stays the requestor department; an old draft with no "Assign to" that needs approval gets `Production Operations` (default, not asked); R5 skips a WO with a live project (old data).
- **Test result (14 Dec):** `dotnet test` 6988 tests, only the 27 known baseline failures. Curl on a local WebApi with the dev DB, 23 steps, all as expected: full curl requests and responses in the description of PR #1682. Dev rows: WO `0311/WO/PO/2026` (choke plan, `on_schedule`, `create_project` shown) and `0312/WO/PO/2026` (well test plan rejected → WO `completed`, N19). R6 (Reject round while a project lives) is tested only in unit tests.
- **Follow-ups (separate tickets):** `ActionPlanApprovalService.ReviewAsync` cognitive complexity (pre-existing, above 15); index on `work_orders.action_plan_id`.
- **PR review (14 Dec, comment on #1682, 7 findings; user answers):**
  - Finding 1 (an `overdue` plan blocks the WO for ever: no path changes an approved plan's dates before a project): "Allow Create Project when overdue". R4 is now: plan `submitted` and `approval_status` `approved` (or null on old data). Message: "The action plan of work order {wo_number} must be approved before a project is made". Replaces O1.
  - Finding 3 (a finished project gave "project is running"): "Refuse, fix the message". R6 message: "Work order {wo_number} has a project; its action plan cannot be rejected" (finished counts).
  - Findings 2, 4, 5, 6, 7: "Fix all". The disposition re-checks the well and the PHSS well test contract (submit messages); a normal submit keeps the old review-request rule (decider = the creator), only the disposition names the submitter; the WO is found by `action_plan_id` only; the live-project rule reuses `HasLiveProjectAsync`; one constant `AlertDepartments.ProductionOperationsName`.
  - Consequence of finding 2: a WO whose well was deleted after Create WO cannot get a disposition; it stays `approved` until a Reject or Return of the WO.

### WO-T58: a WO Modify proposal loses the Action Plan (bug, 14 Dec)
`GET /work-order/{area}/{id}/modifications`, WO detail `action_plan`
- **Found:** FE curl of 14 Dec, WO `0318/WO/PO/2026` (id `8bdb978b-…`), Modify by PO Senior at 21:06. The comparison returns `action_plan.well_test`: before = the key JSON, after = `null`, `change_type` changed.
- **Cause (code, `phi-dev`):** `WorkOrderFormService.ProposeAsync` (`WorkOrderFormService.Proposal.cs:8-18`) builds the proposal from the last proposal snapshot or `FromWorkOrder(wo)`. `FromWorkOrder` has no `ActionPlan` (the WO row has no key JSON), and `Overlay` does not copy `ActionPlan`. So every Modify snapshot stores `"action_plan": null` (dev DB: the `submitted` row has the key, the `modified` row has null).
- **Effects:**
  1. The Modification Comparison shows the Action Plan as removed (`WorkOrderHistoryWalker.Fields` flattens `action_plan.*`).
  2. After the Manager accepts the Modify, the WO detail `action_plan` is null: `WorkOrderApprovalProcessBuilder.ActionPlan` (`:148-171`) reads the newest `submitted` or accepted `modified` snapshot.
- **Proposed fix:** the proposal carries the `action_plan` of the newest snapshot that has one (submitted or accepted modified) when the Modify does not change it. Tests: comparison shows the AP unchanged; detail keeps `action_plan` after an accepted Modify.
- **Status:** Fixed 14 Dec on PR #1682 (user: "fix now"). A proposal without a key keeps the applied version's `action_plan` (new `WorkOrderPlanHistory`, read once per request); the detail and the comparison treat old null snapshots as unchanged. Tests in `WorkOrderFormTests` / `WorkOrderHistoryTests`.

### WO-T59: the FE updates the Action Plan during a WO Modify (14 Dec)
`POST /well-surveilence/action-plans/{phss|pep}/{id}/update` called in the WO Modify flow
- **Found:** FE curl of 14 Dec: PO Senior calls `.../phss/f5592203-…/update` (plan of WO `0318`, `draft` / `waiting_approval`) while the WO goes to `modification_review`. Dev DB: the plan `updated_at` 21:06:33.987 = the Modify history row 21:06:33.547.
- **Problems:**
  1. The live plan changes before the Manager decides; a refused Modify leaves the new plan values.
  2. WO-T56 decision: a WO Modify does not touch the AP.
  3. WO-T57 R8 (PR #1682): the update needs the WO's project finished → this call gets 400 after the deploy.
- **Decision needed:** may a WO Modify change the AP?
  - No (recommended, matches WO-T56 / WO-T57): the FE stops calling `/update` in the Modify flow; the AP changes only at Finish Project.
  - Yes: the Modify body carries the Action Plan key, it is stored in the proposal (needs WO-T58), shown in the comparison, and applied to the plan only when the Manager accepts.
- **Decision (user 14 Dec): option A** — "option A then option B FE stop calling /update".
  - The FE sends the Action Plan key in the Modify body (`PUT /work-order/{area}/{id}`); it does NOT call `.../action-plans/.../update` in the Modify flow.
  - The key is stored in the proposal and checked at proposal time: WO without a plan → 400 (link only at Create); type / well / AL activity type + method locked; rejected plan → 400; the submit details and the overlap / AL mode / well test rules (plan excluded).
  - The comparison shows `action_plan.<key>` before / after. The live plan changes only when the proposal is accepted: Level 0 Manager approve (`POST /work-order/{id}/approve`), a Self Modify, or the requestor Manager's final approve at Level 1 / 2. A refused proposal (also X5) leaves the plan unchanged. Same key as the applied version → no plan write.
  - The plan update and the WO decision are saved in one save; an approve-time 400 saves nothing. What can still fail at approve: well deleted, a reference gone, an open modify / reject round on the plan, the plan deleted, another plan took the well / dates in between.
  - Curl on dev (WO `0319/WO/PO/2026`): Modify gas 10 → 25, plan stays 10, comparison shows 10 → 25, Manager approve → plan 25, detail `action_plan` gas 25.
- **Status:** Built on PR #1682 (`565eaa2f`), tests pass; curl on dev WOs 0319 and 0320.

### WO-T60: a WO draft plan does not reserve well / dates / mode (14 Dec)
- **Found:** FE curl 14 Dec: Create WO with a `choke_adjustment` key on well INDANA-WO (01-12..02-12-2026) → 400 overlap, because WO `0310`'s choke plan (draft, `waiting_approval`, 01-12..31-12-2026) held the dates.
- **Decision (user 14 Dec, "use 1"):** a plan with `source = work_order` and `record_state = draft` does not count in the overlap, the unique artificial-lift mode and the unique open well test checks (PHSS and PEP). The disposition runs the 3 checks again for its plan before it submits (plan excluded): the first disposition wins, a later one gets the same 400 and nothing is saved. Well drafts still reserve.
- **Curl on dev:** the same Create now gives 200 (WO `0319/WO/PO/2026`).
- **Status:** Built on PR #1682, tests pass.

### WO-T61: proposal-time checks; Modify of an approved WO (15 Dec)
- **Found:** scenario judge on PR #1682, 15 Dec.
    1. A Modify that changes only the WO dates is not checked: the plan key has no dates of its own, so the plan takes the new WO dates at the approve, and the reserve check fails there (400 at the Manager's approve).
    2. The WHC rules (PHSS and PEP) and the SRP / ESP rules (PEP) of the update are not run at proposal time: `compression_type = 2` passes the Senior and fails at the Manager's approve.
    3. A WO whose disposition the WO-T60 re-check refuses stays `approved`: no Modify, no Reject, and the disposition keeps failing.
- **Decision (user 15 Dec):** fix 1 and 2; for 3, "Option A": the Senior can Modify an `approved` WO.
- **Built:**
    - A Modify without a key whose effective plan body differs from the applied one (for example new WO dates) gets the same plan checks at proposal time as a Modify with a key. No new query: the request's shared history read is reused.
    - The proposal check runs the WHC rules (and the "SRP / ESP are PEP only" rule) on PHSS, and the WHC and SRP / ESP rules on PEP, with the same messages as the update.
    - `PUT /work-order/{area}/{id}` also accepts an `approved` WO (Level 1 / 2, before the disposition), from the Layer 1 user of the Level's flow. The Level's process opens again; the normal review follows (the Level's Manager, then the requestor Manager). A reject by the Level's Manager returns the WO to `approved` with the old values (not `waiting_approval`). The `modified` history row keeps `from_status = approved`.
    - WO detail `actions` in `approved`: `modify` for the Layer 1 user of the Level's flow.
- **Tests:** 5 new in `WorkOrderFormTests` (date-only overlap, WHC compression, approved WO accepted, approved WO refused, the stuck WO from refused disposition to disposition); 1 old assert changed (the Manager's second Modify after the approve is now 403, not 400).
- **Status:** PR #1682 `a95ce913`; full suite 7032, only the 27 known baseline failures. Curl on dev 15 Dec passed (31 requests; WOs `0323`, `0324` stuck then disposed, `0325` WHC); full run in the PR comment. Bruno #275 `a1096e5` (4 examples on Modify Work Order).

### WO-T62: the disposition PIC cannot see the WO Action Plan (15 Dec)
- **Found:** curl Test #7.3 on dev, 15 Dec, 2 runs (WO `0326/WO/PO/2026`, plan `91d9a0cc…`; WO `0327/WO/PO/2026`, plan `6f9e5c74…`).
    - The OSF PIC is the disposition PIC. The OSF PIC finishes the project, and the Finish Project pop-up shows the plan update.
    - `POST /well-surveilence/action-plans/phss/{id}/update` by the OSF PIC gives 400 "Action plan not found", before and after Finish.
    - The PO PIC (the plan creator) gets 200 on the same update.
- **Cause (checked in code and on the dev DB):**
    - A WHC installation plan needs approval, so PHI-2442 shows it only to its PICs (`ActionPlanPhssService.ApplyVisibility`; PEP has the same rule).
    - The PICs are: the creator, `pic_id`, `execution_pic_ids`, the plan PIC assignments, the well PICs and the approvers of a cycle.
    - The OSF PIC is none of these. On dev, plan `6f9e5c74…` has `created_by` = PO PIC, `pic_id` = null, `execution_pic_ids = []`, and 1 PIC assignment (the PO PIC).
    - `execution_pic_ids` comes only from the AP review request. The WO disposition (WO-T57) does not write the disposition PICs into the plan.
    - The OSF PIC has permission 153 (PHSS read), so the permission is not the cause.
- **Effect:** Test #7.3 "OSF PIC updates the AP in the Finish Project pop-up" fails. The FE gets "not found" for the plan of a WO the user just finished.
- **Fix options (not decided):**
    1. The WO disposition writes the disposition PICs into the plan's `execution_pic_ids`. One write in the disposition; the visibility rule does not change.
    2. The visibility rule also reads the disposition PICs of the plan's WO. No data change, but one more sub-query on every list.
- **Decision (15 Dec):** option 2. Option 1 does not last: the AP review approve writes the reviewer's list over `execution_pic_ids` (`ActionPlanApprovalService`), and old plans would need a backfill.
- **Built:** the PHSS and PEP `ApplyVisibility` filters also accept a user in `work_order_pics` (`assigned_from = disposition`) of a live WO whose `action_plan_id` / `action_plan_source` is the plan. Same SQL query, no extra round trip. The view permission still applies.
- **Tests:** 2 new in `ActionPlanApprovalTests`; Action Plan + Work Order tests 681 / 681; full suite 7104, only the 27 known baseline failures.
- **Status:** PR [#1695](https://github.com/oceaninov/phantom/pull/1695) (`216bfaca`). Curl on dev 15 Dec: full Test #7.3 on WO `0328/WO/PO/2026` (37 requests) passed; S28 (before Finish) = 400 "can be updated only after the project ... is finished", S32 (OSF PIC after Finish) = 200, S38 (OSF Manager, not a disposition PIC) = "not found". Run in the PR comment. No Bruno change (no request or response change).

### WO-T63: the Modification Comparison shows the Action Plan as raw JSON (21 Dec)
- **Found:** check 21 Dec, WO `0003/WO/OSF/2026` (`modification_review`, a PHSS Choke Adjustment plan; WO OSF Senior changed gas and oil from 10 to 100).
    - `GET /work-order/phss/{id}/modifications` returns one row `action_plan.choke_adjustment`, label "Action Plan - Choke Adjustment".
    - `before` and `after` are the JSON string the FE sent, with `well_id`, `bean_setting_id` and `compressor_id`. The row says only "modified".
    - `request_to` shows "Po" (a title case of the code `po`).
- **Spec (Notion "Work Order — API Spec (FE)", #15, read 21 Dec):** "before and after (display strings already formatted by BE, e.g. 28 Sep 2027, ABI BD; null when empty)". The FE counts the summary cards from `change_type`. The spec does not name the Action Plan rows; F4 (TD30, `03`) says one key per Action Plan field, `action_plan.<field>`.
- **Fix (built 21 Dec):**
    - One row per Action Plan field: `action_plan.{key}.{field}`; a nested object adds its name (`action_plan.choke_adjustment.choke.gas`). A plan value that is not a JSON object stays one row `action_plan.{key}`.
    - Label: "{Action Plan key in words} - {field in words}", `_id` dropped, acronyms in capitals (BJP, CHP, BSW, FLP, GI, SPM, THP, WHC, WHFP). Example: "Choke Adjustment - Bean Setting".
    - Values: dates "08 Dec 2026"; ids as names (well, compressor, contract no, bean setting, well test type; same lookups as the WO-T55 detail names); codes in words (`gas_lift` → "Gas Lift"); true / false → Yes / No; an id with no name keeps the stored value.
    - `request_to`: the department name from `work_order.request_to` (`po` → "Production Operations", the same as the detail `request_to_department`). An old row that holds a department name shows it as it is.
    - DB reads: the `work_order.request_to` row is read once per call (the visibility check used to read it too). The plan names cost one query per lookup kind (wells, compressors, contracts, the 2 config rows), only for `/modifications`, not for `/histories`.
- **Files:** `WorkOrderHistoryWalker.cs`, `WorkOrderActionPlanNames.cs` (`DisplayNamesAsync`), `WorkOrdersService.Histories.cs`, `WorkOrdersService.Modifications.cs`, `WorkOrderConfig.cs` (`TargetKeys`). Tests: 2 new in `WorkOrderHistoryTests`; 4 assertions moved to the field rows (`WorkOrderHistoryTests`, `WorkOrderFormTests`).
- **API change:** same response shape. The Action Plan rows change from one JSON row per key to one row per field. FE: no code change if it lists `fields[]` as given.
- **Review of #1738 (21 Dec):** the well name of `sonolog_bjp_update` showed the GUID (names loaded only for `KeysWithWell`). Fixed in `8bf7b1c2`: names for every plan key; the detail `EnrichAsync` unchanged. FE note confirmed: a changed plan key gives one `removed` / `added` row per field, so the cards count fields.
- **Tests:** WO + Action Plan 681 / 681; full suite 7496, only the 27 known baseline failures.
- **Curl (21 Dec, local WebApi on the dev DB):** WO `0003/WO/OSF/2026`: 10 Action Plan rows, Gas and Oil 10 → 100 `modified`, the rest `unchanged`, names "WO-INDANA-PHSS-FIELD", "Bean Up", "Compressor Indana"; `request_to` "Production Operations". WO `0325/WO/PO/2026` (Artificial Lift Installation): "Well Head Compressor", "WHC Type" "Mobile", `request_to` "Operation & Surface Facilities". `/histories` 200.
- **Status:** PR [#1738](https://github.com/oceaninov/phantom/pull/1738) (`6cdff396`), Bruno [#294](https://github.com/oceaninov/phi-phantom-collections/pull/294), release log `11-fix-wo-modification-comparison-display.md`.

### WO-T64: the Action Plan becomes "done" after the Finish Project update (21 Dec)
- **Flow (user, 21 Dec):** Finish Project of a project made from a WO that has an Action Plan → the FE opens the Action Plan modal → the user updates the values (`POST .../action-plans/{phss|pep}/{id}/update`) → the Action Plan is **done**. A later update is allowed and the plan stays done (user answer).
- **Before:** no column stored "done". `ActionPlanCommon.DeriveStatus` gave routing / rejected / overdue / on_schedule; a plan after Finish stayed on_schedule, then overdue. The filter `status=done` meant "end date passed" (same rows as overdue).
- **Decision (user, 21 Dec):** "add new status done"; stored in new columns (option "done_at", recommended).
- **Built:**
    - `phss_action_plan` / `pep_action_plan`: `done_at` (datetime), `done_by` (uniqueidentifier), nullable. Migration `20261221100000_AddActionPlanDone` (hand-written, small Designer like `AddUserPositionCategory`; snapshot has the 2 properties). No backfill.
    - The update with the finished-project rule (R8, the public endpoint) sets `done_at` / `done_by` the first time; a later update keeps the first time. The WO form path (a returned WO) never sets it.
    - Status: `done` when `done_at` is set, before routing / rejected / the date status (a done plan is never overdue).
    - List filter `status=done` = `done_at` set; `overdue`, `on_schedule`, `upcoming` exclude done plans. View `history` also lists done plans; view `ongoing` (default) no longer lists them.
    - Detail: new field `done_at` (`dd-MM-yyyy HH:mm:ss`, null when not done).
- **Tests:** 4 new in `ActionPlanUpdateTests` (PHSS done + first time kept, PEP done, not finished / WO form path not done, list filter and views), 1 new in `ActionPlanStatusFilterTests`.
- **Not in this ticket:** the detail shows empty numbers as `0.0`, so the modal sends zeros back (found 21 Dec; 77 live artificial-lift rows on dev have an empty `prime_mover`). Needs its own ticket.
- **Fix during the test run:** the `ongoing` view still listed done plans; now `ongoing` = submitted and not done (overdue stays in ongoing).
- **Tests:** Action Plan + Work Order 684 / 684; full suite on the PR branch 7501, only the 27 known baseline failures.
- **Status:** commit `eecbc249` added to PR [#1738](https://github.com/oceaninov/phantom/pull/1738) (user: "add to current PR"). `database update` not run (shared dev DB, needs the user's go-ahead), so no curl yet. Release log `12-enhancement-action-plan-status-done.md`.

### WO-T65: Finish Project updates the WO Action Plan and makes it done (21 Dec)
- **Decisions (user, 21 Dec):** (1) the Action Plan key on Finish is optional; (2) the value is a JSON object (same key and inner JSON as Create WO); (3) Finish Project makes the plan done; (4) the Action Plan update no longer needs a finished project (R8 removed).
- **"record_status = done" (decision 3):** built as the WO-T64 done (`done_at` / `done_by`, status `done`); `record_state` stays `submitted`, because lists, Create Project and the approval rules read `record_state = submitted`.
- **Request (`POST /projects/finish`):** `{ project_id, note, <one optional key> }`; keys `artificial_lift_installation | choke_adjustment | sonolog_bjp_update | artificial_lift_update | well_test`, each a JSON object read like Create WO (`WorkOrderFormService.PhssBody` / `PepBody`).
- **Rules:** more than one key, a key that is not an object, or a key when the project has no WO Action Plan = 400, before anything is written. The key updates the plan with the Action Plan update rules (no new approval; type, well, WO number and artificial lift activity / method locked; PICs not edited). The plan update and done are in the finish transaction: a 400 from the plan rolls the finish back. A plan that is not `submitted` (rejected with its WO) is not made done.
- **Response:** `data { project_id, status: "finished", action_plan: { id, source, status, changed_fields } | null }` (was no data).
- **Update endpoint:** R8 removed: an update before Finish (no project, in progress, canceled) is 200. When the WO's project is finished, the update still makes the plan done (first time only).
- **DB reads:** Finish +1 (WO link), the plan update's own reads only when a key is sent (the caller is read once and its id reused), +1 `FindAsync` only when no key was sent (with a key the plan is already tracked). Update: the old R8 query is replaced by one finished-project query, only while the plan is not done.
- **Tests:** `FinishProjectActionPlanTests` (SQLite, 5): key → update + done; no key → done, values unchanged; key without a WO plan = 400 and the project stays in progress; two keys / not an object = 400; locked field = 400 and the finish rolls back. `ActionPlanUpdateTests`: the 4 R8 tests now check "allowed, not done". Full suite 7693, only the 27 known baseline failures.
- **Limit:** the plan update checks plan visibility (PHI-2442). Until WO-T62 (PR #1695, open) is merged, a disposition PIC (OSF PIC) who sends the key gets 400 "Action plan not found"; without the key the plan is still made done.
- **Found in the curl (21 Dec) and fixed (`9dcfb8c2`):** the Create WO key has no `assigned_department`; the update set the plan's `assigned_department` to null (WO `0327` lost "Production Operations"; put back by the next update). `KeepCurrent` now keeps the plan's department when the body leaves it empty (PHSS and PEP); new test `Update_WithoutAssignedDepartment_KeepsThePlansDepartment`.
- **Curl (21 Dec, local WebApi on the dev DB, WO `0327`):** reopen (setup) → Finish with the key as the OSF PIC = 400 "Action plan not found" (WO-T62 limit; the finish rolled back) → Finish with the key as the PO PIC = 200, `action_plan.status` done, `changed_fields` `["artificial_lift.compression_type"]`, department kept. The first run (before the fix) took the plan from on_schedule to done (`done_at` 21-12-2026 16:13:41).
- **Tests:** WO + AP + Finish 695 / 695; full suite 7694, only the 27 baseline failures.
- **Status:** PR [#1752](https://github.com/oceaninov/phantom/pull/1752), Bruno [#294](https://github.com/oceaninov/phi-phantom-collections/pull/294), release log `13-enhancement-finish-project-action-plan.md`.

## 3. Jira Story map (25 Nov)

Source: Jira search `summary ~ "work order"` (114 issues: 30 Stories + 84 FE / BE / QA subtasks). Epic [PHI-2465](https://digiitphi.atlassian.net/browse/PHI-2465) "SSDP3", except PHI-3106 and PHI-3107 (no epic). **Mapped by title only**; read the Story text to confirm.

| Jira Story | Title | Jira status | WO ticket |
|---|---|---|---|
| [PHI-2992](https://digiitphi.atlassian.net/browse/PHI-2992) | Lv 0 - Overview Work Order | Dev In Progress (BE PHI-3010 Ready for QA) | WO-T00 |
| [PHI-3107](https://digiitphi.atlassian.net/browse/PHI-3107) | List Work Order (no epic) | To Do | WO-T00 |
| [PHI-2993](https://digiitphi.atlassian.net/browse/PHI-2993) | Lv 0 - Creating Work Order & Notification | Dev In Progress | WO-T01, T02, T04, T05, T06 |
| [PHI-2994](https://digiitphi.atlassian.net/browse/PHI-2994) | Lv 0 - Details Work Order - Overview & Notification (On Progress) | To Do | WO-T07 |
| [PHI-3106](https://digiitphi.atlassian.net/browse/PHI-3106) | Details Work Order - History (no epic) | To Do | WO-T08 |
| [PHI-2995](https://digiitphi.atlassian.net/browse/PHI-2995) | Lv 0 - Details Work Order - Attachment | To Do | WO-T09 |
| [PHI-2996](https://digiitphi.atlassian.net/browse/PHI-2996) | Lv 0 - Approve Flow | To Do | WO-T10 |
| [PHI-2997](https://digiitphi.atlassian.net/browse/PHI-2997) | Lv 0 - Approve - Reject by Lv 0 Layer 2 | To Do | WO-T12 |
| [PHI-2998](https://digiitphi.atlassian.net/browse/PHI-2998) | Lv 0 - Modify - Modify Work Order | To Do | WO-T11 |
| [PHI-2999](https://digiitphi.atlassian.net/browse/PHI-2999) | Lv 0 - Modify - Preview Lv 0 Layer 1 & Notification | To Do | WO-T11 |
| [PHI-3000](https://digiitphi.atlassian.net/browse/PHI-3000) | Lv 0 - Modify - Waiting for Review Lv 0 Layer 2 | To Do | WO-T13 (see G34) |
| [PHI-3001](https://digiitphi.atlassian.net/browse/PHI-3001) | Lv 0 - Modify - Approve Modify by Lv 0 Layer 2 | To Do | WO-T13 (see G34) |
| [PHI-3002](https://digiitphi.atlassian.net/browse/PHI-3002) | Lv 0 - Modify - Self Modify by Lv 0 Layer 2 | To Do | WO-T11 |
| [PHI-3003](https://digiitphi.atlassian.net/browse/PHI-3003) | Lv 0 - Modify - Reject Modify by Lv 0 Layer 2 | To Do | WO-T13 (see G34) |
| [PHI-3004](https://digiitphi.atlassian.net/browse/PHI-3004) | Lv 0 - Modify - Reject | To Do | WO-T12 |
| [PHI-3005](https://digiitphi.atlassian.net/browse/PHI-3005) | Lv 1 - Modal Set Approval Flow | To Do | WO-T15, WO-T16 |
| [PHI-3006](https://digiitphi.atlassian.net/browse/PHI-3006) | Lv 1 - Approve & Create Disposition | To Do | WO-T18 (+ Level 1 approve of WO-T10) |
| [PHI-3048](https://digiitphi.atlassian.net/browse/PHI-3048) | Lv 1 - Approve & Transfer Work Order | To Do | WO-T17 (+ Level 1 approve of WO-T10) |
| [PHI-3049](https://digiitphi.atlassian.net/browse/PHI-3049) | Lv 1 - Modify - Confirm Modify | To Do | WO-T11 |
| [PHI-3050](https://digiitphi.atlassian.net/browse/PHI-3050) | Lv 1 - Modify - Cancel Modify | To Do | WO-T13 |
| [PHI-3051](https://digiitphi.atlassian.net/browse/PHI-3051) | Lv 1 - Reject - Confirm Reject | To Do | WO-T12, WO-T14 |
| [PHI-3052](https://digiitphi.atlassian.net/browse/PHI-3052) | Lv 1 - Reject - Cancel Reject | To Do | WO-T14 |
| [PHI-3060](https://digiitphi.atlassian.net/browse/PHI-3060) | Lv 1 - Create Project - Project-Based (Detailed Project) | To Do | WO-T19, WO-T22 |
| [PHI-3054](https://digiitphi.atlassian.net/browse/PHI-3054) | Lv 2 - Set Approval Flow | To Do | WO-T15, WO-T16 |
| [PHI-3055](https://digiitphi.atlassian.net/browse/PHI-3055) | Lv 2 - Approve Flow | To Do | WO-T10 |
| [PHI-3056](https://digiitphi.atlassian.net/browse/PHI-3056) | Lv 2 - Modify - Confirm Modify | To Do | WO-T11 |
| [PHI-3057](https://digiitphi.atlassian.net/browse/PHI-3057) | Lv 2 - Modify - Cancel Modify | To Do | WO-T13 |
| [PHI-3058](https://digiitphi.atlassian.net/browse/PHI-3058) | Lv 2 - Reject - Confirm Reject | To Do | WO-T12, WO-T14 |
| [PHI-3059](https://digiitphi.atlassian.net/browse/PHI-3059) | Lv 2 - Reject - Cancel Reject | To Do | WO-T14 |
| [PHI-3053](https://digiitphi.atlassian.net/browse/PHI-3053) | All Levels - Export | To Do | WO-T24 (new) |

**WO tickets with no Jira Story:** WO-T03 (route layers), WO-T20 (number format), WO-T21 (Action Plan link), WO-T23 (my approval list), the Level 0 reject route `wo_reject_level_0` (TD21), bulk approve (part of WO-T10), and the Project simple schedule / Finish (02 WO-7.2, 7.3, 8.x).

**Differences (gaps in `02` section 1):** G34 closed (TD23, use Jira); G35 partly closed (Export #27, format open); G36 kept as is (TD24).


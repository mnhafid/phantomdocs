# Work Order: Figma screens for each endpoint

Made on 24 Nov. Source: Figma "PHI - Latest Design", page "Work Order" (links in `02-Knowledge.md` section 11). The endpoint numbers are from `03-Endpoint-Plan.md`.
Screenshots are in `img/endpoints/`.

**Updated 26 Nov to the built endpoints** (on `phi-dev` after PR #1548, plus PR #1552 open). All paths start with `/api/v1`. The path is `/work-order/...` (singular), not the planned `/work-orders/...`. The summary table of every endpoint and its screen is in section 13.

**Changed 27 Nov to the FE API spec** (Notion "Work Order — API Spec (FE)", branch `feat/PHI-2996-wo-fe-api-spec`, not merged yet). The detail-level endpoints now have the working area in the path: `/work-order/{working_area}/{id}/...` (`working_area` = `phss` / `pep` / `zone9`; only the value is checked). Modify is `PUT`, the attachment edit / delete are `PUT` / `DELETE`. New: the attachment list, Export, Modification Comparison. The FE numbers (Notion #1–#17) are in section 13.

---

## 1. Overview and list

![[WorkOrder/img/endpoints/01-overview-list.png|Overview and list]]

- **Endpoints:**
  - `GET /work-order/{working_area}/overview` (#1, `working_area` = `zone9` / `phss` / `pep`) gives the 6 cards: `total_wo`, `received_wo`, `in_review` (waiting for my approval), `submit_wo`, `rejected_wo`, `draft_wo` (my drafts).
  - `GET /work-order/{working_area}?flow_type=incoming|outgoing&search=&status=&recipient=&category=&field_id=&sort_column=&sort_order=&page=&page_size=` (#2) gives the table. `flow_type` is required: `outgoing` = the Outgoing tab, `incoming` = the Incoming tab (only after the Level 0 Manager approved). `search` looks in the WO number, the title and the description.
  - The "+ Create Work Order" button opens screen 2. It shows on the Outgoing tab only.
  - **28 Nov (WO-T25, PHI-3107):** each row has `can_approve` (bool) = the caller can approve this WO now, the same rule as the detail `actions` contains `approve`. The FE shows the bulk-approve checkbox ("Approve Selected", #3) only when it is true. After the Senior bulk-approves, the rows stay in the list (`waiting_approval` at the Manager) with `can_approve = false` for the Senior and `true` for the Manager.
- **What the screen shows:**
  - The first column "Description Work Order" shows the WO **title** (for example "Artificial Lift Installation Well - M-563"), not the scope of work. See our review of PR #1533, point 3.
  - The filter icons are on Description, Status, Recipient, Category and Field → the `search`, `status`, `recipient`, `category` and `field_id` parameters. The sort arrows are on Start Date, End Date, Created Date and Approve Date → `sort_column` = `start_date` / `end_date` / `created_date` (default) / `approve_date`, `sort_order` = `asc` / `desc`. Built (WO-T00).

## 2. Create Work Order form

![[WorkOrder/img/endpoints/02-create-work-order.png|Create Work Order]]

- **Endpoints:**
  - `GET /work-order/next-number` (#3) fills "Work Order Number". It is read-only, with the note "WO Number will automatically generate by system".
  - `GET /work-order/form-options` (#4) fills Request To (`request_to`), Budget Type (`budget_types`) and gives `categories_without_approval` (a category in this list needs no Approval Flow). The other lists (Category, Field / Area, Type of Service, RKAP, Production Impact) come from the existing master-data endpoints.
  - **Approval Flow field.** The Figma text says: "Search the title of approval flow then choose the desired title and the progress approval information will appear". Two calls:
    1. **Search the routes:** `GET /approval-routes?category=wo_approve_level_0&department_id={requestor department}&search={text}&status=active`. No new endpoint (#5 is this call). Since 26 Nov (TD34) the route categories are `wo_approve_level_0 / 1 / 2` and `wo_reject_level_0 / 1 / 2`, one route per department of the Level.
    2. **Show the progress after the user selects a route:** `GET /approval-routes/{id}` (this endpoint exists). For a WO route it must return, for each step:
       - Level (0) and Layer (1 Senior / Asst. Manager, 2 Manager);
       - the permission ID and the SLA;
       - the users who can approve, from the permission ID filtered by the requestor department (the `/users/by-permission/{id}?department=` logic).
    - The FE sends the selected `approval_route_id` (or `approvers[]`, which wins) with Save As Draft / Submit. At Submit, the backend copies the Level 0 steps into `work_order_approvers`. Only active users are copied. A route with no active Layer 1 user is refused (400).
  - `GET /users/by-permission/{id}?department=` (changed endpoint section 3.1), or a department user list, fills "WO PIC".
  - "Save As Draft" calls `POST /work-order/draft` (#6), or `POST /work-order/draft/{id}` (#7) for a saved draft. The body is **multipart/form-data** (arrays and objects as JSON strings). The draft then shows in the Outgoing tab of its creator only, and in the "Draft WO" card.
  - "Submit" calls `POST /work-order/{working_area}` (#8), with `id` for a saved draft. Result: `waiting_approval` at Level 0 Layer 1, or `approved` at Level 1 when the category needs no approval. N1 goes to the Layer 1 approvers.
  - Files: #6 / #7 / #8 can carry the files in the same multipart body. Modify (`PUT /work-order/{working_area}/{id}`) adds a new `file` as an attachment. `POST /work-order/{working_area}/{id}/attachments` (#12; max 5 files, 10 MB each; PDF, DOC, DOCX, XLS, XLSX, JPG, PNG).
- **Note:** the form has no "Function" field. The team doc adds Function for PHSS / Sangasanga / Sangatta / Tanjung Field. The Figma needs an update.

## 3. Work Order details (target department, Level 1)

![[WorkOrder/img/endpoints/03-details-level1.png|Details]]

- **Endpoints:**
  - `GET /work-order/{working_area}/{id}` (#10, Notion #6) gives the Notion fields: `created_by` { id, full_name }, `working_area`, `field` / `area` { id, name }, `rkap` { id, code }, plan and actual dates with `plan_duration` / `actual_duration`, `production_impact_type` + gas / oil, `lpo_potential`, `approval_process` (levels of the current cycle + `revision_cycles`), `approval_status` (the banner), `pics` { id, full_name, position }, `action_plan` (Modify prefill). No `attachment` / `attachments` (WO-T30): the files come from the Attachment list (Notion #7). It also gives:
    - the header: number, title, status badge;
    - `actions` = the buttons for this user now: `approve`, `set_approval_flow`, `modify`, `reject`, ~~`modification_decision`, `rejection_decision`~~ (27 Nov, TD42: the Manager gets `approve` + `reject` in `modification_review` / `rejection_review`), `transfer`, `disposition`, `create_project`. The FE shows a button only when its action is in the list. Export = `GET /work-order/{working_area}/{id}/export` (Notion #12, a PDF file). `reject` shows for the approver of the current step (27 Nov, TD41: no reject route needed), and for the Manager in a review state (29 Nov, TD50): `rejection_decision` in `rejection_review`, `modification_decision` (+ `modification_modify` for a Level 0 proposal) in `modification_review`; the modal calls Approve / Reject (TD42);
    - the Overview tab: Information, Classification, Record, Scope of Works, Location & Asset, Plan & Actual Schedule, Project Classification, Production Impact;
    - "Current Cycle Progress" = `approval_process.levels`, with the approvers for each step (Received Date, Action Date, Duration, Status, Remarks). Level numbers: Level 0 Layer 1 = 1 (Senior), Layer 2 = 2 (Manager), Level 1 = 3 (Target Department), Level 2 = 4;
    - "Approval History (All Cycles)" = `approval_process.revision_cycles`;
    - "Work Order PIC".
  - `GET /work-order/{id}/approvers?level=&layer=` (#22) gives the "2 Approvers" lists in the cycle table (default = the current step), with `full_name`, `position` and `sla_days`.
  - The buttons call `POST /work-order/{id}/approve` (#15), `PUT /work-order/{working_area}/{id}` (#17 Modify, Notion #14) and `POST /work-order/{working_area}/{id}/reject` (#18, Notion #13). Approve works on Level 0, 1 and 2.
- **Set Approval Flow (G38, built):** when the WO arrives at Level 1 (or Level 2 after a Transfer), the backend copies the newest active `wo_approve_level_1` (or `_2`) route of that department at once. Then the Senior sees Approve, Modify and Reject, as in the Figma. When the department has no such route, the detail gives `set_approval_flow`, and the Senior can still Approve. `POST /work-order/{working_area}/{id}/approval-flow` (#21, Notion #16) { `approvers`: [{ `level`, `sla_days`, `user_id[]` }] } (or { `approval_route_id` }) sets it. The Figma has no window for it yet.
- **Step labels:** the progress bar says "Level 1 Senior / Level 2 Manager / Level 3 Target Department". In our words these are Level 0 Layer 1, Level 0 Layer 2 and Level 1 Layer 1.

## 4. History tab

![[WorkOrder/img/endpoints/05-history.png|History]]

- **Endpoint:** `GET /work-order/{working_area}/{id}/histories` (#11, Notion #17): one array, oldest first, with two kinds of items. `activity` = one line (description, created_by, created_at), for example a transfer or a disposition. `submission` = an expandable row (number, `submission_type`, status / sub_status, action, action_by, remarks, `approvals[]` with received / action date and duration). Built types: `submission` and `modification`. Target-department readers do not see the Level 0 modify events. Each row has: submission date and type (Submission / Revision / Modification / New Project / Study Result), status, Submitted By, Rejected / Modified / Approved By, and Remarks. Event lines are included (draft created, transfer, disposition, study decisions).
- **Conflict with a decision:** rows 1–3 show a WO **rejected at Level 0** and then **resubmitted** ("Revision"). Our decision says a reject is final (after the reject route confirms it, TD34), and the requestor makes a new WO with a new number. There is no re-submit, so there is no "Revision" row. The Figma needs an update.

## 5. Attachment tab

![[WorkOrder/img/endpoints/06-attachments.png|Attachments]]

- **Endpoints:**
  - The list comes from `GET /work-order/{working_area}/{id}/attachments` (Notion #7): id, file_name, file_url, file_size, description, created_by, created_at, updated_at.
  - "Edit" (description) calls `PUT /work-order/{working_area}/{id}/attachments/{attachment_id}` (#13, Notion #8) { `description` } (mandatory, max 255).
  - "Delete" calls `DELETE /work-order/{working_area}/{id}/attachments/{attachment_id}` (#14, Notion #9) (soft delete).
  - Not on a `rejected` / `completed` WO. Who may use the buttons is checked on the FE only (TD39).
- **Not in the Figma:** the tab has no "Add file" button. Endpoint #12 (`POST /work-order/{working_area}/{id}/attachments`) is not used by the Figma; Create and Modify send the file in their own multipart body.

## 6. Reject window

![[WorkOrder/img/endpoints/07-reject-modal.png|Reject]]

- **Endpoint:** `POST /work-order/{working_area}/{id}/reject` (#18, Notion #13) { `remarks` } (mandatory, max 500). By the Layer 1 or Layer 2 approver of the current step, on Level 0, 1 or 2.
- **What happens (27 Nov, TD41):** a Senior reject is not final: the WO goes to `rejection_review` at the Manager (next layer) of the same Level, N11 to the Manager. The banner `approval_status` shows `rejected` (the Senior, the remarks) at once. A reject by the Manager (the last layer) is decided at once (N6 / N12): at Level 0 the WO is `rejected` at Layer 0 and returned to the requestor with the same number (TD45, replaces the `draft` of TD43; detail `actions` `edit` / `submit` for the requestor, who edits and submits again); at Level 1 / 2 it is `rejected` (final, no actions). No reject route is used.
- ~~**What happens (TD34):** the reject is not final yet. The users of the Level's `wo_reject_level_N` route (department of that Level) get the WO in `rejection_review` (N11). With no route, or no active user, the result is 400 and the detail hides Reject.~~
- **The same window shape is used for the Manager's decision:** "Yes, Reject / No, Cancel" → `POST /work-order/{id}/rejection/decision` (#20) { `decision`: `confirm` | `cancel`, `remarks` }. confirm → `rejected` (final, N6 / N12). cancel → back to `waiting_approval` at the Senior ("Rejection Cancelled" notification), banner `rejection_not_accepted` (the Manager, the remarks). **27 Nov (TD42): removed; the Manager uses Approve (`POST /work-order/{id}/approve` or bulk #3) / Reject (#13).**

## 7. Transfer Work Order window

![[WorkOrder/img/endpoints/08-transfer-modal.png|Transfer]]

- **Endpoints:**
  - `GET /work-order/{id}/transfer-options` (#23) fills "Select Department" (`departments`) and gives `sub_units` (PE / PO / RAM / WO-WS).
  - `GET /users/by-permission/{id}?department=` fills "Select PIC" (users of the selected department).
  - "Submit Transfer" calls `POST /work-order/{working_area}/{id}/transfer` (#24, Notion #11) { `department`, `sub_unit?`, `pic_ids?`, `notes?` }. Only `approved` at Level 1, once. → `waiting_approval` at Level 2 (N13, N14).
- **Built now:** `sub_unit` and `pic_ids` are both optional until the conflict below is decided.
- **Answers an open point:** the Figma **has a PIC field, and it is mandatory**. The team doc decision does not list PIC, and it adds a sub-unit (PE / PO / RAM / WO-WS) that the Figma does not show. Decide: department + PIC + sub-unit, or department + PIC only?
- **Notes** are optional in the Figma. This agrees with the decision.

## 8. Create Disposition window

![[WorkOrder/img/endpoints/09-create-disposition.png|Disposition]]

- **Endpoints:**
  - "Work Type" values: `abibd`, `abinbd`, `abo_routine`, `abo_non_routine` (config `work_order.disposition_work_types`). The rules: ABI/BD only for Projects and PO, ABI/NBD only for OSF, ABO Routine and ABO Non Routine for all departments. The backend refuses a work type that the department may not use.
  - "Assign PIC Member (Internal)" (one or more): the users of the Level department.
  - "Send Disposition" calls `POST /work-order/{working_area}/{id}/disposition` (#25, Notion #10) { `work_type`, `pic_ids[]` (min 1), `notes?` }. Only `approved` at Level 1 / 2. → `project_preparation` (N15 to the PICs and the requestor).
- **Notes:** this frame has no Notes field, but a later frame of the same flow has "Notes (Optional)", as the team doc says.

## 9. Approve confirmation window

![[WorkOrder/img/endpoints/10-approve-confirmation.png|Approve]]

- **Where:** Details page → the green **Approve** button (top right). It shows for an approver whose step is the current one, with status Waiting Approval.
- **The window:** "Approve Work Order? Are you sure you want to approve this Work Order? It will be sent to Manager." It has Cancel and Approve buttons. There is no Remarks field.
- **Endpoint:** `POST /work-order/{id}/approve` (#15) { `remarks?` } (max 500; the window has no field, so the FE sends none). The same window is used at every step (Level 0 Layer 1 and 2, Level 1 / 2 Senior). The text changes for each step ("sent to Manager", "sent to target department", …).
- **Two users at the same moment:** the second approve gets **409** ("This work order was changed by another user at the same time; reload it and try again"). The FE reloads the detail.
- The **Reject** button on the same header opens the window in section 6.

## 10. Modification Comparison window (approve or reject a change)

![[WorkOrder/img/endpoints/12-modification-comparison.png|Modification Comparison]]

- **Where:** Details page of a WO in **Modification Review** → "View Changes". The Figma has this window for several actors: Senior Requestor, Manager Requestor, Senior Target Dept (Level 1) and Manager Target Dept (Level 1).
- **The window shows:**
  - before (as submitted) vs after (last modified by …), with the dates;
  - counts of total, added, removed and modified fields;
  - a version picker ("#3 · Modified by … · date");
  - the tabs All / Added / Removed / Changed / Unchanged;
  - the table Field / Before / After;
  - **Reject** and **Approve** buttons.
- **Endpoints:**
  - The change itself is sent by "Modify" → `PUT /work-order/{working_area}/{id}` (#17, Notion #14), multipart, the same fields as Create (no `approvers`), with `remarks?` and an optional new `file`. Level 0 Layer 1 → a proposal for the Layer 2 Manager (N5). Layer 2 → Self Modify (applied and approved). Level 1 / 2 → a proposal for the Level's Manager.
  - The data comes from `GET /work-order/{working_area}/{id}/modifications` (Notion #15): the modifications, latest first, each with `revision_number`, `modified_by`, `modified_at`, `submitted_at` and `fields[]` { field, label, before, after (display strings), `change_type`: added / removed / modified / unchanged }. The FE counts the cards from `change_type`.
  - The buttons call `POST /work-order/{id}/modification/decision` (#19) { `decision`: `approve` | `reject`, `remarks?` }: **27 Nov (TD42): removed; the Manager uses Approve (`POST /work-order/{id}/approve` or bulk #3) / Reject (#13).**
    - The **Level 0 Manager** approves the Senior's change (applied, the WO goes to Level 1), or rejects it (dropped, back to Level 0 Layer 1).
    - The **Manager of the target department** approves the Senior's change, or rejects it (the change is dropped, and the WO goes back to the Senior).
    - The **Manager of the requestor department** ("Modification OK?") approves (the change is copied into the WO, and the status becomes Approved), or rejects (the change is dropped, and the status becomes Approved with the old values).

## 11. Project Approval (Project Monitoring)

![[WorkOrder/img/endpoints/11-project-approval.png|Project Approval]]

- **Where:** Project Monitoring → Project Details of the project that the PIC made from the WO. The Project Number / AFE = the WO number (5422/WO/PROJECT/2026).
- **Who:** the Manager of the target department (in the Figma: "Hartono, Manager (Target Dept Lvl 1)"). The "Project Approvers" table shows the requestor (PIC) as Submit and the Manager as Waiting Approval.
- **Buttons:** Cancel / Reject / Modify / Approve. The footer says: "Review this project: Reject, Modify or Approve. Finish appears after you approve it."
- **Endpoints:**
  - The "Create Project" form (Level 1 / 2 PIC) is filled by `GET /work-order/{id}/project-prefill` (#26): description = WO title, project number = WO number, category `other`, `work_type` from the disposition, field, area, RKAP, WBS, department, `schedule_kind` (detail / simple), PICs.
  - "Create Project" = the existing `POST /projects` with `work_order_id`. Only a disposition PIC of the WO or a user of the department of its current Level (the detail gives `create_project`); anyone else gets **403**. Allowed in `project_preparation`, `project_approval` and `on_going` (one WO, many projects). WBS is optional.
  - Submit and approval: the existing `POST /projects/submit` and `POST /projects/approval`. The WO status follows its projects: a submitted project → `project_approval`; approved (in progress) → `on_going`; returned (revise) → back to `project_preparation` when no other project is live; every live project finished → `completed`.
  - Notifications (in-app only, PR #1552): the approvers get the in-app request but **no email**. "Revise" sends N18 to the project PICs and creator. `completed` sends N19 to the requestor and the Senior Officer.
  - An Action Plan WO skips this step (not built, needs WO-T21).
  - Project Details shows the WO and its Action Plan from `GET /projects/{id}` (`work_order`, `action_plan`). See section 16.

## Where each approve and reject happens

| Who | Step | UI | Endpoint |
|---|---|---|---|
| Senior / Manager of the requestor department | Approve or reject the submitted WO | Details page buttons → section 9 / section 6 | #15 / #18 |
| Senior of the target department | Approve the WO, or ask for Modify / Reject | Details page buttons → section 9 / section 6 (flow copied at once; Set Approval Flow only when the department has no route) | #15 / #17 / #18 / #21 |
| Manager of the requestor department | Approve or reject a Level 0 Senior's change | Section 10 | #19 |
| Manager of the target department | Approve or reject a change | Section 10 | #19 |
| Manager of the requestor department | "Modification OK?" | Section 10 | #19 |
| Manager of the same Level (TD41) | Confirm or cancel a rejection ("Yes, Reject / No, Cancel") | **Not in the Figma** (one reject step only) | #20 |
| Manager of the target department | Approve or reject the WO project | Section 11 (Project Monitoring) | `POST /projects/approval` |

## 12. Input Parameter: the Action Plan window inside Create Work Order (simple schedule)

Figma section "Input Parameter" (node `18806-110894`), part of "Level 0 Simple Schedule › Create WO". When the requestor selects a well category (for example Request To = Sangatta Field), Create Work Order opens an **"Action Plan"** window for the well parameters. Screenshots are in `img/input-parameter/`.

| Frame | Window | Fields (`*` = required) |
|---|---|---|
| WLI Parameter | **empty (marked "On progress")** | – |
| Well Test Update | ![[WorkOrder/img/input-parameter/02-well-test-update.png]] | Target Well*, Contract*, Well Test Type* (for example New Well), Start / End Date*; read-only last test values (U.Pres, CHP, Choke, WHFP, FLP, Q.Gas, Q.Gi, Q.Liquid, Q.Oil, Q.Water, BSW, Sand) |
| Artificial Lift Update | ![[WorkOrder/img/input-parameter/03-artificial-lift-update.png]] | Target Well*, Start / End Date*, Method* (Gas Lift), **Prime Mover\***, **Power\***; optional Bean, THP, Flowline Pressure, Casing Pressure, Separator Pressure, SPM/FREQ, Pump Size, Pump Displacement, Pump Efficiency, Stroke Length, Pump Intake Depth, Submerging |
| Artificial Lift Installation | ![[WorkOrder/img/input-parameter/04-artificial-lift-installation.png]] | Target Well*, Start / End Date*, Method* (TT/ESP), Prime Mover (**optional**), **Power\***; Post-Installation: Owned by (Rental), Contract Number, Production (BOPD)*, Pressure (Psi)* |
| Sonolog | ![[WorkOrder/img/input-parameter/05-sonolog.png]] | Target Well*, Start / End Date*, Fluid Level (m), Pump Intake (m) |
| Choke Adjustment | ![[WorkOrder/img/input-parameter/06-choke-adjustment.png]] | Target Well*, Bean Setting* (Bean UP), Start / End Date*, Choke Setting* (128/64); Production Impact: Potential Gain* (Gas / Oil), Relation Gain*, Compressor*, with a compressor-capacity warning |

- **Endpoints:**
  - The window's "Submit" / "Save As Draft" send the Action Plan with the WO: `POST /work-order/draft` / `POST /work-order/{working_area}` (#6–#8) take the Action Plan keys in the multipart body. The backend keeps the JSON in the history snapshot.
  - **Changed 14 Dec (WO-T56):** "Submit" (`POST /work-order/{phss|pep}`) also makes the real Action Plan from the key, in the same save as the WO: a draft with `source = work_order`, `approval_status = waiting_approval`. "Save As Draft" still keeps the JSON only. See section 17.
  - **Updated 7 Dec (WO-T52):** the separate AP link **is built** (WO-T21, `ActionPlanWorkOrderLink`): `POST /well-surveilence/action-plans/{pep|phss}/submit` with `work_order_id` links one AP to the WO (creator only, same working area).
- **Key per window and JSON (WO-T52 proposal: the Action Plan submit names):**

| Window | Multipart key | JSON |
|---|---|---|
| Well Test Update | `well_test` | `well_id`, `start_date`, `end_date`, `well_test{ well_test_action, contract_id, contract_number, well_test_type }` |
| Artificial Lift Update | `artificial_lift_update` | `well_id`, dates, `artificial_lift{ activity_type: adjustment, action_mode, method, prime_mover, power, bean, thp, … submerging }` |
| Artificial Lift Installation | `artificial_lift_installation` | `well_id`, dates, `artificial_lift{ activity_type: installation, action_mode, method, prime_mover, power, owned_by, contract_number, production, pressure }` |
| Sonolog | `sonolog_bjp_update` | `well_id`, dates, `sonolog{ fluid_level, pump_intake }`. **PEP only**: the PHSS Action Plan has no sonolog |
| Choke Adjustment | `choke_adjustment` | `well_id`, dates, `choke{ bean_setting_id, choke_setting, gas, oil, relation_gain, compressor_id }` (PEP: `production_destination_id`) |

- **No backend check (user, 7 Dec, WO-T52):** the backend keeps any valid JSON. It does not check the required fields or the key against `category`. The FE shows the Figma required marks. The FE hides Sonolog for a PHSS WO. `well_test_action` = `schedule` or `update`.
  - **Changed 14 Dec (WO-T56), Create only:** one key per WO (two or more → 400); the key sets `action_plan_type` and, for the two artificial lift keys, `activity_type` (another value → 400); `sonolog_bjp_update` on PHSS → 400; bad JSON → 400.
  - The last well test values come from the existing well / Action Plan read endpoints.
- **Prime Mover (open question Q46):** the Figma shows it **required for Artificial Lift Update (Gas Lift)** and **optional for Artificial Lift Installation (TT/ESP)**. Power is required in both. This agrees with the proposal in Q46: required for Gas Lift, optional for SRP / ESP.
  - **Closed 7 Dec (user):** no validation; Prime Mover is not required by the backend.
- **WLI:** the WLI parameter form is not designed yet.

---

## Endpoints with no screen in this file
| Endpoint | Why |
| --- | --- |
| #9 delete draft (`POST /work-order/{id}/delete`) | No Figma screen found. Built: own draft only, soft delete. |
| #16 bulk approve (`POST /work-order/{working_area}/approve`, Notion #3 "Approve Selected") | No bulk action in the Figma list (no checkbox column), but the FE spec has it. Built: { `ids[]` (1–100), `remarks?` } → `approved` + `failed[{ id, reason }]`. Check with FE whether it is still needed. |
| #21 Set Approval Flow (`POST /work-order/{working_area}/{id}/approval-flow`, Notion #16) | **Not in the Figma.** Built; needed only when the department has no `wo_approve_level_1 / 2` route. |
| #20 rejection decision (`POST /work-order/{id}/rejection/decision`) | **Not in the Figma.** ~~Built as the reject route round (TD34).~~ 27 Nov (TD41): the Manager of the same Level decides; cancel = banner `rejection_not_accepted` (Notion `approval_status`). **27 Nov (TD42): removed; the Manager uses Approve (`POST /work-order/{id}/approve` or bulk #3) / Reject (#13).** |
| #27 export (`GET /work-order/{working_area}/{id}/export`, Notion #12) | Built 27 Nov: a PDF (header, scope, production impact, PICs, approval steps, history). The Figma has the Export button only. |

## 13. Every endpoint and its screen (27 Nov, FE API spec)

Notion # = the number in "Work Order — API Spec (FE)". Status "Done" = on `phi-dev`; "Branch" = on `feat/PHI-2996-wo-fe-api-spec` (not merged).

| # | Notion # | Endpoint | Screen | Status |
| --- | --- | --- | --- | --- |
| 1 | 1 | `GET /work-order/{working_area}/overview` | Section 1 cards | Done |
| 2 | 2 | `GET /work-order/{working_area}?flow_type=…` | Section 1 table | Done |
| 3 | 5 | `GET /work-order/next-number` (the FE spec uses `/well-surveilence/action-plans/next-wo-number`) | Section 2 | Done |
| 4 | – | `GET /work-order/form-options` | Section 2 | Done |
| 5 | – | `GET /approval-routes?category=work_order_pep\|work_order_phss&department_id=…` (existing) | Section 2 Approval Flow | Done (no new endpoint) |
| 6 / 7 | – | `POST /work-order/draft`, `POST /work-order/draft/{id}` | Section 2 Save As Draft | Done |
| 8 | 4 | `POST /work-order/{working_area}` (multipart) | Section 2 Submit | Done |
| 9 | – | `POST /work-order/{id}/delete` | none | Done |
| 10 | 6 | `GET /work-order/{working_area}/{id}` (Notion fields + `actions`) | Section 3 | Branch |
| 11 | 17 | `GET /work-order/{working_area}/{id}/histories` (activity / submission items) | Section 4 | Branch |
| – | 15 | `GET /work-order/{working_area}/{id}/modifications` | Section 10 | Branch (new) |
| – | 7 | `GET /work-order/{working_area}/{id}/attachments` | Section 5 | Branch (new) |
| 12 | – | `POST /work-order/{working_area}/{id}/attachments` | none | Branch |
| 13 | 8 | `PUT /work-order/{working_area}/{id}/attachments/{attachment_id}` | Section 5 | Branch |
| 14 | 9 | `DELETE /work-order/{working_area}/{id}/attachments/{attachment_id}` | Section 5 | Branch |
| 15 | – | `POST /work-order/{id}/approve` | Section 9 | Done (409 on a parallel approve) |
| 16 | 3 | `POST /work-order/{working_area}/approve` { `ids` } | list "Approve Selected" | Branch |
| 17 | 14 | `PUT /work-order/{working_area}/{id}` (multipart) | Section 10 (the change) | Branch |
| 18 | 13 | `POST /work-order/{working_area}/{id}/reject` | Section 6 | Branch |
| 19 | – | `POST /work-order/{id}/modification/decision` | Section 10 | Done **27 Nov (TD42): removed; the Manager uses Approve (`POST /work-order/{id}/approve` or bulk #3) / Reject (#13).** |
| 20 | – | `POST /work-order/{id}/rejection/decision` | Section 6 (same window), not in the Figma | Done **27 Nov (TD42): removed; the Manager uses Approve (`POST /work-order/{id}/approve` or bulk #3) / Reject (#13).** |
| 21 | 16 | `POST /work-order/{working_area}/{id}/approval-flow` | not in the Figma | Branch |
| 22 | – | `GET /work-order/{id}/approvers?level=&layer=`, `GET /users/by-permission/{id}?department=` | Section 3, section 2, section 7 | Done |
| 23 | – | `GET /work-order/{id}/transfer-options` | Section 7 | Done |
| 24 | 11 | `POST /work-order/{working_area}/{id}/transfer` | Section 7 | Branch |
| 25 | 10 | `POST /work-order/{working_area}/{id}/disposition` | Section 8 | Branch |
| 26 | – | `GET /work-order/{id}/project-prefill` | Section 11 Create Project | Done |
| 27 | 12 | `GET /work-order/{working_area}/{id}/export` (PDF) | Details header | Branch (new) |
| – | – | `POST /projects` with `work_order_id`, `/projects/submit`, `/projects/approval` (existing, changed) | Section 11 | Done |
| – | – | `POST /well-surveilence/action-plans/{pep\|phss}/submit` with `work_order_id` | Section 12 | To do (WO-T21) |

---

## 14. Approval route keys and approver permissions (26 Nov)

FE question (26 Nov): are the WO approval route keys `work_order_phss` / `work_order_pep`? Which permission ID lists the approver users?

### 14.1 Route keys (category of `approval_routes`, TD38, 27 Nov)
The keys are **`work_order_pep`** and **`work_order_phss`** (changed 27 Nov; TD34 `wo_approve_level_*` / `wo_reject_level_*` is replaced).

| Category | When | Route department (`department_id`) |
|---|---|---|
| `work_order_pep` | Every Level, approve and reject, when the WO field is PEP | The department of the Level |
| `work_order_phss` | Every Level, approve and reject, when the WO field is PHSS | The department of the Level |

- The backend takes the category from the WO field (`fields.working_area`). A WO with no PEP / PHSS field gets 400 when it needs a route.
- Level 0: the requestor selects the route on the Create form (a `work_order_{pep|phss}` route of the requestor department).
- Level 1 / 2 (27 Nov, TD41: a reject uses no route): the backend takes the newest active route of that category of the Level's department.
- One department needs one active route for each working area it works in.

### 14.2 Permissions to fetch the route users
Fetch: `GET /users/by-permission/{permissionId}?department={department of the Level}`. The backend uses these IDs only to list users. It does not use them to allow or block an action (TD13). IDs 273–279 are in groups 31 "Work Order" and 32 "Work Order Approval" (`WorkOrderPermissions`). They are granted in the Retina ACL.

One approval layer (TD35, 27 Nov). The route has 1 layer, and its users have **277** (TD37). 276 is not used.

| Level | Route categories | Route layer users | `department` filter |
|---|---|---|---|
| Level 0 | `work_order_pep` / `work_order_phss` | **277** Approve | Requestor department |
| Level 1 | `work_order_pep` / `work_order_phss` | **277** Approve | Target department (Request To) |
| Level 2 | `work_order_pep` / `work_order_phss` | **277** Approve | Transfer or Disposition department |

Other user lists on the WO screens (the same endpoint):

| List | Permission | `department` filter |
|---|---|---|
| Requestor PICs (Create form, section 2) | **274** Create / Submit | Requestor department |
| Disposition PICs (section 8) | **275** Process | Department that does the work |
| Transfer PIC (section 7, optional) | **275** Process | Department that receives the WO |
| Who can Set Approval Flow (Level 1 / 2) | **278** Set Approval Flow | Department of the Level |
| Who can Transfer (Level 1) | **279** Transfer | Target department |
| All WO readers | **273** Read | – |

Notes:
- SYSROLEs (TD36): `{Dept} - WO - Modify` (273, 274, 275), `{Dept} - WO - Approval` (273, 277, 278, 279), `{Dept} - WO - Guest` (273). The existing department roles get the same sets.
- The route admin puts 277 on the one layer of each of the 6 routes.

### 14.3 Dev users that have WO permissions (checked 27 Nov)
Source: dev DB, `mock_auth_sessions` (stage `session`) of the `phi.wo.*` users (`06` section 4). Login is mock auth; the password is ignored. The permission seed `seed_work_order_permissions.sql` ran on dev on 27 Nov: 277 is now "Approve Work Order"; 276 is still in `permissions` ("Approve Work Order Layer 1").

| Username | Department | SYSROLE | WO SEQ | Use |
|---|---|---|---|---|
| `phi.wo.po.pic` | Production Operations | Production Operations - Modify - Member | 273, 274, 275 | Requestor / PIC |
| `phi.wo.po.senior` | Production Operations | Production Operations - Approval - Member | 273, 277, 278, 279 | Approver (route level 1 on dev) |
| `phi.wo.po.senior2` | Production Operations | Production Operations - Approval - Member | 273, 277, 278, 279 | Approver (`wo_reject_level_0` on dev) |
| `phi.wo.po.manager` | Production Operations | Production Operations - Approval Manager | 273, 277 | Approver (route level 2 on dev) |
| `phi.wo.osf.pic` | Operation & Surface Facilities | Operations & Surface Facilities - Modify - Member | 273, 274, 275 | Requestor / PIC |
| `phi.wo.osf.senior` | Operation & Surface Facilities | Operations & Surface Facilities - Approval - Member | 273, 277, 278, 279 | Approver (route level 1 on dev) |
| `phi.wo.osf.manager` | Operation & Surface Facilities | Operations & Surface Facilities - Approval Manager | 273, 277 | Approver (route level 2 on dev) |
| `phi.wo.osf.guest` | Operation & Surface Facilities | Operations & Surface Facilities - Read - Guest | 273 | Read only |
| `phi.wo.prj.pic` | Project | Projects - Modify - Member | 273, 274, 275 | Requestor / PIC |
| `phi.wo.prj.senior` | Project | Projects - Approval - Member | 273, 277, 278, 279 | Approver (route level 1 on dev) |
| `phi.wo.prj.manager` | Project | Projects - Approval Manager | 273, 277 | Approver (route level 2 on dev) |
| `phi.wo.sda1.pic` | Subsurface Development Area 1 | Subsurface Development Area 1 - Modify - Member | 273, 274, 275 | Requestor / PIC |
| `phi.wo.gm` | Production Operations | PO / OSF / Projects - Approval Manager | 273, 277 | Approver in 3 departments |

**Updated 27 Nov (TD37):** the 4 `Approval - Member` users now have 277 in place of 276 (`mock_auth_sessions`, 8 rows; `sql/seed_wo_test_users.sql` and `gen_wo_seed.py` changed the same way). `GET /users/by-permission/277?department=` now lists the Seniors and the Managers. Log in again to get the new ACL.

**Old dev WO routes (26 Nov, before TD38: old categories).** A route has no permission column: `approval_route_users` keeps the users (level + user). 277 only fills the user picker when the admin makes a route. The dev routes are curl-test routes with 2 levels (Senior, Manager), because the code in PR #1548 still uses 2 layers. They change to 1 level when the code moves to one layer (TD35).

| Category | Department on dev | Dev routes | Users (level) |
|---|---|---|---|
| `wo_approve_level_0` | Production Operations | 6 (curl) | `phi.wo.po.senior` (1), `phi.wo.po.manager` (2) |
| `wo_approve_level_1` | Operation & Surface Facilities | 6 (curl) | `phi.wo.osf.senior` (1), `phi.wo.osf.manager` (2) |
| `wo_approve_level_2` | Project | 6 (curl) | `phi.wo.prj.senior` (1), `phi.wo.prj.manager` (2) |
| `wo_reject_level_0` | Production Operations | 6 (curl) | `phi.wo.po.senior2` (1), `phi.wo.po.manager` (2) |
| `wo_reject_level_1` | Operation & Surface Facilities | 6 (curl) | `phi.wo.osf.manager` (1) |
| `wo_reject_level_2` | – | none | – |
| `work_order` (old, replaced by TD34) | Production Operations | 1 | the code does not read it |

**Dev WO routes for TD38 (made 27 Nov, PR #1556).** One route for each category and department. The route serves approve and reject on that Level. The users are copied from the newest old approve route of the department. The old `wo_*` routes above stay on dev, but the new code does not read them.

| Category | Department on dev | Title | Users (level) |
|---|---|---|---|
| `work_order_pep` | Production Operations | WO PO PEP (dev 27 Nov) | `phi.wo.po.senior` (1), `phi.wo.po.manager` (2) |
| `work_order_phss` | Production Operations | WO PO PHSS (dev 27 Nov) | `phi.wo.po.senior` (1), `phi.wo.po.manager` (2) |
| `work_order_pep` | Operation & Surface Facilities | WO OSF PEP (dev 27 Nov) | `phi.wo.osf.senior` (1), `phi.wo.osf.manager` (2) |
| `work_order_phss` | Operation & Surface Facilities | WO OSF PHSS (dev 27 Nov) | `phi.wo.osf.senior` (1), `phi.wo.osf.manager` (2) |
| `work_order_pep` | Project | WO Project PEP (dev 27 Nov) | `phi.wo.prj.senior` (1), `phi.wo.prj.manager` (2) |
| `work_order_phss` | Project | WO Project PHSS (dev 27 Nov) | `phi.wo.prj.senior` (1), `phi.wo.prj.manager` (2) |

---

## 15. Personal Dashboard: Need Approval and My Task List (PHI-3819, 7 Dec)

The Work Order steps that wait for the user show on the Personal Dashboard, in the existing widgets. No new WO screen.

- **Figma:** not checked. The Figma connector was not available on 7 Dec, and this file has no Dashboard frame for Work Order. The FE adds WO rows to the existing My Task List widget (OVERDUE / NEAR DUE / ON TRACK) and to the Need Approval card. Add the Figma node here when the frame is known.
- **Endpoints (all built, deployed on dev 4 Dec):**

| Widget | Endpoint | WO part | Status |
| --- | --- | --- | --- |
| My Task List (OVERDUE / NEAR DUE / ON TRACK) | `GET /my-task-list` | new group `work_order_approval` { `on_track`, `near_due`, `delayed` } | Done, PR #1623 |
| Need Approval card / bell count | `GET /my-task-badge` | WO steps counted in `task_count`, `has_approvals`, `color` (same response fields) | Done, PR #1623 |
| Upcoming approval list (date window) | `GET /my-approval-list?approval_type=work_order&start_due_date=…` | the same group; the default window starts today, so send a past `start_due_date` for delayed WOs | Done, WO-T23 |

- **Item fields:** `work_order_id`, `wo_number`, `title`, `urgency_level`, `requestor_department`, `status` (`waiting_approval` / `modification_review` / `rejection_review`), `current_level`, `current_layer`, `due_date` (dd-MM-yyyy), `days_overdue`.
- **Example responses** (deployed dev `phantom-api.inproms.com`, 7 Dec, user `phi.wo.po.senior`; lists cut to 1–2 items, the real list has 41 WOs: near_due 2, delayed 39):

`GET /my-task-list` (only the WO group shown):
```json
{
  "data": {
    "…other groups…": "…",
    "work_order_approval": {
      "on_track": [],
      "near_due": [
        {
          "work_order_id": "1ea2a923-5bda-4b8a-b56e-0d531a147e91",
          "wo_number": "0268/WO/PO/2026",
          "title": "WO-ORD-001",
          "urgency_level": "regular",
          "requestor_department": "Production Operations",
          "status": "waiting_approval",
          "current_level": 0,
          "current_layer": 1,
          "due_date": "07-12-2026",
          "days_overdue": 0
        },
        {
          "work_order_id": "1d2a192f-fb40-49c4-b3bf-0e01c9057f21",
          "wo_number": "0269/WO/PO/2026",
          "title": "WO-Manual-06-12-2026-001",
          "urgency_level": "regular",
          "requestor_department": "Production Operations",
          "status": "waiting_approval",
          "current_level": 0,
          "current_layer": 1,
          "due_date": "07-12-2026",
          "days_overdue": 0
        }
      ],
      "delayed": [
        {
          "work_order_id": "8c72e9bd-992e-49ee-828d-116628a709b1",
          "wo_number": "0112/WO/PO/2026",
          "title": "AUTO-WO-L0-1795949699794",
          "urgency_level": "regular",
          "requestor_department": "Production Operations",
          "status": "waiting_approval",
          "current_level": 0,
          "current_layer": 1,
          "due_date": "02-12-2026",
          "days_overdue": 5
        },
        {
          "work_order_id": "372b809e-20e3-4e81-8f4f-1831a1cec41b",
          "wo_number": "0120/WO/PO/2026",
          "title": "AUTO-WO-L0-1795950417193",
          "urgency_level": "regular",
          "requestor_department": "Production Operations",
          "status": "waiting_approval",
          "current_level": 0,
          "current_layer": 1,
          "due_date": "02-12-2026",
          "days_overdue": 5
        }
      ]
    }
  },
  "status": "success",
  "code": "",
  "message": "Get my task list succeed"
}
```

`GET /my-task-badge`:
```json
{
  "data": {
    "color": "red",
    "task_count": 39,
    "has_approvals": true
  },
  "status": "success",
  "code": "",
  "message": "Get my task badge succeed"
}
```

`GET /my-approval-list?approval_type=work_order&start_due_date=2026-01-01`:
```json
{
  "data": {
    "work_order_approval": {
      "on_track": [],
      "near_due": [
        {
          "work_order_id": "1ea2a923-5bda-4b8a-b56e-0d531a147e91",
          "wo_number": "0268/WO/PO/2026",
          "title": "WO-ORD-001",
          "urgency_level": "regular",
          "requestor_department": "Production Operations",
          "status": "waiting_approval",
          "current_level": 0,
          "current_layer": 1,
          "due_date": "07-12-2026",
          "days_overdue": 0
        }
      ],
      "delayed": [
        {
          "work_order_id": "d80e08f2-6c76-4f03-9b95-3704e46ed6a3",
          "wo_number": "0074/WO/PO/2026",
          "title": "Curl T21 1441",
          "urgency_level": "important",
          "requestor_department": "Production Operations",
          "status": "waiting_approval",
          "current_level": 0,
          "current_layer": 1,
          "due_date": "30-11-2026",
          "days_overdue": 7
        }
      ]
    }
  },
  "status": "success",
  "code": "",
  "message": "Get my approval list succeed"
}
```

- **Rule:** the user is a copied approver of the current Level / Layer (newest stage). A Level 1 / 2 WO with no approval flow yet is not in the list (the department users see it in Incoming).
- **Row click:** open the WO detail, `/work-order/{working_area}/detail/{work_order_id}/overview`. The item has no `working_area`; the FE can use the WO list or the detail of the id.
- **Bruno:** `My Task List/Get My Task List.yml`, `My Task List/Get My Approval List.yml` (example "work order approval (PHI-3819)"); real dev responses of 7 Dec (user `phi.wo.po.senior`).
- **QA state (7 Dec):** the BE returns 41 WOs for `phi.wo.po.senior`; the Dashboard does not show them yet (FE task, PHI-3819 reopened 6 Dec).

---

## 16. Project Details: Work Order and Action Plan (11 Dec)

- **Where:** Project Monitoring → Project Details of a project made from a WO.
- **Figma:** the "Project Details" sample shows only the WO number (Project Number / AFE = "5422/WO/PROJECT/2026"). The MoM of 6 Nov adds a **WO Number** field with a link to the WO (G4, WO-7.3). The Figma has **no Action Plan block** on Project Details. Ask design where to show it; the FE can reuse the Action Plan detail component.
- **Endpoint:** `GET /projects/{id}` (also the `POST /projects/{id}` update response). The old `work_order_id` and `wo_number` stay.
- **Backend:** phantom branch `feat/project-detail-wo-action-plan` (staged, not built or tested, no ticket yet). Release log: `releases/release-2026-12-07/03-enhancement-project-detail-work-order-action-plan.md`.
- **Bruno:** `Project/Get Project.yml`, examples "200 Project from a WO with an action plan" and "200 Project from a WO without an action plan" ([phi-phantom-collections PR #271](https://github.com/oceaninov/phi-phantom-collections/pull/271)).

| Field | Content | Null when |
| --- | --- | --- |
| `work_order` | `id`, `wo_number`, `title`, `status`, `request_to`, `schedule_kind`, `action_plan_source`, `action_plan_id` | the project has no WO, or the WO is deleted |
| `work_order.action_plan_source` / `action_plan_id` | `phss` \| `pep` + the action plan id (`work_orders` link columns) | the WO has no action plan |
| `action_plan` | the same body as `GET /well-surveilence/action-plans/{source}/{id}` (PHSS or PEP detail), with `well: { id, name }` | no WO, no action plan, the plan is deleted, or the caller may not see it (action plan visibility, PHI-2442) |

```json
"work_order": {
  "id": "b2c4d6e8-1a3c-4e5f-8a9b-0c1d2e3f4a5b",
  "wo_number": "0252/WO/PO/2026",
  "title": "Replace pump SBR-12",
  "status": "on_going",
  "request_to": "Projects",
  "schedule_kind": "project",
  "action_plan_source": "phss",
  "action_plan_id": "c3d5e7f9-2b4d-4f6a-9b0c-1d2e3f4a5b6c"
},
"action_plan": { "id": "c3d5e7f9-…", "well": { "id": "a9e2b6c4-…", "name": "SBR-12" }, "action_plan_type": "choke", "approval_status": "approved", "work_order_number": "0252/WO/PO/2026", "…": "same as the AP detail" }
```

- **FE rules:**
  - Hide the WO row when `work_order` is null. Hide the Action Plan block when `action_plan` is null.
  - `action_plan` can be null while `work_order.action_plan_id` is set: the caller may not see the plan, or it is deleted.
  - Use `work_order.action_plan_source` to pick the PHSS or the PEP detail shape.
  - `action_plan.well` = `{ id, name }` (name "" when empty); null when the plan has no well. The AP detail endpoint gives the same field (added 11 Dec).
  - WO link: `/work-order/{working_area}/detail/{work_order.id}/overview`. The response has no `working_area`; for an AP WO, `action_plan_source` is the same value (`phss` / `pep`).
- **Edit:** the project page does not edit the action plan. A draft is edited with `POST /well-surveilence/action-plans/{source}/draft/{id}`; a `waiting_review` plan changes only through review `decision=modify`; a submitted plan cannot be edited.
  - **Changed 14 Dec (WO-T56):** a plan with `source = work_order` changes with `POST /well-surveilence/action-plans/{source}/{id}/update` (section 17).

---

## 17. Action Plan made from the Work Order, and its update (14 Dec, WO-T56)

- **Why:** user 12–14 Dec: "add source on action plan, source can from WO and from Well" + "create wo add action plan as optional and set action plan as waiting_approval" + "update action plan that have source = wo, only from source = wo action plan can update".
- **Backend:** phantom PR [#1672](https://github.com/oceaninov/phantom/pull/1672) (`feat/action-plan-update`, not built or tested). Release log: `releases/release-2026-12-07/04-enhancement-action-plan-from-work-order.md`.
- **Bruno:** [phi-phantom-collections PR #272](https://github.com/oceaninov/phi-phantom-collections/pull/272) (branch `docs/action-plan-update` on `feat/work-order`): `Well Action Plan PHSS|PEP/Update Action Plan PHSS|PEP.yml` (new) + notes on Submit, Save Draft, List, Detail, `Work Order/Create Work Order.yml`, `Work Order/Update Work Order Draft.yml`.
- **Figma / flow (user 14 Dec):** "Update action plan comes from finish project. After finish project action plan need to update. On first create work order need if needed also create action plan."
  - **Create:** the Action Plan window of Create Work Order (section 12, node `18806-110894`) makes the plan when the WO needs one (optional key).
  - **Update:** the Finish Project pop-up "Parameter update for finishing the information" (WO-8.1, PHI-3705 Simple Schedule PIC - Details & Finish Project, Figma node `18789-49609`, `02-Knowledge.md` Flow 8). After the PIC finishes the project, the FE sends the actual result values to `POST .../action-plans/{phss|pep}/{id}/update`.
  - The Finish Project endpoint itself (PHI-3705) is not built yet; until then the FE calls the update after its own Finish step.

### 17.1 Screens and endpoints

| Screen | User action | Endpoint | Result |
| --- | --- | --- | --- |
| Create Work Order → Action Plan window (section 12) | Submit the WO with one Action Plan key | `POST /work-order/{phss\|pep}` | WO `waiting_approval`; Action Plan draft, `source = work_order`, `approval_status = waiting_approval`, WO number. Response `action_plan_source`, `action_plan_id`, `linked_action_plan` |
| Well Surveillance → Action Plan list / detail | Read the plan | `GET .../action-plans/{phss\|pep}` / `{id}` | New field `source` (`work_order` \| `well`). A `waiting_approval` plan shows status `routing` |
| Finish Project pop-up (WO-8.1, PHI-3705; only `source = work_order`) | PIC finishes the project and enters the actual results | `POST .../action-plans/{phss\|pep}/{id}/update` | Same body as Submit, with the actual values. `approval_status` does not change. Response `changed_fields` |
| Action Plan detail, after the WO is `approved` or later | Submit the plan | `POST .../action-plans/{phss\|pep}/submit` with `draft_id` | Normal approval (`waiting_review`), or approved at once when the type needs no approval. Before WO approval → 400 |
| WO returned to the requestor (TD45) | Edit and send again | `POST /work-order/draft/{id}` or `POST /work-order/{phss\|pep}` with `id` | The key updates the linked plan (update rules) |
| WO final reject | – | WO reject endpoints | The plan gets `record_state = rejected` and `approval_status = rejected`; it keeps `source = work_order`, its WO number and the WO link. It is final: update, Update Draft and submit with `draft_id` → 400. It shows in `view=history`. Changed 14 Dec |

### 17.2 Update rules (`POST .../{id}/update`)

- Only `source = work_order`. A `well` plan → 400 "Only an action plan from a work order can be updated; a well action plan changes through Modify".
- Any user who can see the plan (Action Plan visibility, PHI-2442).
- Refused during an open Modify or Reject round: `approval_status` = `modify_in_approval` / `reject_in_approval` → 400.
- Locked: `action_plan_type`, `well_id` (a draft without a well can get one), the WO number, artificial lift `activity_type` and `method`.
- **PICs are not edited:** `pic_id` and `pic_ids` are ignored (user 14 Dec: "no pic edit"). On a returned WO, new WO PICs do not reach the plan; the plan gets PICs again at its submit.
- Empty `notes` keeps the current notes. `well_test_action` is not locked (user 14 Dec).

### 17.3 FE rules

- Call the update from the Finish Project pop-up, only when `source = work_order` and `approval_status` is not `modify_in_approval` / `reject_in_approval`. Prefill the pop-up from the Action Plan detail.
- Show "Submit" on a WO draft only when the WO status is `approved` or later (`project_preparation`, `project_approval`, `on_going`, `study_review`, `study_approval`, `completed`).
- Show the status filter `routing` as before: the filter does not include `waiting_approval` plans (only the badge does).
- Existing plans: `source = well`, except plans a WO already links to (migration backfill → `work_order`).
- `record_state = rejected` (list and detail, 14 Dec): the WO got a final reject. Hide Edit and Submit; show it under History.

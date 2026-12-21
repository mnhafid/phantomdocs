# Work Order: Scenario Test (updated 15 Dec 2026)

Same style as `../ActionPlan/08-ScenarioTest.md`. The rules follow `phi-dev` `d09be9ef` (8 Dec): TD23, TD41–TD47, TD49–TD57, WO-T22, WO-T29, WO-T32–T34, WO-T45–T50.
The detailed version with test names and results is `06-Test-Cases-and-Users.md` section 2. Keep both in step when a rule changes.

How to read a step:
- `Status WO` = `work_orders.status`. `L` = `current_level` (0 requestor, 1 target, 2 transfer). `Layer` = `current_layer` (1 Senior, 2 Manager).
- `Notif` = the in-app code of `03` section 6.2 (no email, TD17). The notification names come from `WorkOrderNotifier` on `phi-dev`. "Returned" and "Rejection Cancelled" have no N-code.
- `Task` = the WO is in "Waiting for my action" (`my-approval-list`) and in My Task List (`GET /my-task-list` → `work_order_approval`, WO-T49).
- Users = `06` section 4.5: PO = requestor, OSF = target, PRJ = transfer department. "PO PIC" = the creator of the WO.
- "Requestor side" in a Notif line = the creator + the PICs of the current assignment of the right department (TD52, see Test #8).

Before every test:
- The routes `work_order_pep` / `work_order_phss` exist for PO, OSF and Projects (TD38). The example routes have 2 layers (Senior → Manager). For the Action Plan tests (Test #7 to #7.8), PO is the requestor and uses its PO route.
- **Dev data gap:** the OSF users (`phi.wo.osf.*`) have only casbin `role1101` (273–275), not 278. So no OSF test user gets N3 (`06` section 4.5). The flow still runs: Set Approval Flow and Approve need only a user of the Level department. To test N3 to OSF, give 278 to an OSF user, or use Projects as `request_to`.

---

## Happy flow

#### PROCESS
Test #1
Case: Happy Flow
Given:
- PO PIC makes a WO (`request_to = osf`), picks the PO route and submits
    - Status WO = `waiting_approval` · L0 · Layer 1
    - History = `submitted`
- PO Senior gets N1 on task list and notif center
- PO Senior approves
    - Status WO = `waiting_approval` · L0 · Layer 2
- PO Manager gets N1 "Work Order Approval Request" on task list and notif center. PO PIC gets N2
- PO Manager approves
    - Status WO = `waiting_approval` · L1 · Layer 1
    - Detail: `approval_process.levels` is empty, `current_cycle = 0` (no flow yet, TD44)
- OSF users with 278 (Set Approval Flow) get N3 "Incoming Work Order Request". PO PIC gets N4
    - OSF users without 278 get no N3. After the flow is set, only the Layer 1 users get "Work Order Approval Request" (PHI-3388, WO-T46). The Layer 2 Manager gets a notification only in a review (N5, N11)
- OSF Senior sets the approval flow (OSF route, Senior → Manager)
- OSF Senior approves
    - Status WO = `approved` · L1 at once. The Layer 2 Manager does not approve (PHI-3234, WO-T45)
    - The Manager acts at Level 1 only on a Senior Modify or Reject (Test #2.3, #3.3)
    - Detail (OSF Senior) `actions` = `transfer`, `disposition` (`disposition` only with 275, TD54)
- PO PIC gets N8
- OSF Senior makes a disposition (Work Type `ABO Routine`, PIC = OSF PIC)
    - Status WO = `project_preparation`
    - Detail `pics` = OSF PIC only (TD49)
- OSF PIC and PO PIC get N15
- OSF PIC makes a project from the WO
    - Project status = `draft`
    - Status WO = `project_preparation` (no change: a draft project does not move the WO, WO-T22)
    - Detail `project` = this project. Detail `actions` has no `create_project` any more (one live project, WO-T50)
- OSF PIC submits the project
    - Status WO = `project_approval`
- Project approvers approve the project
    - Status WO = `on_going`
- OSF PIC clicks Finish on the project (note required; project must be `in progress`)
    - Project status = `finished`
    - Status WO = `completed`
- Expected: `completed`; N19 goes to the PO Seniors (Layer 1 of Level 0), PO PIC (creator) and OSF PIC (disposition PIC), not to the actor. OSF Senior gets no N19

Test #1.1
Case: Transfer to Level 2
Given:
- Follow Test #1 to `approved` · L1
- OSF Senior transfers to `Projects`
    - Status WO = `waiting_approval` · L2 · Layer 1
- PRJ users get N13. PO PIC gets N14
- PRJ Senior sets the flow and approves
    - Status WO = `approved` · L2 at once (no PRJ Manager approve, WO-T45)
    - Detail: no Transfer action (no second transfer: `POST …/transfer` = 400)
- PRJ Senior makes a disposition (Work Type `ABI/BD`, PIC = PRJ PIC)
    - Status WO = `project_preparation`
- Expected: from here the same as Test #1 (project → `on_going` → `completed`)

Test #1.2
Case: Transfer department check (WO-T34)
Given:
- Follow Test #1 to `approved` · L1
- OSF Senior transfers with `department` = a text that is not a `work_order.request_to` value
    - 400, no change
- OSF Senior transfers with `department` = the Level 1 department (OSF)
    - 400, no change
- OSF Senior transfers with the code `projects`
- Expected: 200; `transferred_to_department` is stored as the name `Projects`

Test #1.3
Case: Level 1 approve with no flow
Given:
- Follow Test #1 to `waiting_approval` · L1 · Layer 1 (no flow)
    - Detail `actions` for an OSF user = `approve`, `set_approval_flow` (any user of the Level department; the backend does not check the permission, TD39)
- OSF Senior calls Modify or Reject by the API
    - 400 "Set the approval flow of Level 1 before you modify / reject"
- OSF Senior approves
- Expected: Status WO = `approved` · L1; PO PIC gets N8

Test #1.4
Case: Senior requestor
Given:
- PO Senior makes and submits a WO
    - Status WO = `waiting_approval` · L0 · Layer 1
- Expected: PO Senior 2 must approve Layer 1. No layer is skipped

Test #1.5
Case: Bulk approve
Given:
- PO PIC submits 3 WOs. PO Senior selects all 3 and clicks Approve Selected
- Expected: each WO = `waiting_approval` · L0 · Layer 2. A WO that is not at the user's step is skipped and listed in the response. The list `can_approve` = the detail `approve` (TD46)

---

## Project rules (WO-T50, TD53)

Test #1.6
Case: one live project per WO
Given:
- Follow Test #1 to `project_preparation`
- OSF Senior (not a disposition PIC) opens the detail
    - No `create_project`. `POST /projects` with `work_order_id` and the prefill = 403
- OSF PIC makes a project
- OSF PIC calls `POST /projects` with the same `work_order_id` again
    - 400 "already has a project"
- The project is canceled
    - Status WO = `project_preparation` (no live project)
    - Detail `actions` for OSF PIC = `create_project` again
- Expected: a new project can be made; the canceled project does not count

---

## Approve with Modify

Test #2
Case: Level 0 Senior modifies, Manager approves (TD23)
Given:
- PO PIC makes a WO and submits
- PO Senior gets notif on task and notif center
- PO Senior modifies (end date, description)
    - Status WO = `modification_review` · L0 · Layer 2
    - History = `modified` (proposal). The WO keeps the old values
- PO Manager gets N5 on task and notif center
    - Detail actions: `modification_decision`, `modification_modify` (TD50)
- PO Manager approves
    - Status WO = `waiting_approval` · L1 · Layer 1
    - The new values are in the WO
- Expected: OSF users get N3; PO PIC gets N10; readers outside the PO side do not see the `modified` row text (TD26)

Test #2.1
Case: Level 0 Manager rejects the change
Given:
- Same as Test #2 to `modification_review` · L0 · Layer 2
- PO Manager rejects (with remarks)
    - Proposal dropped. The WO keeps the old values
    - Status WO = back to `waiting_approval` · L0 at the Senior
    - Banner `approval_status` = `modification_rejected`
- PO Senior and PO PIC get "Modification Rejected" on notif center

Test #2.2
Case: Level 0 Manager modifies (Self Modify, WO-T29)
Given:
- PO PIC submits. PO Senior approves (or modifies)
- PO Manager modifies
    - History = `modified` + `approved`
    - Status WO = `waiting_approval` · L1 · Layer 1
- Expected: the change is applied at once, no other review; OSF users get N3
    - Detail: no extra cycle, no phantom Layer 1 `waiting` entry, `current_cycle` does not grow
    - History tab: no extra `modification` submission item. It looks like an Approve
    - Known open bug: the banner can show `modified` when the `approved` row sorts first (`01` 1 Dec)

Test #2.3
Case: Level 1 Senior modifies, both Managers agree (X5)
Given:
- Follow Test #1 to Level 1, OSF Senior sets the flow
- OSF Senior modifies (schedule dates)
    - Status WO = `modification_review` · L1 · Layer 2
- OSF Manager gets N5 on task and notif center
    - Detail actions: `modification_decision`, `modification_modify`
- OSF Manager approves the change
    - Status WO = `modification_review` · L0 · Layer 2
    - Detail: one level 1 entry only (no duplicate, WO-T32)
- PO Manager gets N9 "Modification Verification"
    - Detail actions: `modification_decision` only (no `modification_modify`: the proposal is not from Level 0)
- PO Manager approves
    - Status WO = `approved` · L1, the proposal is in the WO
- Expected: PO PIC and OSF users get N10

Test #2.4
Case: Level 1 Managers refuse the change
Given:
- Same as Test #2.3
- OSF Manager rejects the change
    - Status WO = `waiting_approval` · L1 · Layer 1, proposal dropped
- Or PO Manager rejects the change at `modification_review` · L0
    - Status WO = `approved` · L1 with the **old** values, no N10

Test #2.5
Case: target Manager modifies = auto approve (TD51, WO-T33)
Given:
- Follow Test #1 to Level 1, OSF Senior sets the flow
- OSF Senior modifies
    - Status WO = `modification_review` · L1 · Layer 2
- OSF Manager gets N5
    - Detail actions: `modification_decision`, `modification_modify` (the proposal is from Level 1, the Manager's own Level)
- OSF Manager modifies
    - History = `modified` + `approved`
    - Status WO = `approved` · L1, the change is applied
    - No PO Manager review (no N9)
- Expected: OSF users (not the actor) and PO PIC get N10 "Modification Approved"
- Same on Level 2 (PRJ Manager), and on a one-layer flow (the only layer counts as the Manager)

Test #2.6
Case: Modify Request To and Field (TD55, WO-T47)
Given:
- PO PIC submits. PO Senior modifies `request_to` (OSF → Projects) and `field_id` (a field of the same working area); PO Manager approves
    - Status WO = `waiting_approval` · L1 · Layer 1
    - Level 1 department = Projects. Projects users with 278 get N3, not OSF
- Negative checks (400, no change):
    - A new `request_to` at Level 2
    - A field of the other working area
    - A new `field_id` on a WO with an Action Plan
    - An `area_id` that is not in the field
- Expected: `request_to` may be the requestor department (TD55, 2 Dec); `schedule_kind` follows the new `request_to`

---

## Reject

Test #3
Case: Senior rejects, Manager confirms (TD41, TD45)
Given:
- PO PIC makes a WO and submits
- PO Senior gets notif on task and notif center
- PO Senior rejects (reason required, max 500)
    - Status WO = `rejection_review` · L0 · Layer 2
    - Banner `approval_status` = `rejected` (PO Senior)
- PO Manager gets N11 on task and notif center
    - Detail actions: `rejection_decision` (TD50)
- PO Manager rejects
    - Status WO = `rejected` · L0 · Layer 0 ("returned", same WO number)
- PO PIC gets "Work Order Returned". The approvers get N6 (not the requestor side)
- PO PIC edits and submits again
    - Status WO = `waiting_approval` · L0 · Layer 1, same WO number, revision cycle 2
    - Delete draft = 400

Test #3.1
Case: Manager does not approve the reject
Given:
- Same as Test #3 to `rejection_review` · L0 · Layer 2
- PO Manager approves (the rejection is not accepted)
    - Status WO = `waiting_approval` · L0 · Layer 1
    - Banner = `rejection_not_accepted`
- PO Senior and PO PIC get "Rejection Cancelled" on notif center; PO Senior gets the task
    - Actions = `approve`, `modify` only. A second reject = 400 (TD47)

Test #3.2
Case: Manager rejects directly
Given:
- PO PIC submits. PO Senior approves
- PO Manager rejects
    - Status WO = `rejected` · L0 · Layer 0 at once (returned, TD45)
- Expected: PO PIC gets "Work Order Returned", the approvers get N6; PO PIC can edit and submit again with the same WO number

Test #3.3
Case: Level 1 reject is final
Given:
- Follow Test #1 to Level 1, OSF Senior sets the flow
- OSF Senior rejects
    - Status WO = `rejection_review` · L1 · Layer 2
- OSF Manager gets N11 and rejects
    - Status WO = `rejected` (final)
- Expected: PO PIC and all approvers get N12; no actions; update / submit / file changes = 400

Test #3.4
Case: one-layer Level 0 reject is final (TD43, TD45)
Given:
- PO PIC makes a WO with a one-layer PO route and submits
- PO Senior (the only layer) rejects
- Expected: Status WO = `rejected` · L0 (final, not returned); no `edit` / `submit`; the requestor side and the approvers get N6

---

## Disposition (TD54, `06` Test #7)

Test #4
Case: Disposition permission and Work Type
Given:
- Follow Test #1 to `approved` · L1
- An OSF user without 275 opens the detail
    - No `disposition` action; `POST …/disposition` = 403
- Work Type by department:

| Disposition by | Work Type | Expected |
|---|---|---|
| OSF | ABO Routine / ABO Non Routine | 200 |
| OSF | ABI/NBD | 200 |
| OSF | ABI/BD | 400 (only Projects and PO) |
| Projects | ABI/BD | 200 |
| Projects | ABI/NBD | 400 (only OSF) |
| PO | ABI/BD | 200 |

- Expected: no PIC = field error

---

## Lists and own department

Test #5
Case: WO to the requestor's own department (TD57)
Given:
- PO PIC makes a WO with `request_to = po` and submits
    - Status WO = `waiting_approval` · L0 · Layer 1
    - PO Senior (Level 0 approver) does not see it in Incoming
- PO Manager approves (Level 0 done)
- Expected: PO users see the WO in Incoming (from Level 1) and in Outgoing; `total_wo` counts it once (TD56)

Test #6
Case: users who must not act (`06` Test #8)
Given:

| User | WO state | Try | Expected |
|---|---|---|---|
| PO PIC (requestor) | `waiting_approval` · L0 · Layer 1 | Approve by the API | 403, no change, no log row |
| PO Manager | `waiting_approval` · L0 · Layer 1 | Approve (not their layer yet) | 403 |
| PO Senior | `waiting_approval` · L1 (OSF WO, flow set) | Approve | 403 (not a copied approver of Level 1) |
| OSF Guest (273 only) | any | Open the detail | Sees the WO, no actions |
| OSF Senior | `waiting_approval` · L0 | Open the detail | Not in Incoming yet |
| `phi.wo.gm` (3 roles) | OSF WO at L1 | Switch department PO → OSF | Actions change with the selected department only |

---

## Action Plan and PHSS

Test #7
Case: Link rules of a WO Action Plan (TD59, TD61 rule 4, WO-T56 / WO-T57)
Given:
- PO PIC makes a WO on PHSS with the key `choke_adjustment` (well, gas 12, oil 20) and submits
    - AP `record_state = draft`, `source = work_order`, `approval_status = waiting_approval`, `work_order_number` = the WO number
    - Response `action_plan_source = phss`, `action_plan_id` = the AP id
- A key with no `well_id` = 400; nothing is made (the key is checked like a submit: well, dates, type detail, WHC, SRP / ESP PIC)
- PO PIC submits the AP on the Well menu with `draft_id` = the WO plan = 400 "A work order's action plan is submitted by the work order disposition"
- PO PIC saves a well draft or submits an AP with `work_order_id` = 400 "An action plan is linked to a work order only by Create Work Order"
- Expected: only Create Work Order links a plan to a WO; only the disposition submits it (Test #7.2); the old link by `work_order_id` (TD48) is gone

Test #7.1
Case: PHSS
Given:
- Repeat Test #1, #2 and #3 on PHSS (`/work-order/phss`) with a PHSS field
- Expected: same status and notifications as PEP; route category `work_order_phss`

Test #7.2
Case: Happy Flow, WO with an Action Plan (TD61 rule 2: the disposition submits the AP; WO-T56, WO-T57)
Given:
- PO PIC makes a WO on PHSS (`request_to = osf`, field `8248bb0c-a37c-423c-9ce6-36c592f79906`) with the key `choke_adjustment` (well `SEM-1700`, gas 12, oil 20, end date after today), picks the PO route and submits
    - Status WO = `waiting_approval` · L0 · Layer 1
    - Status ACTION PLAN = `routing`
    - Status Approval = `waiting_approval`
    - AP `record_state = draft`, `source = work_order`, `work_order_number` = the WO number
    - Response `action_plan_source = phss`, `action_plan_id` = the AP id
- PO Senior gets N1 on task list and notif center
- PO Senior approves
    - Status WO = `waiting_approval` · L0 · Layer 2
    - Status ACTION PLAN = `routing` (no change)
- PO Manager gets N1 on task list and notif center. PO PIC gets N2
- PO Manager approves
    - Status WO = `waiting_approval` · L1 · Layer 1
- OSF users with 278 get N3. PO PIC gets N4
- OSF Senior sets the approval flow (OSF route, Senior → Manager) and approves
    - Status WO = `approved` · L1
    - Status ACTION PLAN = `routing` (no change: only the disposition submits the AP, WO-T57)
    - Status Approval = `waiting_approval`
    - Detail (OSF Senior) `actions` = `transfer`, `disposition`, `modify` (WO-T61)
- PO PIC gets N8
- OSF Senior makes a disposition (Work Type `ABO Routine`, PIC = OSF PIC)
    - Status WO = `project_preparation`
    - Status ACTION PLAN = `on_schedule`
    - Status Approval = `approved` (`choke` needs no approval)
    - AP `record_state = submitted`
    - Detail (OSF PIC) `actions` = `create_project` (the AP is submitted and approved)
- OSF PIC and PO PIC get N15
- OSF PIC makes a project from the WO and submits it
    - Status WO = `project_approval`
- Project approvers approve the project
    - Status WO = `on_going`
- OSF PIC clicks Finish on the project (note required)
    - Project status = `finished`
    - Status WO = `completed`
    - Status ACTION PLAN = `on_schedule` (no change: the WO completes whatever the AP status)
- PO Seniors, PO PIC and OSF PIC get N19
- OSF PIC updates the AP in the Finish Project pop-up (`POST /well-surveilence/action-plans/phss/{id}/update`, gas 25)
    - Response `changed_fields = ["choke.gas"]`
    - Status ACTION PLAN = `on_schedule`
    - Status Approval = `approved` (no new approval)
    - AP PIC = no change (`pic_ids` in the body is ignored)
- Expected: WO `completed`; AP `submitted`, `approved`, `on_schedule`, gas 25, the WO number and the link kept

Test #7.3
Case: Happy Flow, WO with an Action Plan `artificial_lift` (WHC installation, needs approval; TD61 rule 2, WO-T56, WO-T57)
Given:
- PO PIC makes a WO on PHSS (`/work-order/phss`, `request_to = osf`, field `8248bb0c-a37c-423c-9ce6-36c592f79906`) with the key `artificial_lift_installation` (well `SEM-1700`; `activity_type = installation`, `action_mode = installation_schedule`, `method = well_head_compressor`, `whc_type = mobile`, `compression_type = 1`, `owned_by = rental`, `contract_number`, `assigned_department = Production Operations`; end date after today), picks the PO route and submits
    - Status WO = `waiting_approval` · L0 · Layer 1
    - Status ACTION PLAN = `routing`
    - Status Approval = `waiting_approval`
    - AP `action_plan_type = artificial_lift`, `record_state = draft`, `source = work_order`, `work_order_number` = the WO number
    - Response `action_plan_source = phss`, `action_plan_id` = the AP id
    - `compression_type = 2` = 400 "artificial_lift.compression_type must be 1 or 0.5"
- PO Senior gets N1 on task list and notif center
- PO Senior approves
    - Status WO = `waiting_approval` · L0 · Layer 2
- PO Manager gets N1 on task list and notif center. PO PIC gets N2
- PO Manager approves
    - Status WO = `waiting_approval` · L1 · Layer 1
- OSF users with 278 get N3. PO PIC gets N4
- OSF Senior sets the approval flow and approves
    - Status WO = `approved` · L1
    - Status ACTION PLAN = `routing` (no change: only the disposition submits the AP, WO-T57)
    - Status Approval = `waiting_approval`
- PO PIC gets N8
- OSF Senior makes a disposition (Work Type `ABO Routine`, PIC = OSF PIC)
    - Status WO = `project_preparation`
    - AP `record_state = submitted`
    - Status ACTION PLAN = `routing`
    - Status Approval = `waiting_review` (waiting for PO approval: WHC installation needs approval)
    - Detail (OSF PIC) `actions` has no `create_project` (the AP is not approved yet); `POST /projects` with this `work_order_id` = 400
- OSF PIC and PO PIC get N15
- PO will get notif on task and notif center
- PO will modify and add approval route (Manager 1, Manager 2 only: the system adds the plan creator as the last level, "Send to SSDP")
    - Status ACTION PLAN = `routing`
    - Status Approval = `modify_in_approval`
    - Waiting level = 1 (Manager 1)
- Manager 1 get notif on task and notif center
- Manager level 1 will approve
    - Status ACTION PLAN = `routing`
    - Status Approval = `modify_in_approval`
    - Waiting level = 2 (Manager 2)
- Manager 2 get notif on task and notif center
- Manager level 2 will approve
    - Status ACTION PLAN = `routing`
    - Status Approval = `modify_in_approval`
    - Waiting level = 3 (SSDP = the plan creator; for a WO plan this is the WO creator, the PO PIC)
- The plan creator gets notif on task and notif center
- The plan creator (SSDP step) will approve
    - Status ACTION PLAN = `on_schedule`
    - Status Approval = `approved`
    - Waiting level = none (approval done)
    - SLA = use default 3 days (check custom configuration)
    - Detail (OSF PIC) `actions` = `create_project`
- PO and SSDP get notif center
- OSF PIC makes a project from the WO and submits it
    - Status WO = `project_approval`
    - A Reject round on the AP now = 400 "The action plan is approved; it cannot be reviewed" (a review needs `waiting_review`)
- Project approvers approve the project
    - Status WO = `on_going`
- OSF PIC clicks Finish on the project (note required)
    - Project status = `finished`
    - Status WO = `completed`
    - Status ACTION PLAN = `on_schedule` (no change)
- PO Seniors, PO PIC and OSF PIC get N19
- OSF PIC updates the AP in the Finish Project pop-up (`POST /well-surveilence/action-plans/phss/{id}/update`, `compression_type = 0.5`)
    - The OSF PIC sees the plan as a disposition PIC of the WO (WO-T62, PR #1695). Before Finish the update = 400 "can be updated only after the project ... is finished"
    - Response `changed_fields = ["artificial_lift.compression_type"]`
    - Status ACTION PLAN = `on_schedule`
    - Status Approval = `approved` (no new approval)
    - AP PIC = no change (`pic_ids` in the body is ignored)
    - Update with another `activity_type` or `method` (for example `gas_lift`) = 400 (locked: they decide the approval route)
- Expected: WO `completed`; AP `submitted`, approved, `on_schedule`, the new values, the WO number and the link kept

Test #7.4
Case: the AP is rejected for good before a project (TD61, WO-T57 R5)
Given:
- Follow Test #7.3 to the disposition (AP `waiting_review`, WO `project_preparation`)
- PO opens the review and picks Reject with an approval route (Manager 1)
    - Status Approval = `reject_in_approval`
- Manager 1 agrees to the reject (the last level)
    - AP `record_state = submitted`, Status Approval = `rejected`, Status ACTION PLAN = `rejected`
    - Status WO = `completed` (no project was made)
- N19 goes to the same users as on Finish Project
- Expected: detail `actions` has no `create_project`; `GET /work-order/{id}/project-prefill` and `POST /projects` with this `work_order_id` = 400
- Negative: after a project is made (any status but `canceled`, `finished` included), a Reject round on the AP = 400 "Work order {wo_number} has a project; its action plan cannot be rejected" (TD62)

Test #7.5
Case: Create Project and update rules of a WO AP (TD62, WO-T57 R4 / R8)
Given:
- Follow Test #7.2 to the disposition (AP `submitted`, `approved`)
- The AP end date passes (Status ACTION PLAN = `overdue`)
    - Detail (OSF PIC) `actions` = `create_project` (overdue is allowed)
- While the AP is `waiting_review` (Test #7.3): `create_project` is not shown; `POST /projects` = 400 "The action plan of work order {wo_number} must be approved before a project is made"
- Before the project is `finished`: `POST /well-surveilence/action-plans/phss/{id}/update` = 400 "The action plan can be updated only after the project of work order {wo_number} is finished"
- Expected: a submitted AP with no `approval_status` (old data) also allows Create Project

Test #7.6
Case: Modify a WO with an Action Plan (TD63, WO-T58 / WO-T59)
Given:
- Follow Test #7.2 to `waiting_approval` · L1 · Layer 1, OSF Senior sets the flow (Senior → Manager)
- OSF Senior modifies the WO (`PUT /work-order/phss/{id}`) with the key `choke_adjustment` (same well, gas 25)
    - Status WO = `modification_review` · L1 · Layer 2
    - The AP keeps gas 12 (the proposal is not applied yet)
    - The FE does **not** call `POST .../action-plans/phss/{id}/update` in this flow
- OSF Manager opens the modal (`GET /work-order/phss/{id}/modifications`)
    - The comparison shows `action_plan` in the current version and in the proposal (gas 12 → 25)
- OSF Manager approves (`POST /work-order/{id}/approve`), then PO Manager approves
    - Status WO = `approved` · L1
    - AP gas = 25; `record_state`, `approval_status` and the PIC do not change
- Expected:
    - A Modify without the key keeps the plan (the comparison does not show `action_plan` as removed; the detail keeps `action_plan`, WO-T58)
    - A Manager reject at any step leaves the AP as it was
    - Another `action_plan_type` or another `well_id` in the key = 400 ("proposed may not change action_plan_type" / "proposed may not change well_id")

Test #7.7
Case: WO draft plans do not reserve; the first disposition wins (TD64, WO-T60)
Given:
- PO PIC makes WO A with `choke_adjustment` on well X, 01-12 to 31-12, and submits
- PO PIC makes WO B with `choke_adjustment` on the same well and dates, and submits
    - 200 (a WO draft plan does not block the overlap check)
- Both WOs reach `approved` · L1 (Test #7.2)
- OSF Senior makes the disposition of WO A
    - AP A `submitted`, WO A `project_preparation`
- OSF Senior makes the disposition of WO B
    - 400 "Date ranges may not overlap …"; nothing is saved; WO B stays `approved`, AP B stays `draft`
- Expected: the same for the unique artificial lift mode (`adjustment_update`) and the unique open well test. Next step for WO B: Test #7.8

Test #7.8
Case: proposal-time checks; Modify of an approved WO (TD65, WO-T61)
Given:
- Follow Test #7.7 to the refused disposition of WO B (WO B `approved` · L1, flow set)
    - Detail (OSF Senior) `actions` = `transfer`, `disposition`, `modify`
- OSF Senior modifies WO B with new WO dates only (16-12 to 20-12), no Action Plan key
    - Status WO = `modification_review` · L1 · Layer 2
    - History `modified` with `from_status = approved`
- OSF Manager approves, then PO Manager approves
    - Status WO = `approved` · L1; AP B dates = 16-12 to 20-12 (the key has no dates of its own, so it follows the WO dates)
- OSF Senior makes the disposition of WO B
    - 200: WO B `project_preparation`, AP B `submitted`
- Expected:
    - OSF Manager rejects the proposal instead: Status WO = `approved` · L1 with the **old** values (not `waiting_approval`); `disposition` and `modify` are shown again
    - Only the Layer 1 user of the flow can modify an approved WO; the OSF Manager gets 403
    - A date-only Modify into the dates of another submitted plan = 400 "Date ranges may not overlap …" when the Senior proposes (not at the Manager's approve)
    - A key with `compression_type = 2` (WHC) = 400 "artificial_lift.compression_type must be 1 or 0.5" when the Senior proposes; on PEP, the SRP / ESP rules also run at proposal time

---

## Notification audience (TD52, WO-T37)

Test #8
Case: who on the requestor side is told
Given:
- PO PIC makes a WO with 2 requestor PICs: PIC A of PO and PIC B of another department (for example `phi.wo.sda1.pic`)
- PO Manager approves (Level 0 done)
    - N4 → PO PIC (creator) + PIC A. PIC B gets nothing
- OSF Senior sets the flow, approves and makes a disposition (PIC = OSF PIC)
    - N15 → OSF PIC + PO PIC (creator). PIC A (requestor PIC) gets nothing any more
- Expected: before a Transfer or Disposition = creator + requestor PICs of the requestor department; after = creator + the newest PICs of the Level department; a PIC of another department is never told

---
## Check on every step

- Notification: the users of the step that is due get it; the actor does not get a copy; in-app only. The requestor side follows TD52 (Test #8)
- Task: the WO is in `my-approval-list` and My Task List + badge (WO-T49) only for the users of the current Level and Layer; it leaves the list for all of them when one acts
- List: Outgoing = requestor department. Incoming = target / transfer department, only after Level 0 is done (own department: Test #5). `can_approve` on the row = detail `approve` (TD46)
- Overview cards (TD56): Received = Incoming, Submit = Outgoing without drafts, Total = both (a WO in both tabs counts once), In Review = `waiting_approval` / `modification_review` / `rejection_review`, Rejected, Draft = my drafts
- Detail: only the current Level's department (538f3435). `levels[].level` = the Layer (1 Senior, 2 Manager); `current_fe_level` = `current_layer`. No duplicate level after a Level 1 / 2 proposal returns to Level 0 (WO-T32)
- PICs: the newest assignment only (disposition → transfer → requestor, TD49); requestor PICs are hidden at Level 1 / 2
- History: one row per action, with the actor's level and layer (TD25); hidden rows keep their place with blank remarks (TD26). Set Approval Flow is not a History tab step (TD47)
- Project: the WO follows its one live project (WO-T22, WO-T50): no live project or draft = `project_preparation`, submitted = `project_approval`, in progress = `on_going`, finished = `completed`
- Approver list: `GET /users/by-permission/{id}?department=` returns only users of that department (casbin, TD40)
- Export: always on the detail, on every level (G35)

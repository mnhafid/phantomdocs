
# Work Order: Scenario Test (29 Nov 2026)

Same style as `../ActionPlan/08-ScenarioTest.md`. The rules follow `phi-dev` `adb95142` (TD23, TD41–TD47, TD49–TD51, WO-T22, WO-T32, WO-T33).
The detailed version with test names and results is `06-Test-Cases-and-Users.md` §2.

How to read a step:
- `Status WO` = `work_orders.status`. `L` = `current_level` (0 requestor, 1 target, 2 transfer). `Layer` = `current_layer` (1 Senior, 2 Manager).
- `Notif` = the in-app code of `03` §6.2 (no email, TD17).
- `Task` = the WO is in "Waiting for my action" (`my-approval-list`).
- Users = `06` §4.5: PO = requestor, OSF = target, PRJ = transfer department.
- Before every test: the routes `work_order_pep` / `work_order_phss` exist for PO, OSF and Projects (TD38). The example routes have 2 layers (Senior → Manager).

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
- PO Manager gets N2 on task list and notif center (PO PIC gets N2 too)
- PO Manager approves
    - Status WO = `waiting_approval` · L1 · Layer 1
    - Detail: `approval_process.levels` is empty, `current_cycle = 0` (no flow yet, TD44)
- OSF users with 278 (Set Approval Flow) get N3 "Incoming Work Order Request". PO PIC gets N4
    - OSF Senior / Manager without 278 get no N3. They get "Work Order Approval Request" after the flow is set, when the WO is at their layer (PHI-3388, WO-T46)
- OSF Senior sets the approval flow (OSF route, Senior → Manager)
- OSF Senior approves
    - Status WO = `approved` · L1 at once. The Layer 2 Manager does not approve (PHI-3234, WO-T45)
    - The Manager acts at Level 1 only on a Senior Modify or Reject (Test #2.3, #3.3)
- PO PIC gets N8
- OSF Senior makes a disposition (Work Type `ABO Routine`, PIC = OSF PIC)
    - Status WO = `project_preparation`
    - Detail `pics` = OSF PIC only (TD49)
- OSF PIC and PO PIC get N15
- OSF PIC makes a project from the WO
    - Project status = `draft`
    - Status WO = `project_preparation` (no change: a draft project does not move the WO, WO-T22)
- OSF PIC submits the project
    - Status WO = `project_approval`
- Project approvers approve the project
    - Status WO = `on_going`
- OSF PIC finishes all schedules
    - Status WO = `completed`
- Expected: `completed`; PO PIC and OSF Senior get N19

Test #1.1
Case: Transfer to Level 2
Given:
- Follow Test #1 to `approved` · L1
- OSF Senior transfers to Projects
    - Status WO = `waiting_approval` · L2 · Layer 1
- PRJ users get N13. PO PIC gets N14
- PRJ Senior sets the flow and approves
    - Status WO = `approved` · L2 at once (no PRJ Manager approve, WO-T45)
    - Detail: no Transfer action (no second transfer: `POST …/transfer` = 400)
- PRJ Senior makes a disposition (Work Type `ABI/BD`, PIC = PRJ PIC)
    - Status WO = `project_preparation`
- Expected: from here the same as Test #1 (project → `on_going` → `completed`)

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
- Expected: OSF users get N3; readers outside the PO side do not see the `modified` row text (TD26)

Test #2.1
Case: Level 0 Manager rejects the change
Given:
- Same as Test #2 to `modification_review` · L0 · Layer 2
- PO Manager rejects (with remarks)
    - Proposal dropped. The WO keeps the old values
    - Status WO = back to `waiting_approval` · L0 at the Senior
- PO Senior gets notif on task and notif center
    - Need to check that the user knows the change was reviewed and refused (History row + banner)

Test #2.2
Case: Level 0 Manager modifies (Self Modify)
Given:
- PO PIC submits. PO Senior approves (or modifies)
- PO Manager modifies
    - History = `modified` + `approved`
    - Status WO = `waiting_approval` · L1 · Layer 1
- Expected: the change is applied at once, no other review; OSF users get N3

Test #2.3
Case: Level 1 Senior modifies, both Managers agree (X5)
Given:
- Follow Test #1 to Level 1, OSF Senior sets the flow
- OSF Senior modifies (schedule dates)
    - Status WO = `modification_review` · L1 · Layer 2
- OSF Manager gets notif on task and notif center
- OSF Manager approves the change
    - Status WO = `modification_review` · L0 · Layer 2
    - Detail: one level 1 entry only (no duplicate, WO-T32)
- PO Manager gets N9 "Modification Verification"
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
- OSF Senior modifies (`modification_review` · L1 · Layer 2). A Senior approve ends Level 1 at once (WO-T45), so the Manager can then not modify
- OSF Manager modifies
    - History = `modified` + `approved`
    - Status WO = `approved` · L1, the change is applied
    - No PO Manager review (no N9)
- Expected: OSF users (not the actor) and PO PIC get N10 "Modification Approved"
- Same on Level 2 (PRJ Manager), and on a one-layer flow (the only layer counts as the Manager)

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
- PO PIC and the approvers get N6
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
- PO Senior gets notif on task and notif center
    - Actions = `approve`, `modify` only. A second reject = 400 (TD47)

Test #3.2
Case: Manager rejects directly
Given:
- PO PIC submits. PO Senior approves
- PO Manager rejects
    - Status WO = `rejected` · L0 · Layer 0 at once (returned, TD45)
- Expected: PO PIC can edit and submit again with the same WO number

Test #3.3
Case: Level 1 reject is final
Given:
- Follow Test #1 to Level 1, OSF Senior sets the flow
- OSF Senior rejects
    - Status WO = `rejection_review` · L1 · Layer 2
- OSF Manager gets N11 and rejects
    - Status WO = `rejected` (final)
- Expected: PO PIC and all approvers get N12; no actions; update / submit / file changes = 400

---

## Other flows

Given
- SDA 1 PIC makes a WO with an Action Plan (`request_to = po`) and follows Test #1 to the disposition
- SDA 1 PIC submits the AP with `work_order_id` (TD48)
- Expected: the AP takes the WO number, `approved` at once, no PO review task; the Modify diff shows the WO number (AP-Q10)

Given
- Repeat Test #1, #2 and #3 on PHSS (`/work-order/phss`) with a PHSS field
- Expected: same status and notifications as PEP; route category `work_order_phss`

---

## Check on every step

- Notification: the users of the step that is due get it; the actor does not get a copy; in-app only
- Task: the WO is in `my-approval-list` only for the users of the current Level and Layer; it leaves the list for all of them when one acts
- List: Outgoing = requestor department. Incoming = target / transfer department, only after Level 0 is done. `can_approve` on the row = detail `approve` (TD46)
- Detail: only the current Level's department (538f3435). `levels[].level` = the Layer (1 Senior, 2 Manager); `current_fe_level` = `current_layer`. No duplicate level after a Level 1 / 2 proposal returns to Level 0 (WO-T32)
- PICs: the newest assignment only (disposition → transfer → requestor, TD49); requestor PICs are hidden at Level 1 / 2
- History: one row per action, with the actor's level and layer (TD25); hidden rows keep their place with blank remarks (TD26)
- Project: the WO follows its live projects (WO-T22): drafts only = `project_preparation`, submitted = `project_approval`, in progress = `on_going`, all finished = `completed`

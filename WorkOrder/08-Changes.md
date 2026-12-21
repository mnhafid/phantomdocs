# Work Order: Changes

This file records each change of the Work Order flow, by date.
Write a new section at the top for each date. Do not change old sections.
The decisions are in `01-Decision-Log.md`; the tickets are in `07-Ticket.md`.

---

## Changes on 16 December 2026

Ticket: WO-T49 ([PHI-3819](https://digiitphi.atlassian.net/browse/PHI-3819), reopened). Backend: phantom PR [#1702](https://github.com/oceaninov/phantom/pull/1702).

1. **My Task List shows a WO at Level 1 / 2 that has no approval flow yet.**
   - The task goes to the users of the Level's department: Level 1 = the Request To department, Level 2 = the transfer target.
   - These users can already approve and set the flow from the WO detail; now the Dashboard shows the task too.
   - After the flow is set, only the flow's approvers get the task (no change).
   - The badge and the approval list follow the same rule.

---

## Changes on 15 December 2026

Ticket: WO-T61, TD65. Backend: phantom PR [#1682](https://github.com/oceaninov/phantom/pull/1682).

1. **A Senior can modify an approved WO.**
   - Before the disposition, the Layer 1 user of the Level's flow sees `modify` on an `approved` WO and can call `PUT /work-order/{area}/{id}`.
   - The normal review follows: the Level's Manager, then the requestor Manager. Both approve → `approved` with the new values.
   - The Level's Manager rejects → `approved` with the old values (not `waiting_approval`).
   - Use: a WO whose disposition is refused because another plan took the well or the dates (WO-T60) can get new dates and then the disposition.
2. **The Modify checks the plan when the Senior proposes.**
   - A Modify that changes only the WO dates is checked against the other plans (overlap, mode, well test) at once.
   - The WHC rules and the SRP / ESP rules are checked at once.
   - Before, these errors came only at the Manager's approve.
3. **The disposition PIC sees the WO Action Plan** (WO-T62, PR [#1695](https://github.com/oceaninov/phantom/pull/1695)).
   - A disposition PIC of the WO gets the plan in the Action Plan list and detail, and can update it after Finish Project.
   - Before, the OSF PIC got "Action plan not found" in the Finish Project pop-up.

---

## Changes on 14 December 2026

Ticket: WO-T56. Backend: phantom PR [#1672](https://github.com/oceaninov/phantom/pull/1672) (`988dab57`, `db3940a6`). Bruno: [phi-phantom-collections PR #272](https://github.com/oceaninov/phi-phantom-collections/pull/272).

1. **A final Work Order reject sets the Action Plan to rejected.**
   - The plan gets `record_state = rejected` and `approval_status = rejected`.
   - The plan keeps `source = work_order`, its WO number and the link to the WO.
   - The plan is final: update, Update Draft and Submit with `draft_id` give 400 "The work order of this action plan is rejected. You cannot change the action plan."
   - The plan shows in the Action Plan list with `view=history`. It does not show in ongoing, draft or `/mine`.
   - A return of the WO to the requestor (Level 0 Manager, TD45) does not change the plan.
2. **The Action Plan list and detail return `record_state`** (`draft` | `submitted` | `rejected`).
3. **Update from Finish Project does not change the PIC.** `pic_id` and `pic_ids` in the body are ignored.
4. **Update is refused during an open Modify or Reject round** (`modify_in_approval`, `reject_in_approval`).
5. **WO-T57: the Action Plan follows the WO execution** (PR [#1682](https://github.com/oceaninov/phantom/pull/1682), Bruno [#275](https://github.com/oceaninov/phi-phantom-collections/pull/275), TD61).
   - The WO disposition submits the plan: `waiting_review` when it needs approval, else `approved` (`on_schedule`). This replaces "the user submits on the Well menu" of 12 Dec (item 2).
   - Only Create Work Order links a plan to a WO. `work_order_id` on Action Plan submit / save draft, and a submit with `draft_id` of a WO plan, give 400.
   - Create WO checks the Action Plan key like a submit (well, dates, type detail, WHC, SRP / ESP PIC).
   - Create Project needs the plan `submitted` and `approved`, `overdue` included (detail `create_project`, prefill, `POST /projects`; PR review, TD62).
   - A final plan reject sets a WO with no project to `completed` (N19). No project can be made after it.
   - No Reject round on a WO plan while its WO has a project (finished included): "Work order {wo_number} has a project; its action plan cannot be rejected".
   - The plan update needs the WO's project `finished`.
6. **WO Modify and the Action Plan; overlap** (PR #1682, WO-T58 / T59 / T60, TD63 / TD64).
   - A WO Modify carries the Action Plan key (`PUT /work-order/{area}/{id}`). The comparison shows it; the plan changes only when the proposal is accepted (`POST /work-order/{id}/approve`). The FE does not call the Action Plan update in the Modify flow.
   - The comparison no longer shows the Action Plan as removed after a Modify without a key, and the WO detail keeps `action_plan` after an accepted Modify.
   - A WO plan that waits for its WO (draft) no longer blocks another plan on the same well / dates / mode. The disposition checks it again: the first disposition wins.

---

## Changes on 12 December 2026

Ticket: WO-T56. Backend: phantom PR [#1672](https://github.com/oceaninov/phantom/pull/1672). Bruno: [phi-phantom-collections PR #272](https://github.com/oceaninov/phi-phantom-collections/pull/272). Screens: `04-Endpoint-Figma-Screens.md` section 17.

1. **Create Work Order also makes the Action Plan.**
   - The Action Plan is optional. The FE sends it as the Action Plan key of the Create form (Action Plan window, Figma node `18806-110894`).
   - When the Action Plan is made, its status is **draft**.
   - The Action Plan is linked to the Work Order and gets the WO number.

1. **The Action Plan updated after Finish Project.**
   - The PIC updates the Action Plan from the Finish Project pop-up (WO-8.1, PHI-3705, Figma node `18789-49609`).
   - Endpoint: `POST /well-surveilence/action-plans/{phss|pep}/{id}/update`.
   - An update from Finish Project keeps the status **draft**.
   - The user then opens the Well menu (Well Surveillance → Action Plan) and submits the Action Plan. The status then changes to **waiting_approval**.
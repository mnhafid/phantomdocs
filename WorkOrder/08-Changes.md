# Work Order: Changes

This file records each change of the Work Order flow, by date.
Write a new section at the top for each date. Do not change old sections.
The decisions are in `01-Decision-Log.md`; the tickets are in `07-Ticket.md`.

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
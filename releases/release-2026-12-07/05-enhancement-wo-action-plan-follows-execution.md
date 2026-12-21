# 05 — Enhancement: the Work Order Action Plan follows the WO execution

- **Ticket / PR:** WO-T57 (no Jira), TD61, phantom PR [#1682](https://github.com/oceaninov/phantom/pull/1682), branch `feat/wo-t57-ap-follows-wo` (commit `2c888f33`). Bruno: [phi-phantom-collections #275](https://github.com/oceaninov/phi-phantom-collections/pull/275) (stacked on #272).
- **Recorded:** 14 Dec 2026
- **Status:** PR open. Built; tests pass (only the 27 known baseline failures); curl on a local WebApi with the dev DB passed 14 Dec (23 steps). Needs PR #1672 (WO-T56, merged).

## Why

User 14 Dec (TD61): the WO completes whatever the Action Plan status is; the disposition submits the plan; a project needs the plan approved and `on_schedule`; a plan reject with no project completes the WO; the plan update comes after Finish Project. A plan is linked to a WO only by Create Work Order.

## Changes

- WO disposition submits the WO's draft plan in the same save: `waiting_review` (needs approval) or `approved` (`on_schedule`). Submitter = the disposition user; `department_id` = the WO requestor department. An old draft that needs approval and has no "Assign to" gets `Production Operations`.
- `POST /well-surveilence/action-plans/{phss|pep}/submit`: `work_order_id` → 400; `draft_id` of a WO plan → 400. `.../draft`: `work_order_id` → 400.
- Create Project (WO detail `actions.create_project`, `GET /work-order/{id}/project-prefill`, `POST /projects`): a WO with a plan needs the plan `submitted` and `approved` (`overdue` included, PR review TD62) → else 400 "The action plan of work order {wo_number} must be approved before a project is made".
- Final plan reject (all-agree Reject round): a WO in `project_preparation` with no live project goes to `completed` (history "action plan rejected", N19). The project sync keeps it `completed`.
- Reject round (`review` with `decision = reject`) on a WO plan while its WO has a project (not canceled; finished included) → 400 "Work order {wo_number} has a project; its action plan cannot be rejected". Modify is allowed.
- The disposition re-checks the well (and the PHSS well test contract) with the submit messages; a deleted well blocks the disposition.
- A normal submit keeps the old review-request notification rule; only the disposition names the submitter (PR review).
- WO-T58 / T59 / T60 (14 Dec, same PR): a WO Modify carries the Action Plan key into the proposal and the accepted proposal updates the plan (the FE drops the `/update` call in the Modify flow); the comparison / detail keep the plan after a Modify; a WO draft plan does not reserve well / dates / mode, the disposition re-checks.
- `POST .../{id}/update`: needs the WO's project `finished` → else 400 (the WO form path is not checked).
- `POST /work-order/{phss|pep}`: the Action Plan key gets the in-memory submit checks (well, dates, type detail, WHC rules, SRP / ESP PIC) → 400.
- The review-request notification names the submitter (for a WO plan: the disposition user).

## Deploy steps

1. No migration, no seed, no Retina, no config.
2. Before the deploy, run the 2 old-data checks of `WorkOrder/05-Production-Checklist.md` section 5 #5. Both must return 0 rows (dev, 14 Dec: 0 and 0).

## Verification

1. Create a WO with a `choke_adjustment` key; approve Level 0 and Level 1; make the disposition. The plan is `submitted` / `approved` / `on_schedule`; the WO detail for the disposition PIC has `create_project`.
2. Create a WO with a `well_test` schedule key; dispose. The plan is `waiting_review`; no `create_project`; the prefill gives 400. Reject the plan (PO review reject, the level agrees): the WO is `completed`.
3. `POST .../{id}/update` before Finish Project → 400.

## FE

- Remove "Submit" of a WO plan on the Well menu.
- Create Project follows the WO detail `actions`; show the prefill 400 message.
- Finish Project pop-up: call the Action Plan update after Finish Project succeeded.
- Show the Create Work Order 400 of an incomplete Action Plan key.

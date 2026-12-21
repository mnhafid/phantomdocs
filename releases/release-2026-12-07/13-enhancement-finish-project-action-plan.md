# 13 — Enhancement: Finish Project updates the Work Order Action Plan and makes it done

- **Ticket / PR:** WO-T65 (no Jira), phantom PR [#1752](https://github.com/oceaninov/phantom/pull/1752) (commits `6bc48f2a`, `9dcfb8c2`). Bruno: [#294](https://github.com/oceaninov/phi-phantom-collections/pull/294).
- **Recorded:** 21 Dec 2026
- **Status:** PR open. WO + Action Plan + Finish tests 695 / 695; full suite 7694, only the 27 known baseline failures. Curl on a local WebApi with the dev DB passed 21 Dec (WO `0327/WO/PO/2026`).

## Why

Finish Project of a project made from a Work Order with an Action Plan must save the actual plan values and close the plan (user, 21 Dec).

## Changes

- `POST /projects/finish`: optional one Action Plan key (`artificial_lift_installation | choke_adjustment | sonolog_bjp_update | artificial_lift_update | well_test`), a JSON object with the same inner JSON as Create Work Order. It updates the plan in the finish transaction (no new approval; type, well, WO number and artificial lift activity / method locked). The plan becomes done (`status: done`, `done_at`) with or without the key.
- `POST /projects/finish` response now has `data { project_id, status, action_plan { id, source, status, changed_fields } | null }`.
- `POST /well-surveilence/action-plans/{phss|pep}/{id}/update`: no longer needs a finished project; a finished project still makes the plan done.
- Fix: an update without `assigned_department` keeps the plan's department (it was cleared).

## FE note

- The Finish Project pop-up can send the plan values in the same call as the finish (one key, JSON object, like Create WO). It no longer needs a second call to the Action Plan update.
- Read `data.action_plan.status` (done) from the Finish response.
- Until WO-T62 (phantom PR #1695) is merged, a disposition PIC who sends the key gets 400 "Action plan not found".

## Data / migration

None (uses the WO-T64 `done_at` / `done_by` columns).

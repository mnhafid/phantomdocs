# 09 — Fix: My Task List shows a WO at Level 1 / 2 with no approval flow

- **Ticket / PR:** WO-T49, [PHI-3819](https://digiitphi.atlassian.net/browse/PHI-3819) (reopened), phantom PR [#1702](https://github.com/oceaninov/phantom/pull/1702), branch `fix/PHI-3819-wo-level-no-flow-task` (commit `5827f04c`). Bruno: [#280](https://github.com/oceaninov/phi-phantom-collections/pull/280).
- **Recorded:** 16 Dec 2026
- **Status:** PR open. Task list + WO tests 280 / 280; full suite 7146, only the 27 known baseline failures. Curl on dev passed 16 Dec (`phi.wo.osf.senior` WO tasks 20 → 50).

## Why

QA (3 Dec, reopened 6 Dec): `phi.wo.osf.senior` got the N3 approval notification for a WO at Level 1, but My Task List and Need Approval were empty. Before the flow is set, any user of the Level's department can approve and set the flow, but the task list matched only copied approvers.

## Changes

- `GET /my-task-list`, `GET /my-approval-list`, `GET /my-task-badge`: `work_order_approval` also holds a `waiting_approval` WO at Level 1 / 2 that has no approvers at that Level, for a user of the Level's department (Level 1 = Request To, Level 2 = the transfer target).
- After the flow is set: only its approvers (no change).

## FE note

- No request or response field change. The Dashboard shows these WOs in the existing `work_order_approval` group.

## Data / migration

None.

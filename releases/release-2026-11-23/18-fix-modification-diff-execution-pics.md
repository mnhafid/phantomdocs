# 18 — Fix: `modification-diff` returns `execution_pics` (id, name, email), not ids

- **Ticket / PR:** PHI-2243, branch `feat/PHI-2243-diff-execution-pics` (from `origin/phi-dev` cf282368), worktree `.worktrees/ap-diff-execution-pics`
- **Recorded:** 26 Nov 2026
- **Status:** PR #1555 open (commit 794dd4eb); build OK, ActionPlan tests 291/291 (26 Nov 2026)

## Why

QA list item 6: `GET /well-surveilence/action-plans/{source}/{id}/modification-diff` sent the stored snapshot ids
`execution_pic_ids: ["guid"]`. The FE needs `execution_pics` as an array of objects, like the detail.

## Changes

`ActionPlanApprovalService.GetModificationDiffAsync`:
- `original` and `proposed`: `execution_pic_ids` (or legacy `execution_pic_id`) → `execution_pics: [{id, name, email}]`. One user query for both snapshots.
- `changes[]`: `field` `execution_pic_ids` / `execution_pic_id` → `execution_pics`; `original` / `proposed` are the object arrays.
- Unknown ids are left out (same as the detail). Snapshots without a PIC key do not change.
- The stored snapshots do not change (the approve step still reads ids).

Test: `ActionPlanApprovalTests` Modify flow asserts `execution_pics` in `changes[]` and in `proposed`.

## Deploy steps

No SQL, no config. **FE:** read `execution_pics` (objects) in the diff; `execution_pic_ids` is gone from the diff answer.

## Verification

`GET .../modification-diff` of a Modify cycle that changed the PICs → `changes[].field = "execution_pics"`, items have `id`, `name`, `email`.

# 16 — Enhancement: `can_action` on the Action Plan list and detail (was `is_can_review`)

- **Ticket / PR:** PHI-2243 (Action Plan approval), branch `feat/PHI-2243-can-action` (from `origin/phi-dev` c3de24ac), worktree `.worktrees/ap-can-action`
- **Recorded:** 26 Nov 2026
- **Status:** PR #1551 open (commit 3989e730); build OK, ActionPlan tests 291/291 (26 Nov 2026)

## Why

The list flag `is_can_review` means "the plan waits for an action from me", not "I can review".
The detail had no flag with the same meaning, so the FE could not show the same badge on the detail page.

## Changes

- PEP and PHSS list rows: response field `is_can_review` → `can_action`. The rule does not change (entry 12).
- PEP and PHSS list query filter: `?is_can_review=true|false` → `?can_action=true|false`. Other values are a 400 ("can_action must be true or false").
- PEP and PHSS detail: new field `can_action`, same rule as the list row. `ResolveAsync` builds a one-plan `ActionPlanListReviewScope` and calls `CanAct`.
- Detail `can_review`, `can_approve`, `can_reject` do not change.

| approval_status | `can_action = true` for |
|---|---|
| `waiting_review` | PO review pool (161) |
| `modify_in_approval` | approver of the pending level with 162 or 163; or the SSDP creator on its own level |
| `reject_in_approval` | approver of the pending level with 163 |

Files: `ActionPlanApprovalAccess.cs`, `ActionPlanPepDto.cs`, `ActionPlanPepService.cs`, `ActionPlanPhssDto.cs`, `ActionPlanPhssService.cs`,
`Tests/ActionPlanApprovalTests.cs` (list tests renamed; they also assert the detail `can_action` equals the list flag).

## Deploy steps

No SQL, no config. **FE breaking:** the FE must read `can_action` instead of `is_can_review` and send `?can_action=` instead of `?is_can_review=`.
The old query name is now ignored (no filter), so an old FE gets all rows.

## Verification

1. As the PO: a `waiting_review` plan has `can_action=true` in the list and the detail.
2. Modify round: Manager 1 `true`, Manager 2 `false`; after Manager 1 approves, Manager 2 `true`.
3. Reject round: Manager 1 `true` (163); Manager 2 `false` until Manager 1 agrees.
4. `?can_action=true` returns the same rows as the flag `true`.

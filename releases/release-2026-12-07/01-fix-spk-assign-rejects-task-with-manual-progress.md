# 01 — Fix: a task with manual progress cannot connect to its first SPK

- **Ticket / PR:** no ticket, [PR #1634](https://github.com/oceaninov/phantom/pull/1634) (branch `fix/spk-assign-reject-task-with-progress`, head `606ed082`)
- **Recorded:** 7 Dec 2026
- **Status:** PR open, **approved** by mnhafid on 7 Dec 2026 ([review](https://github.com/oceaninov/phantom/pull/1634#pullrequestreview-6215623115)); mergeable; not merged yet

## Why

Prod anomaly: project task `fa88c61a` (1.3.1.7.16 "Delivery Time Hot Bend") shows **141.19%** actual progress.
`GET /projects/tasks/progress?project_task_schedule_id=…` returns `[]` for days that have actual progress.

| Source | Dates | Total |
|---|---|---|
| Manual `project_task_progresses` | 02-06, 17-06, 28-06, 13-07 | 60% |
| Approved SPK progress (SPK `012/SPK/4710002183/PPZ9/2026`) | 31-08 … 22-10 | 81.19% |

The SPK was created on 2026-07-15, two days after the last manual entry.
The create flow connected the task to the SPK and did not check for existing progress. After that:

- SPK progress supplies the task's actuals, but the manual days stay on `project_task_schedules`. The two sources are added together.
- `FindProjectTaskProgressAsync` reads only `spk_boq_progresses` when `spk_id` is set. The manual entries disappear from the detail API.

The old guard ("Cannot connect SPK BOQ because the project task already has progress", #926) covers only
`ConnectProjectTaskSpkVariousWbsAsync`.

## Changes

New rule in `ProjectTaskSpkMirror`: a task with **no active SPK** and a **positive net manual progress**
(Σ `project_task_progresses.progress_addition`) cannot connect to an SPK.
Message: `Cannot connect project task to SPK because the project task already has manual progress`.

The rule applies at these points:

| Where | Method | Result |
|---|---|---|
| SPK create | `SpksService.CreateSpkAsync` | check before the transaction → `IsSuccess = false` |
| Modify BoQ | `SpkModificationsService.ModifySpkBoqAsync` | added items' tasks checked in validation → 400 |
| Task-BoQ submit with an explicit `spk_id` | `ProjectTaskBoqsService.SetProjectTaskBoqAsync` | 400 (the inferred path finds only SPKs the task already has, so it is never a first connection) |
| Any other caller | `ProjectTaskSpkMirror.AssignAsync` | last line of defence when a new primary assignment is made |

Still allowed (on purpose):

- A task that already has an SPK (multi-SPK, ADR 0007). SPK progress already drives its actuals.
- Manual progress corrected back to 0 (for example +10 then −10).
- Schedule actuals with no manual entry behind them (for example from a canceled SPK).
  This is why the check reads `project_task_progresses` and not `ActualProgress > 0` like #926.

## Tests

- New `SpkAssignManualProgressGuardTests`, 7 cases: reported case, corrected to zero, schedule-only actual,
  task already has an SPK, `AssignAsync` throws and connects nothing, no progress succeeds, second SPK allowed.
- Related suites (`ProjectTaskSpkAssignment`, `SpkModification*`, `ProjectTaskBoq*`, `SpksService*`, `MultiSourceSpk`, `SpkCreate*`): 128 passed, 0 failed.
- Full suite locally: 169 failures, none in the changed code. Most are TestHost integration classes that cannot run on
  the local .NET 10 runtime. The rest (`DepartmentSysRoleAclTests`, `WellAlertS2S3Tests` locale, `PhantomJsonFormatterTests`) do not call the changed code.

## Deploy steps

No SQL, no migration, no config. **FE:** SPK create, Modify BoQ and Task-BoQ submit can now fail with the message above.
Show it to the user.

## Verification

1. Find a task with no SPK and a positive Σ `project_task_progresses.progress_addition`.
2. Create an SPK with a BoQ line on that task → the create fails with the message above. No `spk_id` is set on the task.
3. Do the same on a task with no manual progress → the create succeeds.

## Open (not in this PR)

- Task `fa88c61a` still shows 141.19%. Which source wins (manual or SPK) is a **business decision**.
- A prod audit is needed for other tasks that have `spk_id` set and still have `project_task_progresses` rows.
- The diagnostic queries (`project-task-orphan-actual-diagnostic.sql`) are not in the PR and not in docs.

# Release week 7 Dec 2026

This folder records each change for the release in the week of 7–11 Dec 2026.
The release date is not fixed. Rename the folder when the date changes.

## Rules

- One file per change: `NN-<type>-<topic>.md` (type: `feature`, `enhancement`, `fix`, `data`, `config`).
- Each file has: why, changes, deploy steps (SQL, Retina, config), verification, status.
- Number = highest number in the folder + 1. More than one session writes here: run `ls` again just before you make a file. Never change a number that is in use.
- Add a row to the table below for each new file.

## Changes

| # | Type | Topic | Ticket / PR | Status |
|---|------|-------|-------------|--------|
| 01 | fix | [A task with manual progress cannot connect to its first SPK](01-fix-spk-assign-rejects-task-with-manual-progress.md) | no ticket / PR #1634 | PR open, approved 7 Dec; data fix for task `fa88c61a` waits for a business decision |
| 02 | enhancement | [The NWD Gantt list shows every department's projects](02-enhancement-nwd-gantt-all-departments.md) | no ticket (PHI-2265 area) / branch `feat/nwd-gantt-all-departments` | staged, not built or tested |
| 03 | enhancement | [The project detail gives its Work Order and the WO's Action Plan](03-enhancement-project-detail-work-order-action-plan.md) | no ticket / PR #1663 | PR open, built, tests pass |
| 04 | enhancement | [Create Work Order makes the Action Plan; update of a Work Order Action Plan](04-enhancement-action-plan-from-work-order.md) | WO-T56 / PR #1672 | Merged in `phi-dev` (`a52c6994`); dev curl passed 14 Dec |
| 05 | enhancement | [The Work Order Action Plan follows the WO execution](05-enhancement-wo-action-plan-follows-execution.md) | WO-T57 / PR #1682 | PR open, built, tests pass, curl passed 14 Dec |
| 06 | enhancement | [Modify of an approved WO; plan checks when the Senior proposes](06-enhancement-wo-modify-approved-and-proposal-checks.md) | WO-T61 / PR #1682 | PR open, built, tests pass, curl passed 15 Dec |
| 07 | fix | [The disposition PIC of a Work Order sees its Action Plan](07-fix-wo-disposition-pic-sees-action-plan.md) | WO-T62 / PR #1695 | PR open, built, tests pass, curl passed 15 Dec |
| 08 | fix | [A well remark is saved with the user who wrote it](08-fix-well-remark-created-by.md) | PHI-2991 / PR #1701 | PR open, built, tests pass, curl passed 16 Dec |
| 09 | fix | [My Task List shows a WO at Level 1 / 2 with no approval flow](09-fix-wo-level-no-flow-my-task-list.md) | WO-T49, PHI-3819 / PR #1702 | PR open, built, tests pass, curl passed 16 Dec |
| 10 | fix | [Login links the user to the Phantom role of each SYSROLE](10-fix-login-sysrole-casbin-g-rows.md) | no ticket / PR #1711 | PR open, built, tests pass, curl passed 17 Dec |
| 11 | fix | [The WO Modification Comparison shows each Action Plan field with display values](11-fix-wo-modification-comparison-display.md) | WO-T63 / PR #1738 | PR open, built, tests pass, curl passed 21 Dec |
| 12 | enhancement | [The Action Plan becomes "done" after the Finish Project update](12-enhancement-action-plan-status-done.md) | WO-T64 / PR #1738 | PR open, built, tests pass; migration not applied |
| 13 | enhancement | [Finish Project updates the Work Order Action Plan and makes it done](13-enhancement-finish-project-action-plan.md) | WO-T65 / PR #1752 | PR open, built, tests pass, curl passed 21 Dec |

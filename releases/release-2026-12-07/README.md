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
| 03 | enhancement | [The project detail gives its Work Order and the WO's Action Plan](03-enhancement-project-detail-work-order-action-plan.md) | no ticket / branch `feat/project-detail-wo-action-plan` | staged, not built or tested |

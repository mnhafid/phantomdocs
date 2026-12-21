# 12 — Enhancement: the Action Plan becomes "done" after the Finish Project update

- **Ticket / PR:** WO-T64 (no Jira), phantom PR [#1738](https://github.com/oceaninov/phantom/pull/1738) (commit `eecbc249`, with WO-T63), branch `fix/WO-T63-modification-display`.
- **Recorded:** 21 Dec 2026
- **Status:** PR open. Action Plan + Work Order tests 684 / 684; full suite 7501, only the 27 known baseline failures. **Migration not applied to dev; no curl yet.**

## Why

Finish Project of a project made from a Work Order that has an Action Plan opens the Action Plan modal. The update there must make the plan done. Before, nothing stored "done": the plan stayed on_schedule, then overdue.

## Changes

- `POST /well-surveilence/action-plans/{phss|pep}/{id}/update` after the WO's project is finished: sets `done_at` / `done_by` the first time. A later update keeps the first time.
- Status `done` comes first (before routing, rejected, overdue, on_schedule).
- List: filter `status=done` = done plans; `overdue`, `on_schedule`, `upcoming` exclude them. View `history` lists done plans; view `ongoing` (default) no longer does.
- Detail: new `done_at`.

## FE note

- Add a badge for the status `done`.
- A done plan is in the History tab, not in Ongoing.
- The detail has `done_at` (`dd-MM-yyyy HH:mm:ss`, null when not done).

## Data / migration

- Migration `20261221100000_AddActionPlanDone`: `done_at` (datetime), `done_by` (uniqueidentifier), nullable, on `phss_action_plan` and `pep_action_plan`. No backfill.

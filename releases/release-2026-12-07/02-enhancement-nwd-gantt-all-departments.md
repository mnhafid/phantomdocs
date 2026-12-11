# 02 — Enhancement: the NWD Gantt list shows every department's projects

- **Ticket / PR:** no ticket yet (NWD Gantt is PHI-2265), branch `feat/nwd-gantt-all-departments`, staged only
- **Recorded:** 9 Dec 2026
- **Status:** code staged, not built, not tested, not committed

## Why

The NWD page is shared by Drilling Z9, WLI Z9 and Projects Z9 (PRD Sprint 4, NWD module: one color per department).
`GET /projects/nwd/list` and `/projects/nwd/overview` already return all departments.
`GET /projects/nwd` (the Gantt) and its export kept the caller's departments, so the Gantt and the cards did not agree.
The user decided on 9 Dec 2026: the Gantt list gets all projects with no department filter.

## Changes

- `ProjectsService.Nwd.cs` `GetNwdBaseQueryAsync`: the department filter applies only when `need_approval=true` (Approval tab).
- Overview and Draft tabs (`status=...`) return every department's projects.
- `GET /projects/nwd/export` uses the same query, so it changes the same way.
- Request and response shape do not change.
- New test `ProjectsNwdGanttScopeTests.GanttList_ShowsEveryDepartment`.

## Open

- A card click opens `GET /projects/{id}`. For another department's project this is 404, except for a
  Project-Read-only caller with `view_only=true`. The PRD item "6. Click Behavior" says the view-only project is
  still TBC with PHI. The Gantt tab (`/projects/{id}/gantt`) has no `view_only` at all.
- The Draft tab now also shows other departments' draft and canceled projects. Confirm this is wanted.

## Deploy steps

None (no SQL, no Retina, no config).

## Verification

```bash
curl -s "$BASE/api/v1/projects/nwd?sub_category=DLC&year_start=2026&status=in%20progress|finished" \
  -H "Authorization: Bearer $TOKEN"
```

Expected: cards from more than one department (for example Drilling Z9 and WLI Z9). With `need_approval=true`: only the caller's departments.

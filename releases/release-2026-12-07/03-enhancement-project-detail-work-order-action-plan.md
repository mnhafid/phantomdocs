# 03 — Enhancement: the project detail gives its Work Order and the WO's Action Plan

- **Ticket / PR:** no ticket, [phantom PR #1663](https://github.com/oceaninov/phantom/pull/1663), branch `feat/project-detail-wo-action-plan`
- **Recorded:** 11 Dec 2026
- **Status:** PR open (commit e8797392). Built 11 Dec; new tests pass; full suite has only the 30 failures that are also on clean `phi-dev`

## Why

The project detail gave only `work_order_id` and `wo_number`. The FE had to call the WO detail and then the AP detail.
The link is `projects.work_order_id` → `work_orders.action_plan_source` (`phss` | `pep`) + `action_plan_id`.

## Changes

- `GET /projects/{id}` (and the `POST /projects/{id}` update response) has two new fields:
  - `work_order`: `id`, `wo_number`, `title`, `status`, `request_to`, `schedule_kind`, `action_plan_source`, `action_plan_id`.
    Null when the project has no WO or the WO is deleted. `action_plan_source` / `action_plan_id` are null when the WO has no action plan.
  - `action_plan`: the same format as `GET /well-surveilence/action-plans/{source}/{id}`
    (`ActionPlanPhssDetailDto` or `ActionPlanPepDetailDto`; the source is `work_order.action_plan_source`).
    Null when there is no WO, the WO has no action plan, the plan is deleted, or the caller may not see it (action plan visibility, PHI-2442).
- `work_order_id` and `wo_number` do not change.
- The action plan detail (PHSS and PEP) gives `well: { id, name }` (name = `wells.well_name`, "" when empty; null when the plan has no well).
  This changes `GET /well-surveilence/action-plans/{phss|pep}/{id}` (and `/mine`) too, so the project's `action_plan` keeps the same format. Tests: `ActionPlanDetailWellTests`.
- `ProjectsService` gets two optional constructor parameters: `IActionPlanPhssService`, `IActionPlanPepService` (resolved by DI). The AP data comes from their `GetByIdAsync`, so the format and rules are the same as the AP detail page.
- Bruno: `Project/Get Project.yml` docs + 2 examples, [phi-phantom-collections PR #271](https://github.com/oceaninov/phi-phantom-collections/pull/271).
- Docs: `WorkOrder/04-Endpoint-Figma-Screens.md` section 16.
- New files: `ProjectsService.WorkOrderLink.cs`, `ProjectWorkOrderLinkDto.cs`, tests `ProjectDetailWorkOrderLinkTests.cs`.

## Deploy steps

None (no SQL, no Retina, no config).

## Verification

```bash
curl -s "$BASE/api/v1/projects/$PROJECT_ID" -H "Authorization: Bearer $TOKEN" | jq '.data | {work_order_id, wo_number, work_order, action_plan}'
# action_plan must equal the AP detail:
curl -s "$BASE/api/v1/well-surveilence/action-plans/$SOURCE/$ACTION_PLAN_ID" -H "Authorization: Bearer $TOKEN" | jq '.data'
```

Expected for a project made from a WO with an action plan:

```json
{
  "work_order_id": "…",
  "wo_number": "0252/WO/PO/2026",
  "work_order": {
    "id": "…", "wo_number": "0252/WO/PO/2026", "title": "…", "status": "on_going",
    "request_to": "projects", "schedule_kind": "project",
    "action_plan_source": "phss", "action_plan_id": "…"
  },
  "action_plan": { "…": "same body as the AP detail endpoint" }
}
```

## FE note

- `action_plan` has the same shape as the AP detail page, so the FE can reuse that component.
- Use `work_order.action_plan_source` to know if it is the PHSS or the PEP shape.
- `action_plan.well` = `{ id, name }`; null when the plan has no well. The AP detail page gets the same new field.
- Both `work_order` and `action_plan` can be null. Hide the row when the object is null.
- `action_plan` can be null while `work_order.action_plan_id` is set: the caller may not see the plan, or it is deleted.

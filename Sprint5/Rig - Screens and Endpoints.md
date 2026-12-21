# Rig Movement and Rig Productivity: screens and endpoints

For each Figma screen: the endpoints the frontend calls. **Existing** means the endpoint is already on `phi-dev` (checked in code on 2026-12-17). **New** means this sprint builds it.

All routes are under `/api/v1`. All need a logged-in user (R3ComponentFilter). JSON is snake_case. Dates are `dd-MM-yyyy` (project convention). The response envelope is the usual `{ code, message, data }` from `ApiResponseHelper`.

Related: [Important differences](Rig%20-%20Important%20Differences.md) (the "build default" decisions used below), [Rig Microslices](Rig%20Microslices/README.md).

## Screen map

| Screen | Figma | Endpoint | Status |
|---|---|---|---|
| Tabs Well Program / Rig Movement / Rig Productivity | RM 01, RP 01 | none (FE routing) | - |
| Rig Movement KPI cards | RM 01 | `GET /projects/overview?category=wellservice` | Existing |
| Rig Movement Gantt + search + year filter | RM 01 to RM 05 | `GET /projects/rigs` | **New** |
| Gantt hover popup | RM 03 | same response as the Gantt (no extra call) | **New** |
| Export | RM 01 | `GET /projects/rigs/export` | **New** |
| Add Project form | RM 06 | `POST /projects` | Existing |
| Add Project: rig dropdown | RM 06 | `GET /master/rigs?is_active=true&working_area=` | Existing |
| Add Project: Field, Area, Plant, Well dropdowns | RM 06 | `GET /fields/all`, `GET /areas/all`, `GET /plants/all`, `GET /wells/all` | Existing |
| Simple schedule (with Depth) | L22 | `POST /projects/{id}/tasks/simple-schedule` + new `depth` field | Existing, **changed** |
| Project Details: Project Information | RM 08, L21 | `GET /projects/{id}` | Existing |
| Rig Productivity: filters Field, Area | RP 01 | `GET /fields/all`, `GET /areas/all` | Existing |
| Rig Productivity: HP filter | RP 01 | `GET /master/rigs` (distinct `capacity`) | Existing |
| Rig Productivity: summary cards, chart, rig list | RP 01, RP 06 | `GET /rigs/productivity` | **New** |
| Detail Rig: summary + tab Wells | RP 02 | `GET /rigs/productivity/{rigId}` | **New** |
| Detail Rig: tab NPT Entries | RP 03 | `GET /rigs/productivity/{rigId}/npt` | **New** |
| Input NPT form | RP 04 | `POST /rigs/productivity/npt` | **New** |
| NPT category dropdown | RP 04 | `GET /custom-configurations?name=rig_npt.category` (LOV row) | Existing table, **new row** |
| Master rig ownership (Own / Rental) | RP 01 legend, list dot | `GET/POST /master/rigs...` + new `ownership` field | Existing, **changed** |

## New and changed endpoints

### 1. GET /projects/rigs (PHI-3954, PHI-3955, PHI-3956)

Gantt rows for rig-movement projects: category `wellservice`, with a rig.

Query:

| Name | Type | Rule |
|---|---|---|
| `working_area` | `phss` \| `pep` | Required. |
| `year_start` | int | Required. |
| `year_end` | int | Optional. Default `year_start`. Max range 2 years, and `year_end` ≥ `year_start`. |
| `keyword` | string | Optional. Case-insensitive contains on project number or description. Trimmed. |

A project is in the year range when its bar overlaps it.

Response `data`:

```json
{
  "year_start": 2026,
  "year_end": 2027,
  "rows": [
    {
      "rig_id": "guid",
      "rig_name": "BKY-05",
      "rig_capacity": "1000 HP",
      "cards": [
        {
          "id": "guid",
          "project_no": "971C226WO015",
          "project_description": "Perforation BKY-209",
          "from_well": "DMI-002",
          "to_well": "LMP-008",
          "area": "LMP",
          "start_date": "23-04-2026",
          "end_date": "31-07-2026",
          "status": "on_time",
          "progress": 24.0,
          "plan_status": "approved",
          "revision": 0,
          "planned_by": "WLI"
        }
      ]
    }
  ]
}
```

Rules:
- `start_date` is the start of the task named `#Mobilisasi Rig` (case-insensitive, `#` optional). If there is no such task, it is the earliest task start. If there are no tasks, it is the project start.
- `end_date` is the end of the task `#On Stream` (case-insensitive, space optional). If there is no such task, it is the latest task end. If there are no tasks, it is the project end.
- A project with no dates is left out.
- `to_well` is the project well. `from_well` is the well of the previous card of the same rig, by `start_date`. It is null for the first card.
- `status` is one of `completed`, `on_time`, `delay`, `not_started`, `late_start`. It uses the same buckets as `/projects/nwd/list`.
- `rows` are sorted by rig name. `cards` in a row are sorted by `start_date`. Rigs with no cards are left out.
- Cards of the same rig that overlap in time go in the same row. The FE puts them in lanes (RM 04).

### 2. GET /projects/rigs/export (PHI-3957)

Same query as endpoint 1. Returns an `.xlsx` file named `Rig_Movement_<WORKING_AREA>_<YEAR_START>[-<YEAR_END>]_<yyyy-MM-dd_HH.mm.ss>.xlsx`. It has one sheet with one row per card.

Columns: Rig, Rig Capacity, Project No, Project Description, From, To, Area, Start Date, End Date, Status, Progress (%).

If there are no rows, the endpoint returns an empty sheet with headers. The FE shows a toast.

### 3. Project interdependency: removed (2026-12-21)

Removed from this build on 2026-12-21. There is no interdependency table and no `/projects/{id}/interdependencies` endpoint. The Gantt cards and the export have no predecessor or successor data. The other endpoints keep their numbers.

### 4. Simple schedule: `depth` (PHI-3959)

`POST /projects/{id}/tasks/simple-schedule`: each `tasks[]` item gets an optional `depth` (decimal, metres, ≥ 0). The value is stored on `project_tasks.depth`. Task list responses that return simple schedule rows also return `depth`.

Nothing else changes. `#On Stream` stays the only required task for `wellservice`. `#Mobilisasi Rig` is optional. When it is present, the Gantt uses it (endpoint 1).

### 5. GET /rigs/productivity (PHI-3961 to PHI-3965)

Query:

| Name | Type | Rule |
|---|---|---|
| `working_area` | `phss` \| `pep` | Required. |
| `date_from`, `date_to` | `dd-MM-yyyy` | Required. `date_from` ≤ `date_to`. |
| `field_id`, `area_id` | guid | Optional. |
| `capacity` | int | Optional (HP filter). |
| `ownership` | `all` \| `own` \| `rental` | Default `all`. |
| `basis` | `per_active_day` \| `total` | Default `per_active_day`. |
| `metric` | `depth` \| `cost` | Default `depth`. |
| `keyword` | string | Optional. Rig name or current well, case-insensitive, trimmed. It filters `rigs` only. |

Response `data`:

```json
{
  "summary": {
    "productivity": 1.2, "productivity_vs_previous_pct": 20.0,
    "average_days_per_well": 23.2, "wells_completed": 111,
    "total_npt_days": 129.9, "npt_entries": 39
  },
  "chart": {
    "basis": "per_active_day", "metric": "depth", "unit": "m/day",
    "average": 98.0,
    "bars": [{ "rig_id": "guid", "rig_name": "BKY-05", "ownership": "own", "value": 139.0, "vs_average_pct": 41.0, "active_days": 327, "npt_hours": 194.0 }]
  },
  "rigs": [
    { "rig_id": "guid", "rig_name": "BKY-05", "ownership": "own", "capacity": 1000,
      "current_well": "BDK-001-2612", "wells_completed": 16, "productivity": 1.5,
      "vs_previous_pct": 12.0, "npt_days": 9.8, "cost": 1034.32 }
  ]
}
```

Rules (from the PRD, PHI-3962):
- **Wells completed** for a rig: count of its `wellservice` projects with progress ≥ 100 whose end date is in the period.
- **Productivity** for a rig: wells completed ÷ period in months. Months = period days ÷ 30.4375, minimum 1.
- **Summary productivity**: Σ rig productivity ÷ number of counted rigs, rounded to 1 decimal. A counted rig has at least one project that overlaps the period.
- **vs previous**: the same calculation for the period of the same length just before. `(current − previous) ÷ previous × 100`. Null when previous is 0.
- **Average days per well**: Σ actual days of completed projects ÷ wells completed. Actual days = end − start + 1.
- **Total NPT**: Σ `duration_hours` of NPT entries in the period ÷ 24.
- **Active days** for a rig: the number of days in the period that are covered by at least one of its project spans.
- **Depth**: Σ `project_tasks.depth` of the rig's projects in the period.
- **Cost**: the project cost (the source is decided in the plan).
- Value per basis: `per_active_day` = sum ÷ active days. `total` = sum. A rig with 0 active days gets 0.
- **Current well**: the well of the rig's latest project that is not completed and has started by `date_to`.
- Units: `m/day`, `m`, `USD/day`, `USD`.

### 6. GET /rigs/productivity/{rigId} (PHI-3966)

Same period query as endpoint 5. Returns:
- `rig`: id, name, ownership, capacity.
- `summary`: productivity, wells_completed, avg_days_per_completed_well, npt_days.
- `wells`: well_name, project_id, start_date, end_date (null = running), days_actual, npt_days, cost.

### 7. GET /rigs/productivity/{rigId}/npt (PHI-3966)

Same period query. Returns a list of: id, date, well_id, well_name, category, duration_hours, cause, remarks, cost. Sorted by date, newest first.

### 8. POST /rigs/productivity/npt (PHI-3966)

```json
{ "rig_id": "guid", "well_id": "guid", "category": "string", "cause": "string",
  "date": "26-10-2026", "duration_hours": 15.5, "remarks": "optional", "cost": 0 }
```

Validation:
- `rig_id`, `well_id`, `category`, `cause`, `date` and `duration_hours` are required.
- `duration_hours` is > 0 and ≤ 24.
- `cost` is optional and ≥ 0.
- The rig must be active.
- `category` must be in the `rig_npt.category` list.
- On error: HTTP 400, code `"01"`.

### 9. master_rigs `ownership`

Values: `own`, `rental` or null. It is accepted on create and update of `/master/rigs`, and returned on list and detail.

## Decisions made in the code (2026-12-17, confirm with the PO / FE)

Built in `.worktrees/rig-movement-productivity` (branch `feat/rig-movement-productivity`). The code is staged, not committed, and the migration is not applied.

- **Migration:** `20261217100000_AddRigMovementProductivity`, with the twin SQL `DataAccess/Database/20261217100000_AddRigMovementProductivity.sql`.
  - New table: `rig_npt_entries`.
  - New columns: `master_rigs.ownership` and `project_tasks.depth`.
  - New LOV row: `custom_configurations` `rig_npt.category` with "Category 1 (Ok)", "Category 2", "Category 3", "Category 4 (Severe)".
- **Cost (Rig Productivity):** the project actual cost in USD, from the same helper as Project Details (`ProjectsHelper.CalculateProjectCost`; IDR is converted with the configured USD rate).
- **`planned_by`:** the full name of the user who created the project. The Figma example shows "WLI".
- **Excluded from the Gantt:** projects with status draft or canceled (the same as the NWD list).
- **Rigs with no working area:** they show on both the PHSS and the PEP Rig Productivity screens.
- **Depth on rebaseline:** depth is saved when the simple schedule is created. A rebaseline does not carry depth yet. This needs a follow-up ticket.

## Not built in this sprint (open with the PO)

- The Entitas filter (RP 05). It is not in the PRD.
- Project interdependency (PHI-3958 Add Project, PHI-3960 Project Details predecessor / successor, the Gantt interdependency lines). Removed on 2026-12-21.
- From / To fields on Add Project. `from_well` and `to_well` are derived instead (endpoint 1).
- The "Rig Movement condition" field.
- Depth from OpenWells. Depth comes from the simple schedule for now.

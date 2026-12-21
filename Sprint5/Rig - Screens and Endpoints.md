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
| Rig Productivity: HP filter | RP 01 | none: fixed PRD ranges (All, 0 - 499, 500 - 999, 1000 - 1999, 2000 >) sent as `capacity_min` / `capacity_max` | - |
| Rig Productivity: summary cards | RP 01 | `GET /rigs/productivity/summary` | **New** |
| Rig Productivity: bar chart | RP 01, RP 06 | `GET /rigs/productivity/chart` | **New** |
| Rig Productivity: rig list (search, sort) | RP 01 | `GET /rigs/productivity/rigs` | **New** |
| Detail Rig: summary + tab Wells | RP 02 | `GET /rigs/productivity/{rigId}` | **New** |
| Detail Rig: tab NPT Entries | RP 03 | `GET /rigs/productivity/{rigId}/npt` | **New** |
| Input NPT: Well dropdown (wells of the rig) | RP 04 | `GET /rigs/productivity/{rigId}/wells` | **New** |
| Input NPT form | RP 04 | `POST /rigs/productivity/npt` | **New** |
| NPT category dropdown | RP 04 | `GET /custom-configurations?name=rig_npt.category` (LOV row) | Existing table, **new row** |
| Master rig ownership (Owned / Rental) | RP 01 legend, list dot | `GET/POST /master/rigs...` with `ownership_type` | Existing (phi-dev) |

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

Response `data`: an array of rows in the **same shape as the NWD Gantt** (`GET /projects/nwd`, `ProjectNwdRow` / `ProjectNwdCard`). There is no `year_start` / `year_end` wrapper.

```json
[
  {
    "id": "4b8f0c1e-1f2a-4c7e-9a51-0d6f3b2a9e11",
    "type": "rig_name",
    "rig_name": "BKY-05",
    "rig_capacity": "1000 HP",
    "area": null,
    "tasks": [
      {
        "id": "0e2b7c55-8a3d-4f61-b9c2-6a1e5d4f3b20",
        "project_no": "971C226WO015",
        "rig_name": "BKY-05",
        "well": { "name": "LMP-008" },
        "area": { "name": "LMP" },
        "project_description": "Perforation BKY-209",
        "start_date": "23-04-2026",
        "end_date": "31-07-2026",
        "status": "on_time",
        "progress": 24.0,
        "from_well": { "name": "DMI-002" },
        "plan_status": "approved",
        "revision": 0,
        "planned_by": "R3 Test agil"
      }
    ]
  }
]
```

| Field | NWD Gantt | Rig Movement |
|---|---|---|
| Row `id`, `type`, `rig_name`, `rig_capacity`, `area`, `tasks` | yes | yes. `id` = rig id, `type` = `rig_name`, `area` = null. |
| Card `id`, `project_no`, `rig_name`, `well`, `area`, `project_description`, `start_date`, `end_date`, `status`, `progress` | yes | yes, same names. `well` and `area` are `{ "name": ... }` or null. |
| Card `perizinan`, `land_acquisition`, `site_preparation` | yes | no (NWD milestones, not used for well service) |
| Card `from_well`, `plan_status`, `revision`, `planned_by` | no | yes (rig movement only) |

Rules:
- `start_date` is the start of the task named `#Mobilisasi Rig` (case-insensitive, `#` optional). If there is no such task, it is the earliest task start. If there are no tasks, it is the project start.
- `end_date` is the end of the task `#On Stream` (case-insensitive, space optional). If there is no such task, it is the latest task end. If there are no tasks, it is the project end.
- A project with no dates is left out.
- `well` is the project well (the destination). `from_well` is the well of the previous card of the same rig, by `start_date`. It is null for the first card.
- `status` is one of `completed`, `on_time`, `delay`, `not_started`, `late_start`. It uses the same buckets as `/projects/nwd/list`, not the NWD Gantt buckets.
- Rows are sorted by rig name. `tasks` in a row are sorted by `start_date`. Rigs with no cards are left out. Empty → `data: []`.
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

### 5. GET /rigs/productivity/summary, /chart and /rigs (PHI-3961 to PHI-3965)

The RP 01 page uses 3 endpoints. All 3 take the same page filters: `working_area`, `date_from`, `date_to` (or `period`), `field_id`, `area_id`, `capacity_min`, `capacity_max` and `ownership_type`.
- `/summary` returns the `summary` object below as `data`.
- `/chart` also takes `basis` and `metric`, and returns the `chart` object as `data`.
- `/rigs` also takes `keyword`, `sort_column` and `sort_order`, and returns the `rigs` array as `data`.

Query:

| Name | Type | Rule |
|---|---|---|
| `working_area` | `phss` \| `pep` | Required. |
| `date_from`, `date_to` | `dd-MM-yyyy` | Required unless `period` is sent. `date_from` ≤ `date_to`. |
| `period` | `1D` \| `1W` \| `1M` \| `1Y` | Optional preset that ends today: 1D = today, 1W = last 7 days, 1M / 1Y = from the same day last month / year + 1. Overrides `date_from` and `date_to`. Also accepted by endpoints 6 and 7. Error: `period must be one of: 1D, 1W, 1M, 1Y`. |
| `field_id`, `area_id` | guid | Optional. |
| `capacity_min`, `capacity_max` | int ≥ 0 | Optional HP range, inclusive, on `master_rigs.capacity`. PRD buttons: 0 - 499, 500 - 999, 1000 - 1999 (`min` + `max`), 2000 > (`min=2000` only). A rig with no capacity drops out when a bound is set. Error when min > max. |
| `ownership_type` | `all` \| `owned` \| `rental` | Default `all`. |
| `basis` | `per_active_day` \| `total` | `/chart` only. Default `per_active_day`. |
| `metric` | `depth` \| `cost` | `/chart` only. Default `depth`. |
| `keyword` | string | `/rigs` only. Rig name contains, case-insensitive, trimmed. |
| `sort_column` | `rig_name` \| `well_name` \| `wells_completed` \| `productivity` \| `vs_average` \| `npt` \| `cost` | `/rigs` only. Default `rig_name`. Nulls go last. Ties by rig name. |
| `sort_order` | `asc` \| `desc` | `/rigs` only. Default `asc`. |

The 3 parts (each endpoint returns one of them as `data`):

```json
{
  "summary": {
    "productivity": 1.2, "trend": 20.0,
    "average_days_per_well": 23.2, "wells_completed": 111,
    "total_npt_days": 129.9, "npt_entries": 39
  },
  "chart": {
    "basis": "per_active_day", "metric": "depth", "unit": "m/day",
    "average": 98.0,
    "bars": [{ "rig_id": "guid", "rig_name": "BKY-05", "ownership_type": "owned", "value": 139.0, "vs_average_pct": 41.0, "active_days": 327, "npt_hours": 194.0 }]
  },
  "rigs": [
    { "rig_id": "guid", "rig_name": "BKY-05", "ownership_type": "owned", "capacity": 1000,
      "current_well": "BDK-001-2612", "wells_completed": 16, "productivity": 1.5,
      "vs_previous_pct": 12.0, "vs_average_pct": 25.0, "npt_days": 9.8, "cost": 1034.32 }
  ]
}
```

Rules (from the PRD, PHI-3962):
- **Wells completed** for a rig: count of its `wellservice` projects with progress ≥ 100 whose end date is in the period.
- **Productivity** for a rig: wells completed ÷ period in months. Months = period days ÷ 30.4375, minimum 1.
- **Summary productivity**: Σ rig productivity ÷ number of counted rigs, rounded to 1 decimal. A counted rig has at least one project that overlaps the period.
- **`trend`** (summary): productivity vs the period of the same length that ends the day before `date_from`. `(current − previous) ÷ previous × 100`, 1 decimal. Null when previous is 0. No request parameter.
- **Average days per well**: Σ actual days of completed projects ÷ wells completed. Actual days = end − start + 1.
- **Total NPT**: Σ `duration_hours` of NPT entries in the period ÷ 24.
- **Active days** for a rig: the number of days in the period that are covered by at least one of its project spans.
- **Depth**: Σ `project_tasks.depth` of the rig's projects in the period.
- **Cost**: the project cost (the source is decided in the plan).
- Value per basis: `per_active_day` = sum ÷ active days. `total` = sum. A rig with 0 active days gets 0.
- **Current well**: the well of the rig's latest project that is not completed and has started by `date_to`.
- **vs average** (rig list): (rig productivity − average productivity of the period) ÷ average × 100. Null when the rig has no project in the period or the average is 0. The keyword does not change the average.
- Units: `m/day`, `m`, `USD/day`, `USD`.

### 6. GET /rigs/productivity/{rigId} (PHI-3966)

Same period query as endpoint 5. Returns:
- `rig`: id, name, ownership_type, capacity.
- `summary`: productivity, wells_completed, avg_days_per_completed_well, npt_days.
- `wells`: well_name, project_id, start_date, end_date (null = running), days_actual, npt_days, cost.

### 7. GET /rigs/productivity/{rigId}/npt (PHI-3966)

Same period query. Returns a list of: id, date, well_id, well_name, category, duration_hours, cause, remarks, cost. Sorted by date, newest first.

### 7b. GET /rigs/productivity/{rigId}/wells (PHI-3966)

The Well dropdown of Input NPT. Returns `[{ "well_id": "guid", "well_name": "BDK-001-2612" }]`: the distinct wells of the rig's `wellservice` projects (not deleted, draft or canceled), sorted by name. HTTP 404 `Data not found` when the rig is unknown, deleted or not active. Empty → `[]`.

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

### 9. master_rigs `ownership_type` (already on phi-dev)

Not built here. `ownership_type` (`owned`, `rental` or null) is already on `phi-dev` (commit 2f0803f0). Rig Productivity reads it for the `ownership_type` filter and returns it on bars, rig rows and the rig detail.

## Decisions made in the code (2026-12-17, confirm with the PO / FE)

Schema: PR #1739 (`feat/rig-movement-productivity-migration`). API: `.worktrees/rig-api` (branch `feat/rig-movement-productivity-api`, on top of the schema branch). The API code is staged, not committed, and the migration is not applied.

- **Migration:** `20261221130000_AddRigMovementProductivity`, with the twin SQL `DataAccess/Database/20261221130000_AddRigMovementProductivity.sql`.
  - New table: `rig_npt_entries`.
  - New column: `project_tasks.depth`. Rig ownership is `master_rigs.ownership_type`, already on phi-dev.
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

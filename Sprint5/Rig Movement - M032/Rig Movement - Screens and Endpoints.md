# Rig Movement (M032): screens and endpoints

For each Figma screen of Rig Movement (PHI-3953 to PHI-3960): the endpoints the frontend calls. **Existing** means the endpoint is already on `phi-dev`. **New** means this sprint builds it. Updated: 2026-12-21.

All routes are under `/api/v1`. All need a logged-in user (bearer token, R3ComponentFilter). JSON is snake_case. Dates are `dd-MM-yyyy`. Every response uses the standard envelope `{ data, process_time, status, code, message }`: code `"00"` = success, `"01"` = bad request, `"99"` = server error.

Related:
- [Rig Productivity - Screens and Endpoints](../Rig%20Productivity%20-%20M029/Rig%20Productivity%20-%20Screens%20and%20Endpoints.md) (M029).
- [Important differences](../Rig%20-%20Important%20Differences.md), [Rig Microslices](../Rig%20Microslices/README.md), [Design analysis](../Rig%20-%20Design%20Analysis.md).
- Ticket files: [Rig Movement - M032](README.md). PHI-3954 has the full request / response of the Gantt.

## Change log for the FE

| Date | Change |
|---|---|
| 2026-12-21 | Path: `/projects/rig-movement` → `/projects/rigs`, export `/projects/rigs/export`. |
| 2026-12-21 | `GET /projects/rigs` returns the NWD Gantt shape (array of rows with `tasks`). |
| 2026-12-21 | Removed: project interdependency (endpoint 3) and the `predecessors` / `successors` on the Gantt cards and the export. |

## Screen map

| Screen | Figma | Endpoint | Status |
|---|---|---|---|
| Tabs Well Program / Rig Movement / Rig Productivity | RM 01 | none (FE routing) | - |
| Rig Movement KPI cards | RM 01 | `GET /projects/overview?category=wellservice` | Existing |
| Rig Movement Gantt + search + year filter | RM 01 to RM 05 | `GET /projects/rigs` (NWD Gantt shape) | **New** |
| Gantt hover popup | RM 03 | same response as the Gantt (no extra call) | **New** |
| Export | RM 01 | `GET /projects/rigs/export` | **New** |
| Add Project form | RM 06 | `POST /projects` | Existing |
| Add Project / Project Details: predecessor and successor | RM 06, L21 | `project_dependencies` on phi-dev (not in this build) | Existing (other PR) |
| Add Project: rig dropdown | RM 06 | `GET /master/rigs?is_active=true&working_area=` | Existing |
| Add Project: Field, Area, Plant, Well dropdowns | RM 06 | `GET /fields/all`, `GET /areas/all`, `GET /plants/all`, `GET /wells/all` | Existing |
| Simple schedule (with Depth) | L22 | `POST /projects/{id}/tasks/simple-schedule` + new `depth` field | Existing, **changed** |
| Project Details: Project Information | RM 08, L21 | `GET /projects/{id}` | Existing |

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

Request:

```bash
curl -s "$BASE/api/v1/projects/rigs?working_area=phss&year_start=2026&year_end=2027&keyword=perforation" \
  -H "Authorization: Bearer $TOKEN"
```

Response (`data` only; the envelope adds `process_time`, `status`, `code` = `"00"` and `message` = `Get rig movement succeed`). `data` is an array of rows in the **same shape as the NWD Gantt** (`GET /projects/nwd`, `ProjectNwdRow` / `ProjectNwdCard`). There is no `year_start` / `year_end` wrapper.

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
- Errors (400, code `"01"`): `working_area must be one of: phss, pep`, `year_start is required (e.g. 2026)`, `year_end must be a year (e.g. 2026)`, `year_end must not be before year_start`, `Year range must not exceed 2 years`. 500: `Failed to fetch rig movement`.

Error example (HTTP 400):

```json
{ "process_time": "0.20ms", "status": "failed", "code": "01", "message": "Year range must not exceed 2 years" }
```
- Cards of the same rig that overlap in time go in the same row. The FE puts them in lanes (RM 04).

### 2. GET /projects/rigs/export (PHI-3957)

Same query as endpoint 1. Errors as endpoint 1, plus 500 `Failed to export data`. Returns an `.xlsx` file named `Rig_Movement_<WORKING_AREA>_<YEAR_START>[-<YEAR_END>]_<yyyy-MM-dd_HH.mm.ss>.xlsx`. It has one sheet with one row per card.

Columns: Rig, Rig Capacity, Project No, Project Description, From, To, Area, Start Date, End Date, Status, Progress (%).

If there are no rows, the endpoint returns an empty sheet with headers. The FE shows a toast.

Request (save the file):

```bash
curl -s -OJ "$BASE/api/v1/projects/rigs/export?working_area=phss&year_start=2026&year_end=2027" \
  -H "Authorization: Bearer $TOKEN"
```

Response (HTTP 200, a file, not JSON):

```
Content-Type: application/vnd.openxmlformats-officedocument.spreadsheetml.sheet
Content-Disposition: attachment; filename=Rig_Movement_PHSS_2026-2027_2026-12-21_10.15.30.xlsx
```

| Rig | Rig Capacity | Project No | Project Description | From | To | Area | Start Date | End Date | Status | Progress (%) |
|---|---|---|---|---|---|---|---|---|---|---|
| BKY-05 | 1000 HP | 971C226WO015 | Perforation BKY-209 | DMI-002 | LMP-008 | LMP | 23-04-2026 | 31-07-2026 | on_time | 24.00 |

Errors are JSON: 400 with the messages of endpoint 1, 500 `Failed to export data`.

### 3. Project interdependency: removed (2026-12-21)

Removed from this build on 2026-12-21. There is no interdependency table and no `/projects/{id}/interdependencies` endpoint. The Gantt cards and the export have no predecessor or successor data. The other endpoints keep their numbers.

### 4. Simple schedule: `depth` (PHI-3959)

`POST /projects/{id}/tasks/simple-schedule`: each `tasks[]` item gets an optional `depth` (decimal, metres, ≥ 0). The value is stored on `project_tasks.depth`. The task responses (`GET /projects/tasks/{id}`, `GET /projects/tasks/all`) also return `depth`.

Nothing else changes. `#On Stream` stays the only required task for `wellservice`. `#Mobilisasi Rig` is optional. When it is present, the Gantt uses it (endpoint 1).

Request (only `depth` is new; the other fields are the existing simple schedule body):

```bash
curl -s -X POST "$BASE/api/v1/projects/0e2b7c55-8a3d-4f61-b9c2-6a1e5d4f3b20/tasks/simple-schedule" \
  -H "Authorization: Bearer $TOKEN" \
  -H "Content-Type: application/json" \
  -d '{
    "weight_basis": "percentage",
    "project_estimated_cost": 1000,
    "tasks": [
      { "breakdown": "1", "description": "#Mobilisasi Rig", "remarks": "", "start_date": "23-04-2026", "end_date": "30-04-2026", "predecessors": [], "estimated_cost": 200, "weight_percentage": 20 },
      { "breakdown": "2", "description": "Perforation", "remarks": "", "start_date": "01-05-2026", "end_date": "30-07-2026", "predecessors": ["1"], "estimated_cost": 700, "weight_percentage": 70, "depth": 1250.5 },
      { "breakdown": "3", "description": "#On Stream", "remarks": "", "start_date": "31-07-2026", "end_date": "31-07-2026", "predecessors": ["2"], "estimated_cost": 100, "weight_percentage": 10 }
    ]
  }'
```

Response (HTTP 201, unchanged):

```json
{
  "data": {
    "project_id": "0e2b7c55-8a3d-4f61-b9c2-6a1e5d4f3b20",
    "total_task": 3,
    "weight_basis": "percentage",
    "critical_path_computed": true,
    "errors": []
  },
  "process_time": "412.50ms",
  "status": "success",
  "code": "00",
  "message": "Project schedule saved."
}
```

Error example (HTTP 400, a negative depth):

```json
{
  "data": {
    "project_id": "0e2b7c55-8a3d-4f61-b9c2-6a1e5d4f3b20",
    "total_task": 0,
    "weight_basis": "percentage",
    "critical_path_computed": false,
    "errors": [ { "breakdown": "2", "field": "depth", "message": "Depth cannot be negative." } ]
  },
  "process_time": "8.10ms",
  "status": "failed",
  "code": "01",
  "message": "The schedule has validation errors."
}
```

Rules:
- `depth` is ignored on a header row. Null or missing is valid. It is stored with 2 decimals.
- Read back: `GET /projects/tasks/{id}` and `GET /projects/tasks/all` return `"depth": 1250.5` (or null) on each task.

## Decisions made in the code (updated 2026-12-21, confirm with the PO / FE)

Schema: PR [phantom #1739](https://github.com/oceaninov/phantom/pull/1739) (`feat/rig-movement-productivity-migration`, migration `20261221130000_AddRigMovementProductivity` with the twin SQL `DataAccess/Database/20261221130000_AddRigMovementProductivity.sql`). API: `.worktrees/rig-api` (branch `feat/rig-movement-productivity-api`, on top of the schema branch). The API code is staged, not committed, and the migration is not applied. Bruno: [phi-phantom-collections #296](https://github.com/oceaninov/phi-phantom-collections/pull/296).

- **Migration (this module):** new column `project_tasks.depth` (endpoint 4).
- **`planned_by`:** the full name of the user who created the project. The Figma example shows "WLI".
- **Excluded from the Gantt:** projects with status draft or canceled (the same as the NWD list).
- **Depth on rebaseline:** depth is saved when the simple schedule is created. A rebaseline does not carry depth yet. This needs a follow-up ticket.

## Not built in this sprint (open with the PO)

- Project interdependency (PHI-3958 Add Project, PHI-3960 Project Details predecessor / successor, the Gantt interdependency lines). Removed on 2026-12-21; `project_dependencies` on phi-dev is the source to use later.
- From / To fields on Add Project. `from_well` and `well` are derived instead (endpoint 1).
- The "Rig Movement condition" field.
- Rigless PHSS projects shown by area on the Gantt. The Gantt shows rig rows only.

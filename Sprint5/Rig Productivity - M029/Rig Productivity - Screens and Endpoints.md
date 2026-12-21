
### 5. Page filters, shared by 5a, 5b and 5c (PHI-3961, PHI-3963)

The RP 01 page calls 3 endpoints. The FE sends the same page filters to all 3, and calls them in parallel on load and on every filter change. Each endpoint returns its own part as `data`.

| Name                           | Type                         | Rule                                                                                                                                                                                                   |
| ------------------------------ | ---------------------------- | ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------ |
| `working_area`                 | `phss` \| `pep`              | Required. Case-insensitive. A rig with no working area shows on both.                                                                                                                                  |
| `date_from`, `date_to`         | `dd-MM-yyyy`                 | Required unless `period` is sent. `date_from` ≤ `date_to`.                                                                                                                                             |
| `period`                       | `1D` \| `1W` \| `1M` \| `1Y` | Optional preset that ends today: 1D = today, 1W = last 7 days, 1M / 1Y = from the same day last month / year + 1. Overrides `date_from` and `date_to`. Also accepted by endpoints 6 and 7.             |
| `field_id`, `area_id`          | guid                         | Optional. They filter the projects; the rigs stay.                                                                                                                                                     |
| `capacity_min`, `capacity_max` | int ≥ 0                      | Optional HP range, inclusive, on `master_rigs.capacity`. PRD buttons: 0 - 499, 500 - 999, 1000 - 1999 (`min` + `max`), 2000 > (`min=2000` only). A rig with no capacity drops out when a bound is set. |
| `ownership_type`               | `all` \| `owned` \| `rental` | Default `all`.                                                                                                                                                                                         |

Shared rules (PRD, PHI-3962):
- **Wells completed** for a rig: count of its `wellservice` projects with progress ≥ 100 whose end date is in the period.
- **Productivity** for a rig: wells completed ÷ period in months. Months = period days ÷ 30.4375, minimum 1.
- **Previous period**: the period of the same length that ends the day before `date_from`, with the same filters.
- **Cost**: the project actual cost in USD (service acceptances; the IDR leg is converted with the configured USD rate).
- **Depth**: Σ `project_tasks.depth` of the rig's projects (simple schedule, Rig Movement endpoint 4).

Errors (400, code `"01"`, the first error wins), the same on 5a, 5b and 5c:
- `working_area must be one of: phss, pep`
- `date_from is required (dd-MM-yyyy)` / `date_to is required (dd-MM-yyyy)` / `date_from must not be after date_to`
- `period must be one of: 1D, 1W, 1M, 1Y`
- `field_id must be a valid guid` / `area_id must be a valid guid`
- `capacity_min must be a whole number of 0 or more` (same for `capacity_max`) / `capacity_min must not be greater than capacity_max`
- `ownership_type must be one of: all, owned, rental`

An empty period returns zeros and empty arrays, not an error.

### 5a. GET /rigs/productivity/summary (PHI-3962)

The 3 summary cards. Query: the page filters only.

```bash
curl -s "$BASE/api/v1/rigs/productivity/summary?working_area=phss&period=1Y" \
  -H "Authorization: Bearer $TOKEN"
```

Response `data`:

```json
{
  "productivity": 1.2,
  "trend": 20.0,
  "average_days_per_well": 23.2,
  "wells_completed": 111,
  "total_npt_days": 129.9,
  "npt_entries": 39
}
```

| Field | Rule |
|---|---|
| `productivity` | Σ rig productivity ÷ counted rigs, 1 decimal. A counted rig has a project that overlaps the period. PRD example: 20.6 ÷ 17 = 1.2. |
| `trend` | (current − previous) ÷ previous × 100, 1 decimal. Null when the previous productivity is 0; the FE hides the badge. No request parameter. |
| `average_days_per_well` | Σ actual days of completed projects ÷ wells completed. Actual days = end − start + 1. PRD example: 2.575 ÷ 111 = 23.2. |
| `wells_completed` | Σ wells completed of all rigs. |
| `total_npt_days` | Σ NPT `duration_hours` in the period ÷ 24. PRD example: 3.117,6 ÷ 24 = 129.9. |
| `npt_entries` | Count of NPT entries in the period. |

DB: the cost query is skipped. 500: `Failed to fetch rig productivity summary`.

### 5b. GET /rigs/productivity/chart (PHI-3964)

The bar chart. Query: the page filters, plus:

| Name | Values | Rule |
|---|---|---|
| `basis` | `per_active_day` \| `total` | Default `per_active_day`. |
| `metric` | `depth` \| `cost` | Default `depth`. |

```bash
curl -s "$BASE/api/v1/rigs/productivity/chart?working_area=phss&period=1Y&basis=per_active_day&metric=depth" \
  -H "Authorization: Bearer $TOKEN"
```

Response `data`:

```json
{
  "basis": "per_active_day",
  "metric": "depth",
  "unit": "m/day",
  "average": 98.0,
  "bars": [
    { "rig_id": "guid", "rig_name": "BKY-05", "ownership_type": "owned", "value": 139.0, "vs_average_pct": 41.8, "active_days": 327, "npt_hours": 194.0 }
  ]
}
```

| `basis` | `metric` | `unit` | Bar `value` |
|---|---|---|---|
| `per_active_day` | `depth` | `m/day` | Σ depth ÷ active days |
| `total` | `depth` | `m` | Σ depth |
| `per_active_day` | `cost` | `USD/day` | Σ cost ÷ active days |
| `total` | `cost` | `USD` | Σ cost |

Rules:
- One bar for each rig with a project that overlaps the period, sorted by rig name. The FE colours the bar from `ownership_type`.
- `active_days` = days in the period covered by at least one project of the rig. A rig with 0 active days gets `value` 0.
- `average` = mean of the bar values (the dashed line). `vs_average_pct` = (value − average) ÷ average × 100; null when the average is 0.
- Hover popup: `rig_name`, `value` + `unit`, `vs_average_pct`, `active_days`, `npt_hours`. No extra call.

Extra errors: `basis must be one of: per_active_day, total`, `metric must be one of: depth, cost`. DB: the cost query runs only for `metric=cost`. 500: `Failed to fetch rig productivity chart`.

### 5c. GET /rigs/productivity/rigs (PHI-3965)

The rig list. Query: the page filters, plus:

| Name | Values | Rule |
|---|---|---|
| `keyword` | string | Rig name contains, case-insensitive, trimmed. It changes only this list. |
| `sort_column` | `rig_name` \| `well_name` \| `wells_completed` \| `productivity` \| `vs_average` \| `npt` \| `cost` | Default `rig_name`. `well_name` sorts `current_well`, `npt` sorts `npt_days`. |
| `sort_order` | `asc` \| `desc` | Default `asc`. Nulls go last in both directions. Ties by rig name. |

```bash
curl -s "$BASE/api/v1/rigs/productivity/rigs?working_area=phss&period=1Y&keyword=bky&sort_column=cost&sort_order=desc" \
  -H "Authorization: Bearer $TOKEN"
```

Response `data`:

```json
[
  {
    "rig_id": "guid",
    "rig_name": "BKY-05",
    "ownership_type": "owned",
    "capacity": 1000,
    "current_well": "BDK-001-2612",
    "wells_completed": 16,
    "productivity": 1.5,
    "vs_previous_pct": 12.0,
    "vs_average_pct": 25.0,
    "npt_days": 9.8,
    "cost": 1034.32
  }
]
```

| Field             | Rule                                                                                                                                                                                                                 |
| ----------------- | -------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| `current_well`    | Well of the rig's latest project that is not completed and has started by `date_to`. Null when none.                                                                                                                 |
| `productivity`    | The rig's wells completed ÷ months, 2 decimals.                                                                                                                                                                      |
| `vs_previous_pct` | The rig's productivity vs the previous period. Null when the previous value is 0.                                                                                                                                    |
| `vs_average_pct`  | (rig productivity − period average) ÷ average × 100. The average is the summary productivity before rounding, so the keyword does not change it. Null when the rig has no project in the period or the average is 0. |
| `npt_days`        | Σ NPT hours of the rig ÷ 24.                                                                                                                                                                                         |
| `cost`            | Σ project actual cost in USD.                                                                                                                                                                                        |

Every rig that passes the page filters is listed, also with zeros. No match → `[]`. Extra errors: `sort_column must be one of: rig_name, well_name, wells_completed, productivity, vs_average, npt, cost`, `sort_order must be one of: asc, desc`. 500: `Failed to fetch rig productivity rigs`.

### 6. GET /rigs/productivity/{rigId} (PHI-3966)

Detail Rig (RP 02): header, summary and the Wells tab. Query: `date_from` and `date_to`, or `period` (see endpoint 5).

Request:

```bash
curl -s "$BASE/api/v1/rigs/productivity/4b8f0c1e-1f2a-4c7e-9a51-0d6f3b2a9e11?date_from=01-01-2026&date_to=31-12-2026" \
  -H "Authorization: Bearer $TOKEN"
```

Response:

```json
{
  "data": {
    "rig": { "id": "4b8f0c1e-1f2a-4c7e-9a51-0d6f3b2a9e11", "name": "BKY-05", "ownership_type": "owned", "capacity": 1000 },
    "summary": {
      "productivity": 1.5,
      "wells_completed": 16,
      "avg_days_per_completed_well": 21.4,
      "npt_days": 9.8
    },
    "wells": [
      {
        "well_name": "LMP-008",
        "project_id": "9a1c3e77-2b4d-4e8f-a6c1-7d2e9f0b1a34",
        "start_date": "23-04-2026",
        "end_date": "31-07-2026",
        "days_actual": 100,
        "npt_days": 1.2,
        "cost": 310500.0
      },
      {
        "well_name": "BDK-001-2612",
        "project_id": "0e2b7c55-8a3d-4f61-b9c2-6a1e5d4f3b20",
        "start_date": "02-11-2026",
        "end_date": null,
        "days_actual": 50,
        "npt_days": 0.6,
        "cost": 120000.0
      }
    ]
  },
  "process_time": "98.10ms",
  "status": "success",
  "code": "00",
  "message": "Get rig detail succeed"
}
```

Rules:
- `wells`: one row per project of the rig that overlaps the period, sorted by start. `end_date` null = running (progress below 100).
- `days_actual` = end − start + 1; for a running project, up to `date_to` or today, whichever is earlier.
- `npt_days` of a row = NPT hours of that well in the period ÷ 24. No projects → `wells: []`.

Errors:

```json
{ "process_time": "20.00ms", "status": "failed", "code": "01", "message": "Data not found" }
```

- 404 `Data not found`: unknown or deleted rig.
- 400: the date and `period` messages of endpoint 5.
- 500: `Failed to fetch rig detail`.

### 7. GET /rigs/productivity/{rigId}/npt (PHI-3966)

Detail Rig, tab NPT Entries (RP 03). Query: `date_from` and `date_to`, or `period`.

Request:

```bash
curl -s "$BASE/api/v1/rigs/productivity/4b8f0c1e-1f2a-4c7e-9a51-0d6f3b2a9e11/npt?period=1Y" \
  -H "Authorization: Bearer $TOKEN"
```

Response (newest first):

```json
{
  "data": [
    {
      "id": "5f3e2d1c-0b9a-4876-a5c4-3b2a1f0e9d8c",
      "date": "26-10-2026",
      "well_id": "c7d6e5f4-3a2b-4c1d-8e9f-0a1b2c3d4e5f",
      "well_name": "BDK-001-2612",
      "category": "Category 2",
      "duration_hours": 15.5,
      "cause": "Waiting on cement unit",
      "remarks": "Unit arrived next shift",
      "cost": 2500.0
    }
  ],
  "process_time": "41.70ms",
  "status": "success",
  "code": "00",
  "message": "Get rig NPT entries succeed"
}
```

No entries → `data: []`. 404 `Data not found` for an unknown rig. 400: the date and `period` messages of endpoint 5. 500: `Failed to fetch rig NPT entries`.

### 7b. GET /rigs/productivity/{rigId}/wells (PHI-3966)

The Well dropdown of Input NPT (RP 04). No query.

Request:

```bash
curl -s "$BASE/api/v1/rigs/productivity/4b8f0c1e-1f2a-4c7e-9a51-0d6f3b2a9e11/wells" \
  -H "Authorization: Bearer $TOKEN"
```

Response:

```json
{
  "data": [
    { "well_id": "c7d6e5f4-3a2b-4c1d-8e9f-0a1b2c3d4e5f", "well_name": "BDK-001-2612" },
    { "well_id": "e1f2a3b4-5c6d-4e7f-8a9b-0c1d2e3f4a5b", "well_name": "LMP-008" }
  ],
  "process_time": "35.40ms",
  "status": "success",
  "code": "00",
  "message": "Get rig wells succeed"
}
```

The distinct wells of the rig's `wellservice` projects (not deleted, draft or canceled), sorted by name. Deleted wells are left out. Empty → `[]`. 404 `Data not found` when the rig is unknown, deleted or not active. 500: `Failed to fetch rig wells`.

### 8. POST /rigs/productivity/npt (PHI-3966)

Input NPT form (RP 04).

Request:

```bash
curl -s -X POST "$BASE/api/v1/rigs/productivity/npt" \
  -H "Authorization: Bearer $TOKEN" \
  -H "Content-Type: application/json" \
  -d '{
    "rig_id": "4b8f0c1e-1f2a-4c7e-9a51-0d6f3b2a9e11",
    "well_id": "c7d6e5f4-3a2b-4c1d-8e9f-0a1b2c3d4e5f",
    "category": "Category 2",
    "cause": "Waiting on cement unit",
    "date": "26-10-2026",
    "duration_hours": 15.5,
    "remarks": "Unit arrived next shift",
    "cost": 2500
  }'
```

Response (HTTP 201):

```json
{
  "data": {
    "id": "5f3e2d1c-0b9a-4876-a5c4-3b2a1f0e9d8c",
    "date": "26-10-2026",
    "well_id": "c7d6e5f4-3a2b-4c1d-8e9f-0a1b2c3d4e5f",
    "well_name": "BDK-001-2612",
    "category": "Category 2",
    "duration_hours": 15.5,
    "cause": "Waiting on cement unit",
    "remarks": "Unit arrived next shift",
    "cost": 2500.0
  },
  "process_time": "63.20ms",
  "status": "success",
  "code": "00",
  "message": "Create NPT entry succeed"
}
```

Error example (HTTP 400):

```json
{ "process_time": "0.30ms", "status": "failed", "code": "01", "message": "duration_hours must be greater than 0 and at most 24" }
```

Validation:
- `rig_id`, `well_id`, `category`, `cause`, `date` and `duration_hours` are required.
- `duration_hours` is > 0 and ≤ 24.
- `cost` is optional and ≥ 0.
- `cause` max 500 characters, `remarks` max 1000.
- The rig must be active, and the well must exist. Pick the well from endpoint 7b.
- `category` must be a key of the `rig_npt.category` list (case-insensitive). The list: `GET /custom-configurations/name/rig_npt.category` → Category 1 (Ok), Category 2, Category 3, Category 4 (Severe).
- On error: HTTP 400, code `"01"`: `rig_id is required`, `well_id is required`, `category is required`, `cause is required`, `cause must not exceed 500 characters`, `date is required (dd-MM-yyyy)`, `duration_hours is required`, `duration_hours must be greater than 0 and at most 24`, `cost must not be negative`, `remarks must not exceed 1000 characters`, `Rig not found or not active`, `Well not found`, `category must be one of: ...`. 500: `Failed to add NPT entry`.
- The well is not checked against the rig yet (open decision).

### 9. master_rigs `ownership_type` (already on phi-dev)

Not built here. `ownership_type` (`owned`, `rental` or null) is already on `phi-dev` (commit 2f0803f0). Rig Productivity reads it for the `ownership_type` filter and returns it on bars, rig rows and the rig detail.

Request (list, filtered):

```bash
curl -s "$BASE/api/v1/master/rigs?is_active=true&working_area=PHSS&ownership_type=owned" \
  -H "Authorization: Bearer $TOKEN"
```

Response (one item, shortened):

```json
{
  "data": [
    {
      "id": "4b8f0c1e-1f2a-4c7e-9a51-0d6f3b2a9e11",
      "name": "BKY-05",
      "capacity": 1000,
      "capacity_unit": "HP",
      "display_name": "BKY-05 (1000 HP)",
      "is_active": true,
      "working_area": "PHSS",
      "ownership_type": "owned"
    }
  ],
  "status": "success",
  "message": "Get rigs succeed"
}
```

Set it on a rig with `POST /master/rigs` or `POST /master/rigs/{id}/update` and `"ownership_type": "owned" | "rental"`. Error: `Ownership type must be one of: owned, rental`.

## Decisions made in the code (updated 2026-12-21, confirm with the PO / FE)

Schema: PR [phantom #1739](https://github.com/oceaninov/phantom/pull/1739) (`feat/rig-movement-productivity-migration`, migration `20261221130000_AddRigMovementProductivity` with the twin SQL `DataAccess/Database/20261221130000_AddRigMovementProductivity.sql`). API: `.worktrees/rig-api` (branch `feat/rig-movement-productivity-api`, on top of the schema branch). The API code is staged, not committed, and the migration is not applied. Bruno: [phi-phantom-collections #296](https://github.com/oceaninov/phi-phantom-collections/pull/296).

- **Migration (this module):**
  - New table: `rig_npt_entries`.
  - New LOV row: `custom_configurations` `rig_npt.category` with "Category 1 (Ok)", "Category 2", "Category 3", "Category 4 (Severe)".
  - Rig ownership is `master_rigs.ownership_type`, already on phi-dev.
- **Cost:** the project actual cost in USD, from the same helper as Project Details (`ProjectsHelper.CalculateProjectCost`; IDR is converted with the configured USD rate).
- **Rigs with no working area:** they show on both the PHSS and the PEP Rig Productivity screens.

## Not built in this sprint (open with the PO)

- The Entitas filter (RP 05). It is not in the PRD.
- Depth from OpenWells. Depth comes from the simple schedule for now.
- A productivity trend chart over time. The summary `trend` field (vs the previous period) covers the badge.

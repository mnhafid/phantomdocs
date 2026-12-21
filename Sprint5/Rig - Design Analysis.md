# Rig Movement and Rig Productivity: design analysis

Update 2026-12-21: project interdependency is removed from the build. This file no longer describes it.

The method is Design Thinking (`.claude/graph/DESIGN_THINKING.md`) for the server, and Design Graph (`OPT_DESIGN_GRAPH.md`) for what the FE needs from the API. The API contract is in Screens and Endpoints ([Rig Movement](Rig%20Movement%20-%20M032/Rig%20Movement%20-%20Screens%20and%20Endpoints.md), [Rig Productivity](Rig%20Productivity%20-%20M029/Rig%20Productivity%20-%20Screens%20and%20Endpoints.md)). Build defaults for open PO points are in [Important Differences](Rig%20-%20Important%20Differences.md), group A.

Code base: `phi-dev` 3e484a4c. Worktree: `.worktrees/rig-movement-productivity`, branch `feat/rig-movement-productivity`.

## 1. Shapes

**Records (existing)**

| Record | Table | Fields we use |
|---|---|---|
| `Project` | projects | id, project_no, description, category, sub_category, working_area, rig_id, rig_name, well_id, area_id, field_id, start_date, end_date, status, budget_forecast (estimation cost), created_by, deleted |
| `ProjectTask` | project_tasks | project_id, description, start_date, end_date, breakdown, status, **depth (new)** |
| `MasterRig` | master_rigs | id, name, capacity, capacity_unit, is_active, working_area, ownership_type (already on phi-dev) |
| `Well` | wells | id, name |
| progress | vwProjectSummary | actual progress 0–100 (the same source as `/projects/nwd`) |

**Records (new)**

| Record | Table | Columns |
|---|---|---|
| `RigNptEntry` | rig_npt_entries | id, rig_id (FK master_rigs), well_id (FK wells), project_id (nullable FK), date, category, cause, duration_hours decimal(6,2), cost decimal(18,2) nullable, remarks, audit columns, deleted_at |

**Variants (string constants in code, validated at the endpoint)**

- `RigOwnership`: own | rental | null.
- `GanttStatus`: completed | on_time | delay | not_started | late_start. This is the same bucket function as `/projects/nwd/list`. Reuse it. Do not copy it.
- `ProductivityBasis`: per_active_day | total.
- `ProductivityMetric`: depth | cost.

**Errors.** Each one is a named result that the endpoint maps to 400 with code "01":
- `InvalidYearRange`, `InvalidPeriod`, `InvalidWorkingArea`.
- `RigNotFoundOrInactive`, `WellNotFound`, `InvalidNptCategory`, `InvalidDuration`.

## 2. A: happy-path call graphs

```ts
GET /projects/rigs  (RigMovementEndpoint.cs)
  → ValidateRigMovementQuery()            // boundary: working_area, years ≤ 2, keyword trim
  → RigMovementService.GetGanttAsync()
    → LoadProjects()                      // 1 query: wellservice + rig_id + working_area + keyword, with well/area/rig names
    → LoadTaskSpans(projectIds)           // 1 query: tasks of those projects → mobilisasi start / on-stream end / min / max
    → LoadProgress(projectIds)            // 1 query: vwProjectSummary
    → BuildCards()                        // in memory: dates, year overlap, status bucket, from/to well
    → GroupByRig()                        // in memory: rows sorted by rig name, cards by start
GET /projects/rigs/export
  → same graph → ToXlsx()                 // reuse the NWD export writer pattern
```

```ts
POST /projects/{id}/tasks/simple-schedule   (existing; changed)
  → existing graph, plus SimpleScheduleTaskInput.depth → ProjectTask.Depth
```

```ts
GET /rigs/productivity/summary | /chart | /rigs  (RigProductivityEndpoint.cs, one shared loader; summary skips the cost query, chart runs it only for metric=cost)
  → ValidatePeriodQuery()
  → RigProductivityService.GetAsync()
    → LoadRigs(filters)                   // 1 query: master_rigs by working_area, capacity, ownership_type
    → LoadRigProjects(rigIds, prevFrom, to) // 1 query covering current + previous period
    → LoadTaskAgg(projectIds)             // 1 query: depth sums + task spans
    → LoadProgress(projectIds)            // 1 query: vwProjectSummary
    → LoadNpt(rigIds, from, to)           // 1 query: rig_npt_entries
    → Compute()                           // pure, in memory: per rig + summary + chart + list
GET /rigs/productivity/{rigId}         → same loaders with one rig → wells table
GET /rigs/productivity/{rigId}/npt → 1 query
POST /rigs/productivity/npt
  → ValidateBody() → load rig + well (1 query each) → category in LOV (1 query) → insert + audit
```

`Compute()` must be a pure static function: input records in, DTO out. The tests call it directly (section 9).

## 3. Cardinality

All endpoints are one-shot. The lists are small. For one working area there are tens of rigs and hundreds of projects a year. No paging. No stream. Gantt and productivity are recomputed per request, with no cache.

## 4. E: break points

| Node | Break | Strategy |
|---|---|---|
| Query and body parse | bad enum, bad date, range > 2 years | Escape: 400, code "01", message names the field |
| Related project missing or deleted | user picked a stale project | Escape: 400 `ProjectNotFound` |
| Rig inactive / well missing | stale dropdown | Escape: 400 |
| Project with no task and no dates | incomplete data | Escape: skip the card, never throw |
| Division by 0 (active days, months, previous = 0) | empty period | Escape: 0 or null, as the contract says |
| DB timeout | transient | Propagate. The existing endpoint wrapper returns 500 code "99". No retry in the service. |
| Unknown status bucket | programmer bug | Die. Throw; do not hide it. |

Layer mapping: the service returns a result or a typed error. The endpoint maps errors to HTTP status. No bare error strings in the service. Use a small result record, or follow the pattern the sibling services already use.

## 5. R: dependencies

- `PhantomDbContext` (DI).
- `ICurrentUserService` for audit columns.
- `databaseService.InsertAudits()` on writes.
- The clock: use the existing pattern (`DateTime.UtcNow` or the clock abstraction the siblings use). "Today" in the status buckets must be injectable for tests.
- No new external service.

Registration: every new service gets `AddScoped` and a `using` in `Logics/Services/AppServiceSetup.cs`, and every new endpoint gets `app.MapXxx()` in `WebApi/Services/EndpointServiceInstaller.cs`. If one is missing, the app crashes at startup with "Body was inferred".

## 6. Boundary

Validate once at the endpoint: enums, dates (`dd-MM-yyyy`), ranges and required fields. Follow the minimal-API rule of this repo: optional query filters bind as `string?` and are parsed in the validator. Never bind them as `Guid?` or `int?`, because an empty value gives a 500. Inside the service, trust the types.

## 7. Behavior

Use the same endpoint wrapper as the siblings (Stopwatch + `ApiResponseHelper.Success/BadRequest/ServerError`, codes "00" / "01" / "99"). Add no new logging layer.

## 8. Scope

The export writes to a `MemoryStream` that is disposed after `Results.File`. Writes use one `SaveChangesAsync` per request. NPT insert needs no explicit transaction, because each is one SaveChanges after one ExecuteUpdate. If the plan needs both to be atomic, wrap them in a transaction.

## 9. Proof (tests)

The same graph runs with swapped R: the in-memory DbContext used by the existing tests, and a fixed "today".
- Pure `Compute()` tests:
  - productivity per rig and the summary (PRD example 20.6 ÷ 17 = 1.2),
  - vs previous (+20 %),
  - average days per well (2.575 ÷ 111 = 23.2),
  - NPT days (3.117,6 ÷ 24 = 129.9),
  - active-day union,
  - division by 0.
- Gantt card dates: mobilisasi / on-stream / fallback.
- `from_well` chaining.
- Year overlap.

## 10. Code shape

- The service method body reads like the call graph in section 2. Each loader is a private method with one query.
- Cognitive complexity ≤ 15 per method (CLAUDE.md).
- **No duplicate queries.** Walk each endpoint and list the DB hits. Each set is read once and passed down. For example, do not re-query a rig or well that is already loaded.

## UI graph (what the API must serve)

| Surface | Cardinality | Void states the API must allow |
|---|---|---|
| Rig Movement Gantt | many (rows → cards) | Empty → `rows: []` (FE shows "No Gantt data available."). Partial → cards with null from_well. |
| Hover popup | one card | It needs no extra call. All fields are on the card. Missing values are null, never "". |
| Rig Productivity | summary + many bars + many rows | Empty period → zeros and empty arrays, never 500. vs previous = null when there is no history. |
| Detail Rig | one rig + many wells / NPT | A rig with no wells → `wells: []`. |
| Input NPT | one form | Each field error names the field, so the FE can show it at that field. |

## Execution graph (for the coding workflow)

```
wave1[ T1 data layer ]                                  // entities, configs, migration + SQL, LOV seed
  → gate (build)
wave2[ T2 rig-movement ∥ T3 interdependency (removed 2026-12-21) ∥ T4 simple-schedule depth ∥ T5 rig-productivity + NPT ∥ T6 master-rig ownership (dropped: ownership_type is on phi-dev) ]
  → gate (each judged)
wave3[ T7 wiring: AppServiceSetup + EndpointServiceInstaller ]   // shared files, so one node
  → gate (full build + tests)
wave4[ T8 tests ]
```

Wave 2 nodes must not touch the same files. Each wave-2 node has its own service folder and endpoint file. The shared registration files belong only to T7.

# PHI-3961 [Rig Productivity] - Filter Data (Date, Field, Area)

- Jira: [PHI-3961](https://digiitphi.atlassian.net/browse/PHI-3961) · Story · To Do · no assignee · no description (as of 2026-12-16)
- Epic: [PHI-3911 FIELD](https://digiitphi.atlassian.net/browse/PHI-3911)
- PRD: [PRD Phantom Fase 2 Sprint 3 selanjutnya](https://docs.google.com/document/d/1dEUA3uMCSgKrKDDiFwh2dCS0N-ot_FbRfUp3nTGiI64/edit?tab=t.dvnm0rvr1tq), section "[Rig Productivity] - Filter Data (Date, Field, Area)"
- Figma: [RP 01 Rig Productivity (depth)](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=23809-31666), [RP 05 Rig Productivity (with Entitas filter)](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=23809-32537)
- Checked: 2026-12-16 (Jira, Figma, PRD Google Doc).

## Figma focus

**RP 01 tabs and filters** · [Figma](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=23809-31739)

![[Sprint5/Rig Productivity - M029/img/PHI-3961 - Filters.png|RP 01 tabs and filters]]

## Screens (full frames)

**RP 01 Rig Productivity (depth)**

![[Sprint5/img/04 - RIG Movement & Productivity - Ticket 032 & M029/Rig Productivity - Ticket M029/01 - Rig Productivity.png|RP 01 Rig Productivity (depth)]]

**RP 05 Rig Productivity (with Entitas filter)**

![[Sprint5/img/04 - RIG Movement & Productivity - Ticket 032 & M029/Rig Productivity - Ticket M029/05 - Rig Productivity.png|RP 05 Rig Productivity (with Entitas filter)]]

## PRD acceptance criteria

> Copied from the Google Doc on 2026-12-16. The text is in the original language (Bahasa Indonesia).

Location: Well Program → PHSS / PEP → Rig Productivity

User story: As a user PO atau WLI, I want membandingkan produktivitas tiap rig, so that rig yang bermasalah cepat ketahuan.

- Given: Rig terdaftar dan punya project well service dengan progress dan depth harian.
- When: User membuka tab Rig Productivity.
- Then: Kriteria data yang ditampilkan pada Rig productivity:
  - Master data rig dan well
  - Simple Schedule
  - Realisasi actual progres project
  - Input manual NPT
- Sistem menampilkan filter:
  - Time frame: day, week, month, year, 5 year. Behavior as is
  - Dynamic time frame: As is
  - Field: list field, menampilkan rig pada field yang dipiih
  - Area: list area, menampilkan rig pada area yang dipiih


## Figma comments

No open Figma comments on these screens.

## Gaps and open questions

1. RP 01 and RP 06 match the PRD (1D/1W/1M/1Y/5Y, date range, Field, Area). RP 02 to RP 04 (behind the modals) are an older variant with no Field/Area filter. Build from RP 01 / RP 06.
2. RP 05 has an extra **"Entitas"** dropdown before Field and Area. The PRD and the Jira title do not have it. Decide if it stays (probably PHSS / PEP, which the menu already selects).
3. The PRD does not say if Area depends on Field (cascade), or if the list depends on the PHSS/PEP menu.
4. The data source list mentions daily depth. The MoM says WLI daily progress must include depth. That input does not exist yet; this ticket depends on it.

## Endpoints (request and response)

All paths start with `/api/v1`. Every call needs the bearer token. Every response uses the standard envelope: `data`, `process_time`, `status`, `code` and `message`. Code `"00"` = success, `"01"` = bad request, `"99"` = server error. Dates are `dd-MM-yyyy`. Full contract: [Rig Productivity - Screens and Endpoints](Rig%20Productivity%20-%20Screens%20and%20Endpoints.md).

| Screen part | Method and path | Status |
|---|---|---|
| Field dropdown | `GET /fields/all` | Existing |
| Area dropdown | `GET /areas/all` | Existing |
| Summary cards | `GET /rigs/productivity/summary` | **New**, see [PHI-3962](PHI-3962%20-%20Summary%20Card%20%28Productivity%2C%20Average%2C%20Total%29.md) |
| Bar chart | `GET /rigs/productivity/chart` | **New**, see [PHI-3964](PHI-3964%20-%20Chart%20%28Hover%20interaction%20and%20Active%20Filter%29.md) |
| Rig list | `GET /rigs/productivity/rigs` | **New**, see [PHI-3965](PHI-3965%20-%20Rig%20List.md) |

The RP 01 page uses 3 endpoints. The FE sends the same page filters to all 3, and calls them in parallel on load and on every filter change:

| Page part | Endpoint | Own extra query |
|---|---|---|
| Summary cards | `GET /rigs/productivity/summary` | none |
| Bar chart | `GET /rigs/productivity/chart` | `basis`, `metric` |
| Rig list | `GET /rigs/productivity/rigs` | `keyword`, `sort_column`, `sort_order` |

### The filters of this ticket

The date picker sends `date_from` and `date_to`, or the 1D / 1W / 1M / 1Y buttons send `period`. Field and Area send `field_id` and `area_id`. HP and ownership are in PHI-3963. Example (summary; chart and rigs take the same query):

```bash
curl -s "$BASE/api/v1/rigs/productivity/summary?working_area=phss&date_from=01-01-2026&date_to=31-12-2026&field_id=7d0f2a44-5c1b-4e8e-8b7f-2f1d3c4b5a69" \
  -H "Authorization: Bearer $TOKEN"
```

Page filters (all 3 endpoints):

| Name | Type | Required | Rule |
|---|---|---|---|
| `working_area` | `phss` \| `pep` | Yes | Case-insensitive. |
| `date_from` | `dd-MM-yyyy` | Yes, unless `period` is sent | Must not be after `date_to`. |
| `date_to` | `dd-MM-yyyy` | Yes, unless `period` is sent | |
| `period` | `1D` \| `1W` \| `1M` \| `1Y` | No | Preset that ends today (inclusive): 1D = today, 1W = last 7 days, 1M = from the same day last month + 1, 1Y = from the same day last year + 1. When sent, it overrides `date_from` and `date_to`, which then are not required. Case-insensitive. |
| `field_id` | guid | No | Blank = all fields. |
| `area_id` | guid | No | Blank = all areas. |
| `capacity_min` | int ≥ 0 | No | HP filter, lower bound (inclusive). See PHI-3963 for the PRD ranges. |
| `capacity_max` | int ≥ 0 | No | HP filter, upper bound (inclusive). Blank = no upper bound. |
| `ownership_type` | `all` \| `owned` \| `rental` | No | Default `all`. |

Rules:
- A rig shows when its working area matches. A rig with no working area shows on both PHSS and PEP.
- `field_id` and `area_id` filter the projects. All matching rigs stay in the rig list; a rig with no project in that field or area shows zeros. The chart shows only rigs with a project that overlaps the period.
- "vs previous" uses the period of the same length that ends the day before `date_from`.

Errors (HTTP 400, code `"01"`), the same on all 3 endpoints. The first error wins:

| Cause                                                  | `message`                                                                                                                                        |
| ------------------------------------------------------ | ------------------------------------------------------------------------------------------------------------------------------------------------ |
| `working_area` missing or wrong                        | `working_area must be one of: phss, pep`                                                                                                         |
| `date_from` missing or wrong format                    | `date_from is required (dd-MM-yyyy)`                                                                                                             |
| `date_to` missing or wrong format                      | `date_to is required (dd-MM-yyyy)`                                                                                                               |
| `date_from` after `date_to`                            | `date_from must not be after date_to`                                                                                                            |
| `period` not in the list                               | `period must be one of: 1D, 1W, 1M, 1Y`                                                                                                          |
| `field_id` / `area_id` not a guid                      | `field_id must be a valid guid` / `area_id must be a valid guid`                                                                                 |
| `capacity_min` / `capacity_max` not a whole number ≥ 0 | `capacity_min must be a whole number of 0 or more` (same for `capacity_max`)                                                                     |
| `capacity_min` > `capacity_max`                        | `capacity_min must not be greater than capacity_max`                                                                                             |
| `ownership_type` not in the list                       | `ownership_type must be one of: all, owned, rental`                                                                                              |
| `basis` / `metric` not in the list                     | `basis must be one of: per_active_day, total` / `metric must be one of: depth, cost`                                                             |
| `sort_column` / `sort_order` not in the list           | `sort_column must be one of: rig_name, well_name, wells_completed, productivity, vs_average, npt, cost` / `sort_order must be one of: asc, desc` |

An empty period returns zeros and empty arrays, not an error. HTTP 500, code `"99"`: `Failed to fetch rig productivity summary` (or `chart`, `rigs`).

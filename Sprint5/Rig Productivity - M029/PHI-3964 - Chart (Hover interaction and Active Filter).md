# PHI-3964 [Rig Productivity] - Chart (Hover interaction & Active Filter)

- Jira: [PHI-3964](https://digiitphi.atlassian.net/browse/PHI-3964) · Story · To Do · no assignee · no description (as of 2026-12-16)
- Epic: [PHI-3911 FIELD](https://digiitphi.atlassian.net/browse/PHI-3911)
- PRD: [PRD Phantom Fase 2 Sprint 3 selanjutnya](https://docs.google.com/document/d/1dEUA3uMCSgKrKDDiFwh2dCS0N-ot_FbRfUp3nTGiI64/edit?tab=t.dvnm0rvr1tq), section "[Rig Productivity] - Chart (Hover interaction & Active Filter)"
- Figma: [RP 01 Rig Productivity (depth)](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=23809-31666), [RP 06 Rig Productivity (cost + hover)](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=23809-32094)
- Checked: 2026-12-16 (Jira, Figma, PRD Google Doc).

## Figma focus

**RP 01 chart (depth)** · [Figma](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=23809-31789)

![[Sprint5/Rig Productivity - M029/img/PHI-3964 - Chart depth.png|RP 01 chart (depth)]]

**RP 06 chart (cost, hover)** · [Figma](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=23809-32094)

![[Sprint5/Rig Productivity - M029/img/PHI-3964 - Chart cost hover.png|RP 06 chart (cost, hover)]]

## Screens (full frames)

**RP 01 Rig Productivity (depth)**

![[Sprint5/img/04 - RIG Movement & Productivity - Ticket 032 & M029/Rig Productivity - Ticket M029/01 - Rig Productivity.png|RP 01 Rig Productivity (depth)]]

**RP 06 Rig Productivity (cost + hover)**

![[Sprint5/img/04 - RIG Movement & Productivity - Ticket 032 & M029/Rig Productivity - Ticket M029/06 - Rig Productivity.png|RP 06 Rig Productivity (cost + hover)]]

## PRD acceptance criteria

> Copied from the Google Doc on 2026-12-16. The text is in the original language (Bahasa Indonesia).

Location: Well Program → PHSS / PEP → Rig Productivity

User story: As a user PO atau WLI, I want membandingkan produktivitas tiap rig, so that rig yang bermasalah cepat ketahuan.

- Given: Rig terdaftar dan punya project well service dengan progress dan depth harian.
- When: User membuka tab Rig Productivity.
- Then: Sistem menampilkan chart dengan:
  - Vertical axis: depth m/ day untuk filter peractive day; Cost $/ day untuk filter total
  - Horizontal axis, list fig name
  - Chart di bagi berdasarkan ketegori ownership: Own, Rental
  - Garis horizontal putus-putus menandakan avarage depth m/ day
- Hover:
  - Rig name (ketegori ownership rig tersebut)
  - By filter: Depth m/ day untuk filter peractive day; Cost $/ day untuk filter total
  - Vs average: Depth m/ day untuk filter peractive day; Cost $/ day untuk filter total
  - Active day
  - NPT

## Figma comments

| Who | Date | Screen | Comment |
|---|---|---|---|
| Muhammad Tristan | 2026-12-15 | RP 06 (chart) | tidak dibatasin untuk scroll, berstatus produksi >0 |
| Muhammad Tristan | 2026-12-15 | RP 06 (chart label) | takeout, sesuai depth |
| Muhammad Tristan | 2026-12-15 | RP 06 (Cost toggle) | Belum ada input |

## Gaps and open questions

1. The PRD joins two controls into one: "per active day → depth, total → cost". Figma has two toggle groups: [Per active day | Total] and [Depth (m) | Cost (USD)]. That gives 4 combinations. Decide which ones exist.
2. RP 06 shows mixed units on one chart ("$22.9K / day" and "3.000 m"). Tristan says take it out and follow depth.
3. Cost has no input source yet ("Belum ada input"). The Figma footnote says "Cost source: Project Management". If cost is removed, the Cost toggle and the hover cost line go too.
4. New rule from Figma, not in the PRD: show every rig with production > 0, with no limit; the chart scrolls.
5. The average line: the PRD says average depth m/day of all rigs. The MoM says red = average of all rigs, orange = rental, blue = own. Confirm the average ignores the Own/Rental filter.
6. "Active day" is not defined. Depth source in the Figma footnote: OpenWells.

## Endpoints (request and response)

All paths start with `/api/v1`. Every call needs the bearer token. Every response uses the standard envelope: `data`, `process_time`, `status`, `code` and `message`. Code `"00"` = success, `"01"` = bad request, `"99"` = server error. Dates are `dd-MM-yyyy`. Full contract: [Rig Productivity - Screens and Endpoints](Rig%20Productivity%20-%20Screens%20and%20Endpoints.md).

### GET /rigs/productivity/chart (**new**)

Takes the page filters (see [PHI-3961](PHI-3961%20-%20Filter%20Data%20%28Date%2C%20Field%2C%20Area%29.md)) plus `basis` and `metric`. A toggle change calls only this endpoint again.

```bash
curl -s "$BASE/api/v1/rigs/productivity/chart?working_area=phss&date_from=01-01-2026&date_to=31-12-2026&basis=per_active_day&metric=depth" \
  -H "Authorization: Bearer $TOKEN"
```

| `basis` | `metric` | `unit` | Bar `value` |
|---|---|---|---|
| `per_active_day` (default) | `depth` (default) | `m/day` | Σ depth ÷ active days |
| `total` | `depth` | `m` | Σ depth |
| `per_active_day` | `cost` | `USD/day` | Σ cost ÷ active days |
| `total` | `cost` | `USD` | Σ cost |

Response:

```json
{
  "data": {
    "basis": "per_active_day",
    "metric": "depth",
    "unit": "m/day",
    "average": 98.0,
    "bars": [
      {
        "rig_id": "4b8f0c1e-1f2a-4c7e-9a51-0d6f3b2a9e11",
        "rig_name": "BKY-05",
        "ownership_type": "owned",
        "value": 139.0,
        "vs_average_pct": 41.8,
        "active_days": 327,
        "npt_hours": 194.0
      }
    ]
  },
  "process_time": "190.60ms",
  "status": "success",
  "code": "00",
  "message": "Get rig productivity chart succeed"
}
```

Rules:
- `bars` has one bar for each rig with a project that overlaps the period, sorted by rig name.
- `average` is the mean of the bar values. The FE draws it as the dashed line.
- Hover popup fields: `rig_name`, `value` + `unit`, `vs_average_pct`, `active_days` and `npt_hours`. The hover needs no extra call.
- `active_days` = days in the period covered by at least one project of the rig. A rig with 0 active days gets `value` 0.
- `vs_average_pct` = (value − average) ÷ average × 100. Null when the average is 0.
- Depth = Σ `project_tasks.depth` of the rig's projects (simple schedule, PHI-3959). Cost = project actual cost in USD.

Errors: `basis must be one of: per_active_day, total`, `metric must be one of: depth, cost`. Others: see PHI-3961.

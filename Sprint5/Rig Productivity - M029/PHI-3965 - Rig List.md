# PHI-3965 [Rig Productivity] - Rig List

- Jira: [PHI-3965](https://digiitphi.atlassian.net/browse/PHI-3965) · Story · To Do · no assignee · no description (as of 2026-12-16)
- Epic: [PHI-3911 FIELD](https://digiitphi.atlassian.net/browse/PHI-3911)
- PRD: [PRD Phantom Fase 2 Sprint 3 selanjutnya](https://docs.google.com/document/d/1dEUA3uMCSgKrKDDiFwh2dCS0N-ot_FbRfUp3nTGiI64/edit?tab=t.dvnm0rvr1tq), section "[Rig Productivity] - Rig List"
- Figma: [RP 01 Rig Productivity (depth)](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=23809-31666)
- Checked: 2026-12-16 (Jira, Figma, PRD Google Doc).

## Figma focus

**RP 01 Rig List** · [Figma](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=23809-31865)

![[Sprint5/Rig Productivity - M029/img/PHI-3965 - Rig List.png|RP 01 Rig List]]

## Screens (full frames)

**RP 01 Rig Productivity (depth)**

![[Sprint5/img/04 - RIG Movement & Productivity - Ticket 032 & M029/Rig Productivity - Ticket M029/01 - Rig Productivity.png|RP 01 Rig Productivity (depth)]]

## PRD acceptance criteria

> Copied from the Google Doc on 2026-12-16. The text is in the original language (Bahasa Indonesia).

Location: Well Program → PHSS / PEP → Rig Productivity

User story: As a user PO atau WLI, saya ingin mencari rig dan memeriksa sumur yang sedang dilayani beserta capaian periode tersebut.

- Given: Rig terdaftar ditampilkan dalam tabel
- When: User membuka tab Rig Productivity.
- Then: Sistem menampilkan table list rig:
  - indikator kepemilikan
  - Rig Name, Action (Details)
  - Current Well
  - Wells Completed (selected period)
  - Productivity (wells/month)
  - vs Selected Period (same length)
  - NPT (days)
  - Cost (USD)
- Dapat melakukan search sebagian Rig Name atau Current Well, cocok tampilkan baris yang sesuai tanpa membedakan kapital dan abaikan spasi luar.

## Figma comments

| Who | Date | Screen | Comment |
|---|---|---|---|
| Muhammad Tristan | 2026-12-15 | RP 01 (Cost column) | Take out |

## Gaps and open questions

1. The PRD keeps the Cost (USD) column. Tristan's comment says take it out. Same open point as the cost in PHI-3964.
2. The button above the table says "Input Data" in RP 01 / RP 06 and "Input NPT" in RP 03. Use one label ("Input NPT" matches PHI-3966).
3. The Productivity badge has colors (green / orange). The PRD does not give the thresholds.
4. Current Well is "-" for a rig with no active job (BTG-12). The PRD does not describe this empty state.
5. Pagination and default sort are not in the PRD. Figma lists own rigs first, then rental rigs.

## Endpoints (request and response)

All paths start with `/api/v1`. Every call needs the bearer token. Every response uses the standard envelope: `data`, `process_time`, `status`, `code` and `message`. Code `"00"` = success, `"01"` = bad request, `"99"` = server error. Dates are `dd-MM-yyyy`. Full contract: [Rig Productivity - Screens and Endpoints](Rig%20Productivity%20-%20Screens%20and%20Endpoints.md).

| Screen part | Method and path | Status |
|---|---|---|
| Rig list, search and sort | `GET /rigs/productivity/rigs` | **New** |
| Row click → Detail Rig | `GET /rigs/productivity/{rigId}` | **New**, see [PHI-3966](PHI-3966%20-%20Details%20Rig%20and%20Input%20NPT.md) |
| "Input Data" button | `POST /rigs/productivity/npt` | **New**, see [PHI-3966](PHI-3966%20-%20Details%20Rig%20and%20Input%20NPT.md) |

### GET /rigs/productivity/rigs (**new**)

Takes the page filters (see [PHI-3961](PHI-3961%20-%20Filter%20Data%20%28Date%2C%20Field%2C%20Area%29.md)) plus:

| Name | Values | Rule |
|---|---|---|
| `keyword` | string | Rig name contains, case-insensitive, trimmed. Blank = all rigs. It changes only this list, not the cards or the chart. |
| `sort_column` | `rig_name` \| `well_name` \| `wells_completed` \| `productivity` \| `vs_average` \| `npt` \| `cost` | Default `rig_name`. Case-insensitive. |
| `sort_order` | `asc` \| `desc` | Default `asc`. |

```bash
curl -s "$BASE/api/v1/rigs/productivity/rigs?working_area=phss&date_from=01-01-2026&date_to=31-12-2026&keyword=bky&sort_column=cost&sort_order=desc" \
  -H "Authorization: Bearer $TOKEN"
```

Sort columns:

| `sort_column` | Sorts by | `asc` | `desc` |
|---|---|---|---|
| `rig_name` | `rig_name` | A → Z | Z → A |
| `well_name` | `current_well` | A → Z | Z → A |
| `wells_completed` | `wells_completed` | fewest first | most first |
| `productivity` | `productivity` | lowest first | highest first |
| `vs_average` | `vs_average_pct` | furthest below the average first | furthest above the average first |
| `npt` | `npt_days` | shortest NPT first | longest NPT first |
| `cost` | `cost` | lowest cost first | highest cost first |

Null values (no current well, no `vs_average_pct`) go last in both directions. Equal values are ordered by rig name.

Response:

```json
{
  "data": [
    {
      "rig_id": "4b8f0c1e-1f2a-4c7e-9a51-0d6f3b2a9e11",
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
  ],
  "process_time": "205.10ms",
  "status": "success",
  "code": "00",
  "message": "Get rig productivity rigs succeed"
}
```

| Column | Field | Rule |
|---|---|---|
| Rig name + dot | `rig_name`, `ownership_type` | Dot colour from `ownership_type`. |
| HP | `capacity` | Whole number, unit HP. Null when not set. |
| Current well | `current_well` | Well of the latest project that is not completed and has started by `date_to`. Null when there is none. |
| Wells completed | `wells_completed` | In the period. |
| Productivity | `productivity` | Wells per month. |
| Delta vs average | `vs_average_pct` | (rig productivity − average productivity of the period) ÷ average × 100. The average is the summary `productivity` before rounding, so the keyword does not change it. Null when the rig has no project in the period or the average is 0. |
| Delta vs previous | `vs_previous_pct` | The rig's productivity vs the previous period. Null when the previous value is 0. |
| NPT | `npt_days` | Σ NPT hours of the rig ÷ 24. |
| Cost | `cost` | Σ project actual cost in USD. |

No match → `data: []`. The FE shows the empty state.

Errors: `sort_column must be one of: rig_name, well_name, wells_completed, productivity, vs_average, npt, cost`, `sort_order must be one of: asc, desc`. Others: see PHI-3961.

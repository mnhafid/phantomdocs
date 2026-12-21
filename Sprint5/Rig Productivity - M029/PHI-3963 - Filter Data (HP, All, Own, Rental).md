# PHI-3963 [Rig Productivity] - Filter Data (HP, All, Own, Rental)

- Jira: [PHI-3963](https://digiitphi.atlassian.net/browse/PHI-3963) · Story · To Do · no assignee · no description (as of 2026-12-16)
- Epic: [PHI-3911 FIELD](https://digiitphi.atlassian.net/browse/PHI-3911)
- PRD: [PRD Phantom Fase 2 Sprint 3 selanjutnya](https://docs.google.com/document/d/1dEUA3uMCSgKrKDDiFwh2dCS0N-ot_FbRfUp3nTGiI64/edit?tab=t.dvnm0rvr1tq), section "[Rig Productivity] - Filter Data (HP, All, Own, Rental)"
- Figma: [RP 01 Rig Productivity (depth)](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=23809-31666)
- Checked: 2026-12-16 (Jira, Figma, PRD Google Doc).

## Figma focus

**RP 01 HP and All/Own/Rental** · [Figma](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=23809-31780)

![[Sprint5/Rig Productivity - M029/img/PHI-3963 - HP and ownership filter.png|RP 01 HP and All/Own/Rental]]

## Screens (full frames)

**RP 01 Rig Productivity (depth)**

![[Sprint5/img/04 - RIG Movement & Productivity - Ticket 032 & M029/Rig Productivity - Ticket M029/01 - Rig Productivity.png|RP 01 Rig Productivity (depth)]]

## PRD acceptance criteria

> Copied from the Google Doc on 2026-12-16. The text is in the original language (Bahasa Indonesia).

Location: Well Program → PHSS / PEP → Rig Productivity

User story: As a user PO atau WLI, I want membandingkan produktivitas tiap rig, so that rig yang bermasalah cepat ketahuan.

- Given: Rig terdaftar dan punya project well service dengan progress dan depth harian.
- When: User membuka tab Rig Productivity.
- Then: Sistem menampilkan filter data yang berpengaruh ke chart dan list rig
  - HP, capacity dari Rig.
    - All
    - 0 - 499
    - 500 - 999
    - 1000 - 1999
    - 2000 >
  - All, gabungan data all kategori ownership
  - Rig Own, data dengan kategori Own
  - Rig Rental, data dengan kategori Rental

> Updated 2026-12-21 from the live Google Doc. The PRD now defines HP as rig capacity, with 5 ranges.

## Figma comments

| Who | Date | Screen | Comment |
|---|---|---|---|
| Iva Innaya | 2026-12-15 | RP 01 (HP filter) | ini HP apa ya mas Nanzzz Muhammad Rafly ardi.satia? |

## Gaps and open questions

1. ~~HP is not defined~~ Resolved 2026-12-21: the PRD now says HP = rig capacity, with the ranges All, 0 - 499, 500 - 999, 1000 - 1999 and 2000 >.
2. Own / Rental needs an ownership field on the rig master data. Check `master_rigs` (PHI-2265) for this column.
3. The PRD says the filter applies to the chart and the rig list. Confirm it also applies to the summary cards (PHI-3962).

## Endpoints (request and response)

All paths start with `/api/v1`. Every call needs the bearer token. Every response uses the standard envelope: `data`, `process_time`, `status`, `code` and `message`. Code `"00"` = success, `"01"` = bad request, `"99"` = server error. Dates are `dd-MM-yyyy`. Full contract: [Rig Productivity - Screens and Endpoints](Rig%20Productivity%20-%20Screens%20and%20Endpoints.md).

| Screen part | Method and path | Status |
|---|---|---|
| All / Own / Rental and HP filter | `capacity_min`, `capacity_max` and `ownership_type` on `GET /rigs/productivity/summary`, `/chart` and `/rigs` | **New** |
| Set a rig to Owned or Rental | `POST /master/rigs`, `POST /master/rigs/{id}/update` with `ownership_type` | Existing (phi-dev) |

### HP and ownership filters

The HP buttons are fixed in the PRD, so the FE needs no options call. Send the same `capacity_min`, `capacity_max` and `ownership_type` to all 3 page endpoints. Example (rig list):

```bash
curl -s "$BASE/api/v1/rigs/productivity/rigs?working_area=phss&date_from=01-01-2026&date_to=31-12-2026&capacity_min=1000&capacity_max=1999&ownership_type=rental" \
  -H "Authorization: Bearer $TOKEN"
```

| Name | Values | Rule |
|---|---|---|
| `capacity_min` | whole number ≥ 0 | Keeps rigs with `master_rigs.capacity` ≥ this value (unit HP). Blank = no lower bound. |
| `capacity_max` | whole number ≥ 0 | Keeps rigs with `master_rigs.capacity` ≤ this value. Blank = no upper bound. |
| `ownership_type` | `all` \| `owned` \| `rental` | Default `all`. A rig with no ownership shows only under `all`. |

HP buttons (PRD):

| HP button | Query |
|---|---|
| All | no `capacity_min`, no `capacity_max` |
| 0 - 499 | `capacity_min=0&capacity_max=499` |
| 500 - 999 | `capacity_min=500&capacity_max=999` |
| 1000 - 1999 | `capacity_min=1000&capacity_max=1999` |
| 2000 > | `capacity_min=2000` |

Both bounds are inclusive. A rig with no capacity drops out as soon as a bound is set; it shows only under All.

The chart bars and the rig rows carry `ownership_type` (`owned`, `rental` or null), so the FE can colour the bar and the list dot. Responses: see PHI-3962, PHI-3964 and PHI-3965.

Errors (HTTP 400, code `"01"`):
- `capacity_min must be a whole number of 0 or more` / `capacity_max must be a whole number of 0 or more`
- `capacity_min must not be greater than capacity_max`
- `ownership_type must be one of: all, owned, rental`

### master_rigs `ownership_type` (already on phi-dev)

`ownership_type` already exists on the master rig (phi-dev commit 2f0803f0, migration `20261221100000_AddMasterRigOwnershipType`). Values: `owned`, `rental` or null. `GET /master/rigs` returns it and also filters on `ownership_type`. Create and update accept it. Error: `Ownership type must be one of: owned, rental`.

Rig Productivity reads this column. It does not add its own.

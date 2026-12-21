# PHI-3966 [Rig Productivity] - Details Rig & Input NPT

- Jira: [PHI-3966](https://digiitphi.atlassian.net/browse/PHI-3966) · Story · To Do · no assignee · no description (as of 2026-12-16)
- Epic: [PHI-3911 FIELD](https://digiitphi.atlassian.net/browse/PHI-3911)
- PRD: [PRD Phantom Fase 2 Sprint 3 selanjutnya](https://docs.google.com/document/d/1dEUA3uMCSgKrKDDiFwh2dCS0N-ot_FbRfUp3nTGiI64/edit?tab=t.dvnm0rvr1tq), section "[Rig Productivity] - Details Rig & Input NPT"
- Figma: [RP 02 Detail Rig Productivity](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=23809-32981), [RP 03 Detail Rig Productivity (NPT Entries)](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=23809-33574), [RP 04 Input NPT](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=23809-34062)
- Checked: 2026-12-16 (Jira, Figma, PRD Google Doc).

## Figma focus

**RP 02 rig detail, Wells tab** · [Figma](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=23809-33408)

![[Sprint5/Rig Productivity - M029/img/PHI-3966 - Detail Wells tab.png|RP 02 rig detail, Wells tab]]

**RP 03 rig detail, NPT Entries tab** · [Figma](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=23809-34001)

![[Sprint5/Rig Productivity - M029/img/PHI-3966 - Detail NPT Entries tab.png|RP 03 rig detail, NPT Entries tab]]

**RP 04 Input NPT modal** · [Figma](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=23809-34489)

![[Sprint5/Rig Productivity - M029/img/PHI-3966 - Input NPT form.png|RP 04 Input NPT modal]]

## Screens (full frames)

**RP 02 Detail Rig Productivity**

![[Sprint5/img/04 - RIG Movement & Productivity - Ticket 032 & M029/Rig Productivity - Ticket M029/02 - Detail Rig Productifity.png|RP 02 Detail Rig Productivity]]

**RP 03 Detail Rig Productivity (NPT Entries)**

![[Sprint5/img/04 - RIG Movement & Productivity - Ticket 032 & M029/Rig Productivity - Ticket M029/03 - Detail Rig Productifity.png|RP 03 Detail Rig Productivity (NPT Entries)]]

**RP 04 Input NPT**

![[Sprint5/img/04 - RIG Movement & Productivity - Ticket 032 & M029/Rig Productivity - Ticket M029/04 - Input NPT.png|RP 04 Input NPT]]

## PRD acceptance criteria

> Copied from the Google Doc on 2026-12-16. The text is in the original language (Bahasa Indonesia).

Location: Well Program → PHSS / PEP → Rig Productivity

User story: As a user PO atau WLI, saya ingin mencari rig dan memeriksa sumur yang sedang dilayani beserta capaian periode tersebut.

- When: User detail pada action button rig list
- Then: Sistem menampilkan pop-up modal:
  - Nama Rig
  - Summary card: Productivity (Wells/month), Wells completed, Avg day per completed well, NPT
  - Tab Wells: Well name, Start date, End date, Days (Actual), NPT (Days), Cost
  - Tab NPT Entries: Date, Well name, Category, Duration (Hours), Cause, Remarks
- When: User klik button "Input NPT"
- Then: Sistem menampilkan pop up modal "Input Rig":
  - Rig: list dropdown rig
  - Well: list dropdown well
  - Category: list dropdown category
  - Cause: input text
  - Date: select date
  - Duration: desimal dalam hours
  - Remarks: input text
  - Action button: Cancel, Submit

## Figma comments

| Who | Date | Screen | Comment |
|---|---|---|---|
| ardi.satia | 2026-12-11 | RP 04 (Category) | Category 1 (Ok) / Category 2 / Category 3 / Category 4 (Severe) |

## Gaps and open questions

1. The modal title is "Input Rig" in the PRD and "Input NPT" in Figma RP 04. Use "Input NPT".
2. The PRD and Figma have no cost field. The MoM says Input NPT has cost (free text). Decide.
3. The Category values exist only in Ardi's Figma comment (Category 1 Ok to Category 4 Severe). Add them to the PRD and pick the store (custom_configurations LOV or an enum).
4. Required fields are not marked. Remarks is optional in Figma ("Add a note (optional)"). Assume the others are required.
5. The Well dropdown: any well, or only wells this rig worked on? When opened from a rig's Details, the Rig field should be prefilled.
6. Edit and delete of an NPT entry are not in the PRD or Figma.
7. The Wells tab has a Cost column. Same open point as cost in PHI-3964 / PHI-3965.

## Endpoints (request and response)

All paths start with `/api/v1`. Every call needs the bearer token. Every response uses the standard envelope: `data`, `process_time`, `status`, `code` and `message`. Code `"00"` = success, `"01"` = bad request, `"99"` = server error. Dates are `dd-MM-yyyy`. Full contract: [Rig Productivity - Screens and Endpoints](Rig%20Productivity%20-%20Screens%20and%20Endpoints.md).

| Screen part | Method and path | Status |
|---|---|---|
| Detail Rig: header, summary, Wells tab | `GET /rigs/productivity/{rigId}` | **New** |
| Detail Rig: NPT Entries tab | `GET /rigs/productivity/{rigId}/npt` | **New** |
| Input NPT: Well dropdown | `GET /rigs/productivity/{rigId}/wells` | **New** |
| Input NPT: Category dropdown | `GET /custom-configurations/name/rig_npt.category` | Existing endpoint, **new row** |
| Input NPT: Save | `POST /rigs/productivity/npt` | **New** |

### 1. GET /rigs/productivity/{rigId}

Query: `date_from` and `date_to` (`dd-MM-yyyy`), or `period` (`1D` | `1W` | `1M` | `1Y`, overrides the dates). Use the same period as the list page.

```bash
curl -s "$BASE/api/v1/rigs/productivity/4b8f0c1e-1f2a-4c7e-9a51-0d6f3b2a9e11?date_from=01-01-2026&date_to=31-12-2026" \
  -H "Authorization: Bearer $TOKEN"
```

Response:

```json
{
  "data": {
    "rig": {
      "id": "4b8f0c1e-1f2a-4c7e-9a51-0d6f3b2a9e11",
      "name": "BKY-05",
      "ownership_type": "owned",
      "capacity": 1000
    },
    "summary": {
      "productivity": 1.5,
      "wells_completed": 16,
      "avg_days_per_completed_well": 21.4,
      "npt_days": 9.8
    },
    "wells": [
      {
        "well_name": "BDK-001-2612",
        "project_id": "0e2b7c55-8a3d-4f61-b9c2-6a1e5d4f3b20",
        "start_date": "02-11-2026",
        "end_date": null,
        "days_actual": 50,
        "npt_days": 0.6,
        "cost": 120000.0
      },
      {
        "well_name": "LMP-008",
        "project_id": "9a1c3e77-2b4d-4e8f-a6c1-7d2e9f0b1a34",
        "start_date": "23-04-2026",
        "end_date": "31-07-2026",
        "days_actual": 100,
        "npt_days": 1.2,
        "cost": 310500.0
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
- `wells` has one row for each project of the rig that overlaps the period.
- `end_date` is null while the project runs (progress below 100). The FE shows "Running".
- `days_actual` = end − start + 1. For a running project, the end is `date_to` or today, whichever is earlier.
- `npt_days` of a row = NPT hours of that well in the period ÷ 24.
- A rig with no projects → `wells: []`.

Errors:
- HTTP 400, code `"01"`: `date_from is required (dd-MM-yyyy)`, `date_to is required (dd-MM-yyyy)`, `date_from must not be after date_to`, `period must be one of: 1D, 1W, 1M, 1Y`.
- HTTP 404: `Data not found` (unknown or deleted rig).

### 2. GET /rigs/productivity/{rigId}/npt

Query: `date_from` and `date_to`, the same as endpoint 1.

```bash
curl -s "$BASE/api/v1/rigs/productivity/4b8f0c1e-1f2a-4c7e-9a51-0d6f3b2a9e11/npt?date_from=01-01-2026&date_to=31-12-2026" \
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

No entries → `data: []`. Errors: the same as endpoint 1.

### 3. GET /rigs/productivity/{rigId}/wells

The Well dropdown of Input NPT. It lists the wells of the selected rig only. No query.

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

Rules:
- A well is in the list when the rig has a `wellservice` project on that well. The project must not be deleted, draft or canceled. This is the same project set as the Rig Productivity screens.
- One row per well, sorted by well name. Deleted wells are left out.
- A rig with no projects → `data: []`. The FE shows an empty dropdown.

Errors:
- HTTP 404, code `"01"`: `Data not found` (rig unknown, deleted or not active).
- HTTP 500, code `"99"`: `Failed to fetch rig wells`.

### 4. GET /custom-configurations/name/rig_npt.category

Existing endpoint. The migration adds the row `rig_npt.category`. Its options (`key` = `value`):
- `Category 1 (Ok)`
- `Category 2`
- `Category 3`
- `Category 4 (Severe)`

Send the `key` as `category` in endpoint 5.

### 5. POST /rigs/productivity/npt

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

| Field | Type | Required | Rule |
|---|---|---|---|
| `rig_id` | guid | Yes | The rig must exist and be active. |
| `well_id` | guid | Yes | The well must exist. Pick it from endpoint 3. |
| `category` | string | Yes | A key of `rig_npt.category`, case-insensitive. |
| `cause` | string | Yes | Trimmed, max 500 characters. |
| `date` | `dd-MM-yyyy` | Yes | |
| `duration_hours` | decimal | Yes | > 0 and ≤ 24. |
| `remarks` | string | No | Trimmed, max 1000 characters. |
| `cost` | decimal | No | ≥ 0. Not in Figma, asked for in the MoM. |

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

Errors (HTTP 400, code `"01"`). The first error wins:

| Cause | `message` |
|---|---|
| Missing rig | `rig_id is required` |
| Missing well | `well_id is required` |
| Missing category | `category is required` |
| Missing or long cause | `cause is required` / `cause must not exceed 500 characters` |
| Missing or wrong date | `date is required (dd-MM-yyyy)` |
| Missing duration | `duration_hours is required` |
| Duration out of range | `duration_hours must be greater than 0 and at most 24` |
| Negative cost | `cost must not be negative` |
| Long remarks | `remarks must not exceed 1000 characters` |
| Rig unknown or inactive | `Rig not found or not active` |
| Well unknown | `Well not found` |
| Category not in the list | `category must be one of: Category 1 (Ok), Category 2, Category 3, Category 4 (Severe)` |

HTTP 500, code `"99"`: `Failed to add NPT entry`.

After a save, the FE reloads endpoint 2 and the 3 page endpoints (`/rigs/productivity/summary`, `/chart` and `/rigs`), because the NPT totals change.

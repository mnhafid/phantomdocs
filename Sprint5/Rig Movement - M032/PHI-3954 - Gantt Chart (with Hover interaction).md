# PHI-3954 [Rig Movement] - Gantt Chart (with Hover interaction)

- Jira: [PHI-3954](https://digiitphi.atlassian.net/browse/PHI-3954) · Story · To Do · no assignee · no description (as of 2026-12-16)
- Epic: [PHI-3911 FIELD](https://digiitphi.atlassian.net/browse/PHI-3911)
- PRD: [PRD Phantom Fase 2 Sprint 3 selanjutnya](https://docs.google.com/document/d/1dEUA3uMCSgKrKDDiFwh2dCS0N-ot_FbRfUp3nTGiI64/edit?tab=t.5umtgce2zye0), section "[Rig Movement] - Gantt Chart (with Hover interaction)"
- Figma: [RM 01 Project Overview - Workover](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=23809-34792), [RM 02 Project Overview - Workover](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=23809-35191), [RM 03 Project Overview - Workover (hover)](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=23809-38900), [RM 04 Project Overview - Workover](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=23809-38148), [RM 05 Project Overview - Workover (horizontal scroll)](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=23809-35643)
- Checked: 2026-12-16 (Jira, Figma, PRD Google Doc).

## Figma focus

**RM 01 Gantt** · [Figma](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=23809-34924)

![[Sprint5/Rig Movement - M032/img/PHI-3954 - Gantt.png|RM 01 Gantt]]

**RM 03 Gantt with hover** · [Figma](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=23809-39030)

![[Sprint5/Rig Movement - M032/img/PHI-3954 - Gantt hover.png|RM 03 Gantt with hover]]

## Screens (full frames)

**RM 01 Project Overview - Workover**

![[Sprint5/img/04 - RIG Movement & Productivity - Ticket 032 & M029/Rig Movement - Ticket M032/01 - Project Overview - Workover.png|RM 01 Project Overview - Workover]]

**RM 02 Project Overview - Workover**

![[Sprint5/img/04 - RIG Movement & Productivity - Ticket 032 & M029/Rig Movement - Ticket M032/02 - Project Overview - Workover.png|RM 02 Project Overview - Workover]]

**RM 03 Project Overview - Workover (hover)**

![[Sprint5/img/04 - RIG Movement & Productivity - Ticket 032 & M029/Rig Movement - Ticket M032/03 - Project Overview - Workover.png|RM 03 Project Overview - Workover (hover)]]

**RM 04 Project Overview - Workover**

![[Sprint5/img/04 - RIG Movement & Productivity - Ticket 032 & M029/Rig Movement - Ticket M032/04 - Project Overview - Workover.png|RM 04 Project Overview - Workover]]

**RM 05 Project Overview - Workover (horizontal scroll)**

![[Sprint5/img/04 - RIG Movement & Productivity - Ticket 032 & M029/Rig Movement - Ticket M032/05 - Project Overview - Workover.png|RM 05 Project Overview - Workover (horizontal scroll)]]

## PRD acceptance criteria

> Copied from the Google Doc on 2026-12-16. The text is in the original language (Bahasa Indonesia).

Location: Well Program → PHSS / PEP → Rig Movement

User story: As a Pengguna Fields, I want to menelusuri waktu maintenance, unit cadangan dan ketergantungan proyek pada generator, so that dapat melihat progres dalam bentuk gantt chart dengan menampilkan detail ketika di hover.

- Given: Menampilkan data progress rig movement dalam bentuk gantt chart
- When: Berada di well program, tab "Rig Movement"
- Then: Kriteria data yang ditampilkan:
  - Project dengan kategori Well service
  - Yang memiliki simple schedule, dengan predefined #MobilisasiRig. TBC Dev?
- Struktur gantt chart:
  - Pada vertical axis, terdapat informasi Rig name. Pada (PHSS) karna project rigless expected ditampilkan area
  - Pada horizontal axis, terdapat informasi bulan. Dan tahun sesuai filter yang dipilih
  - Tiap item merepresentasikan 1 project rig movement
  - Lebar tiap project berdasarkan #MobilisasiRig dan #OnStream
  - Untuk dua Project dengan generator yang sama, Project yang tanggal mulai barnya lebih awal ditempatkan di paling atas.
  - Line indicator: garis merah melintang, mempresentasikan hari saat ini (Today)
- Struktur card pada gantt chart: Move to (Rig name); Status Project. Jika project selesai menampilkan "Complete" saja. Jika project project on going atau not started, menampilkan actual status dan percentage progress
- Pewarnaan: Warna card = status
- Hover:
  - Menyorot card terkait dan meredupkan card lain
  - Jika ada card dengan unit yang dependensi sama berdasarkan relasi proyek. Akan memunculkan line penghubung card terkait. Unit sama menampilkan garis tebal
  - Menampilkan detail project movement pada card yang dipilih. Struktur: Rig name, From, To, Area, Plan status, Revision, Planned By, Status, Progress, Start, End, Predecessor, Successor, Action button View detail

## Figma comments

| Who | Date | Screen | Comment |
|---|---|---|---|
| Iva Innaya | 2026-12-14 | RM section | project simple schedule start date: #MobilisasiRig, end date : #onstream |
| Iva Innaya | 2026-12-14 | RM 03 | nambah field from to di add project? |

## Gaps and open questions

1. The user story and the ordering rule were copied from Generator Strategy ("pada generator", "generator yang sama"). For rigs, the rule is probably: same rig row, earlier start on top.
2. The bar runs from #MobilisasiRig to #OnStream. The PRD still marks #MobilisasiRig as "TBC Dev?". See PHI-3959: Figma RM 07 has "Mobilisasi rig" as a normal row, not a predefined # task. The MoM says the move time comes from a "moving" sub-task.
3. The card title is "Move to (Rig name)". Figma shows "Move to BDK-209", which is a well or area code, not a rig.
4. The hover shows From and To. Add Project has no From/To field (Iva's comment on RM 03). Decide the source: the previous project of the same rig, or a new field.
5. No source is given for Plan status, Revision and Planned By.
6. PHSS rigless projects show the area on the vertical axis. The PRD does not say how the row is named or sorted.
7. Only Well service projects appear. Decide if other categories with a rig (Workover in RM 08) also appear.

## Endpoints (request and response)

All paths start with `/api/v1`. Every call needs the bearer token. Every response uses the standard envelope: `data`, `process_time`, `status`, `code` and `message`. Code `"00"` = success, `"01"` = bad request, `"99"` = server error. Dates are `dd-MM-yyyy`. Full contract: [Rig Movement - Screens and Endpoints](Rig%20Movement%20-%20Screens%20and%20Endpoints.md).

| Screen part | Method and path | Status |
|---|---|---|
| Gantt rows, cards and hover popup | `GET /projects/rigs` | **New** |
| Search box (PHI-3955) | `keyword` on `GET /projects/rigs` | **New** |
| Year filter (PHI-3956) | `year_start`, `year_end` on `GET /projects/rigs` | **New** |
| Export (PHI-3957) | `GET /projects/rigs/export` (same query) | **New** |
| View detail (hover button) | `GET /projects/{id}` | Existing |

### GET /projects/rigs

The response uses the **same shape as the NWD Gantt** (`GET /projects/nwd`), so the FE can reuse the NWD Gantt component. The hover popup needs no extra call: every hover field is on the card.

Request:

```bash
curl -s "$BASE/api/v1/projects/rigs?working_area=phss&year_start=2026&year_end=2027&keyword=" \
  -H "Authorization: Bearer $TOKEN"
```

| Name | Type | Required | Rule |
|---|---|---|---|
| `working_area` | `phss` \| `pep` | Yes | Case-insensitive. |
| `year_start` | int | Yes | For example `2026`. |
| `year_end` | int | No | Default `year_start`. Not before `year_start`. Range max 2 years. |
| `keyword` | string | No | Project number or description contains, case-insensitive, trimmed. |

Response:

```json
{
  "data": [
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
  ],
  "process_time": "120.00ms",
  "status": "success",
  "code": "00",
  "message": "Get rig movement succeed"
}
```

Gantt part → field:

| Gantt part (PRD) | Field | Rule |
|---|---|---|
| Vertical axis: rig name | row `rig_name`, `rig_capacity` | One row per rig (`type` = `rig_name`, `id` = rig id, `area` = null). Rows sorted by rig name. Rigs with no card are left out. |
| One item = one project | `tasks[]` | Projects with category `wellservice`, a rig, in the working area, not deleted, draft or canceled. Sorted by `start_date`, then project no. |
| Bar width (#MobilisasiRig → #OnStream) | `start_date`, `end_date` | Start = start of the task `#Mobilisasi Rig` (case-insensitive, `#` optional), else the earliest task start, else the project start. End = end of the task `#On Stream` (space optional), else the latest task end, else the project end. A project with no dates is left out. |
| Year filter | `start_date`, `end_date` | A card shows when its bar overlaps the year range. |
| Card: "Move to ..." | `well.name` | The destination well (the project well). |
| Card: status and progress | `status`, `progress` | `status` = `completed` \| `on_time` \| `delay` \| `not_started` \| `late_start` (the `/projects/nwd/list` buckets). `progress` 0-100. FE shows "Complete" only when `completed`. |
| Card colour | `status` | FE maps the status to the colour. |
| Hover: Rig name, From, To, Area | `rig_name`, `from_well.name`, `well.name`, `area.name` | `from_well` = the well of the previous card of the same rig (null for the first card). `area` = area short name, else field short name. |
| Hover: Plan status, Revision, Planned By | `plan_status`, `revision`, `planned_by` | Approval status of the plan; number of finished rebaselines; full name of the user who created the project. |
| Hover: Status, Progress, Start, End | `status`, `progress`, `start_date`, `end_date` | as above |
| Hover: View detail | `id` | Open `GET /projects/{id}`. |
| Hover: Predecessor, Successor and link lines | none | Not in this build. Project interdependency was removed on 2026-12-21; `project_dependencies` on phi-dev is the source to use later. |
| Today line | none | FE draws it from the client date. |

Empty result → `data: []` (FE shows "No Gantt data available."). Missing values are null, never `""`.

Errors (HTTP 400, code `"01"`):

| Cause | `message` |
|---|---|
| `working_area` missing or wrong | `working_area must be one of: phss, pep` |
| `year_start` missing or not a year | `year_start is required (e.g. 2026)` |
| `year_end` not a year | `year_end must be a year (e.g. 2026)` |
| `year_end` before `year_start` | `year_end must not be before year_start` |
| Range over 2 years | `Year range must not exceed 2 years` |

HTTP 500, code `"99"`: `Failed to fetch rig movement`.

### Answers to the gaps above (build defaults, confirm with the PO)

1. Order: same rig row, earlier start first (gap 1).
2. Bar: `#Mobilisasi Rig` → `#On Stream`, with fallbacks (gap 2).
3. "Move to": the destination well, `well.name` (gap 3).
4. From / To: `from_well` = previous card of the same rig, `well` = project well. No new field on Add Project (gap 4).
5. Plan status = plan approval status, Revision = finished rebaselines, Planned By = project creator (gap 5).
6. Rigless projects (no rig) are not shown; the rows are rigs only (gap 6).
7. Category `wellservice` only (gap 7).


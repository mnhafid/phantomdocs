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

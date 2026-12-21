# PHI-3956 [Rig Movement] - Filter by Year

- Jira: [PHI-3956](https://digiitphi.atlassian.net/browse/PHI-3956) · Story · To Do · no assignee · no description (as of 2026-12-16)
- Epic: [PHI-3911 FIELD](https://digiitphi.atlassian.net/browse/PHI-3911)
- PRD: [PRD Phantom Fase 2 Sprint 3 selanjutnya](https://docs.google.com/document/d/1dEUA3uMCSgKrKDDiFwh2dCS0N-ot_FbRfUp3nTGiI64/edit?tab=t.5umtgce2zye0), section "[Generator Strategy] - Filter by Year"
- Figma: [RM 01 Project Overview - Workover](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=23809-34792)
- Checked: 2026-12-16 (Jira, Figma, PRD Google Doc).

## Figma focus

**RM 02 year dropdown and picker** · [Figma](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=23809-35587)

![[Sprint5/Rig Movement - M032/img/PHI-3956 - Year picker.png|RM 02 year dropdown and picker]]

## Screens (full frames)

**RM 01 Project Overview - Workover**

![[Sprint5/img/04 - RIG Movement & Productivity - Ticket 032 & M029/Rig Movement - Ticket M032/01 - Project Overview - Workover.png|RM 01 Project Overview - Workover]]

## PRD acceptance criteria

> Copied from the Google Doc on 2026-12-16. The text is in the original language (Bahasa Indonesia).

Location: Well Program → PHSS / PEP → Rig Movement

User story: As a Pengguna Fields, I want to memantau seluruh rig pada project yang sudah berjalan dengan filter data sesuai kebutuhan, so that dapat melihat gantt chart sesuai dengan filter tahun yang dipilih.

- Sistem menampilkan Filter berdasarkan Tahun:
  - By Default menampilkan tahun berjalan saat ini
  - User dapat memilih rentang: 1 tahun, 2 tahun (harus berurutan)
  - Rentang 1 tahun: Menampilkan data 1 tahun, dengan format YYYY-YYYY (Behavior As is)
  - Rentang 2 tahun: Menampilkan data 2 tahun, dengan format YYYY-YYYY (Behavior As is)
- Jika tidak ada Project yang memenuhi tahun pilihan dan filter aktif: Gantt Chart menampilkan "No Gantt data available"

## Figma comments

No open Figma comments on these screens.

## Gaps and open questions

1. The PRD section title is "[Generator Strategy] - Filter by Year". Jira says "[Rig Movement]".
2. The PRD allows a 2-year range. Figma RM 01 shows a single-year dropdown ("2026"). Confirm that the dropdown is the same component as the other Gantt pages ("Behavior As is").
3. A bar that crosses the year boundary (Dec → Jan) is not described. Use the as-is Gantt behavior.

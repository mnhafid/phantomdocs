# PHI-3957 [Rig Movement] - Export

- Jira: [PHI-3957](https://digiitphi.atlassian.net/browse/PHI-3957) · Story · To Do · no assignee · no description (as of 2026-12-16)
- Epic: [PHI-3911 FIELD](https://digiitphi.atlassian.net/browse/PHI-3911)
- PRD: [PRD Phantom Fase 2 Sprint 3 selanjutnya](https://docs.google.com/document/d/1dEUA3uMCSgKrKDDiFwh2dCS0N-ot_FbRfUp3nTGiI64/edit?tab=t.5umtgce2zye0), section "[Generator Strategy] - Export"
- Figma: [RM 01 Project Overview - Workover](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=23809-34792)
- Checked: 2026-12-16 (Jira, Figma, PRD Google Doc).

## Figma focus

**RM 01 Export button** · [Figma](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=23809-34890)

![[Sprint5/Rig Movement - M032/img/PHI-3957 - Export button.png|RM 01 Export button]]

## Screens (full frames)

**RM 01 Project Overview - Workover**

![[Sprint5/img/04 - RIG Movement & Productivity - Ticket 032 & M029/Rig Movement - Ticket M032/01 - Project Overview - Workover.png|RM 01 Project Overview - Workover]]

## PRD acceptance criteria

> Copied from the Google Doc on 2026-12-16. The text is in the original language (Bahasa Indonesia).

Location: Well Program → PHSS / PEP → Rig Movement

User story: As a Pengguna Fields, I want to mengunduh hasil pemantauan untuk dibahas bersama tim tanpa menyalin bar satu per satu, so that menerima file excel berisikan detail project rig movement.

- Given: Mendapatkan file excel yang berisi detail progress project pada gantt chart
- When: Berada di well program, klik "Export"
- Then: Sistem otomatis memberikan unduh satu file Excel (.xlsx) berisi seluruh hasil, termasuk bulan di luar layar. TBC?

## Figma comments

| Who | Date | Screen | Comment |
|---|---|---|---|
| Iva Innaya | 2026-12-14 | RM 01 (Export button) | sesuai capability FE dan BE |

## Gaps and open questions

1. The PRD section title is "[Generator Strategy] - Export". Jira says "[Rig Movement]".
2. The columns of the file are not defined. Proposal: the hover fields of PHI-3954 (rig, from, to, area, status, progress, start, end, predecessor, successor).
3. "Termasuk bulan di luar layar" is TBC. The comment says scope follows FE and BE capability. Decide if the export follows the active search and year filter.
4. The file name and the sheet layout (one row per project, or a Gantt-like grid) are not defined.

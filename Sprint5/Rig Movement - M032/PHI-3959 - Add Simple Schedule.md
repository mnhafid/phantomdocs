# PHI-3959 [Rig Movement] - Add Simple Schedule

- Jira: [PHI-3959](https://digiitphi.atlassian.net/browse/PHI-3959) · Story · To Do · no assignee · no description (as of 2026-12-16)
- Epic: [PHI-3911 FIELD](https://digiitphi.atlassian.net/browse/PHI-3911)
- PRD: [PRD Phantom Fase 2 Sprint 3 selanjutnya](https://docs.google.com/document/d/1dEUA3uMCSgKrKDDiFwh2dCS0N-ot_FbRfUp3nTGiI64/edit?tab=t.5umtgce2zye0), section "[Generator Strategy] - Add Simple Schedule"
- Figma: [RM 07 Add Project - simple schedule](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=23809-37123), [Layer 22 / 01 Simple schedule Rig Movement](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=24437-250964)
- Checked: 2026-12-16 (Jira, Figma, PRD Google Doc).

## Figma focus

**RM 07 simple schedule dialog** · [Figma](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=23809-37865)

![[Sprint5/Rig Movement - M032/img/PHI-3959 - Simple schedule dialog.png|RM 07 simple schedule dialog]]

## Screens (full frames)

**RM 07 Add Project - simple schedule**

![[Sprint5/img/04 - RIG Movement & Productivity - Ticket 032 & M029/Rig Movement - Ticket M032/07 - Project Overview - Workover.png|RM 07 Add Project - simple schedule]]

**Layer 22 / 01 Simple schedule Rig Movement**

![[Sprint5/img/22 - Simple Schedule RIG MOVEMENT, COMPRESSOR, PUMP, GENERATOR MAINTENANCE/01 - Simple schedule Rig Movement.png|Layer 22 / 01 Simple schedule Rig Movement]]

## PRD acceptance criteria

> Copied from the Google Doc on 2026-12-16. The text is in the original language (Bahasa Indonesia).

User story: As a Pengguna Fields, I want to membagi pekerjaan menjadi task, menjadwalkan normally shutdown dan onstream, serta memeriksa biaya dan dependensi sebelum menyimpan jadwal generator, so that dapat mengisi task, menjadwalkan task, normally shutdown dan onstream, memeriksa biaya dan dependensi.

- Given: Menampilkan form simple schedule
- When: Setelah mengisi form create project, dan klik "Next"
- Then: Sistem menampilkan form simple schedule dengan behavior As is, dengan Predefined Tasks:
  - #Mobilisasi Rig: Gantt Chart menggunakan tanggal ini sebagai awal rentang bar pekerjaan
  - #OnStream: Gantt Chart menggunakan tanggal ini sebagai akhir rentang bar pekerjaan.

Design link in the PRD: node 24437-250964 (layer 22, Simple schedule Rig Movement).

## Figma comments

| Who | Date | Screen | Comment |
|---|---|---|---|
| Iva Innaya | 2026-12-14 | RM section | project simple schedule start date: #MobilisasiRig, end date : #onstream |

## Gaps and open questions

1. The PRD section title and the user story were copied from Generator Strategy ("normally shutdown", "jadwal generator").
2. Three versions of the start task exist: the PRD says predefined "#Mobilisasi Rig". Figma RM 07 has "Mobilisasi rig" as a normal editable row (row 1) with no #. The MoM says the move time comes from a "moving" sub-task. Pick one.
3. Figma RM 07 predefined rows are #Perizinan, #Land Acquisition, #Site preparation, #On Stream. These look like the NWD tasks. Confirm the list for a well service project.
4. The PRD does not say if a predefined task can be deleted or left empty. If #MobilisasiRig has no date, the project cannot show on the Gantt (PHI-3954).

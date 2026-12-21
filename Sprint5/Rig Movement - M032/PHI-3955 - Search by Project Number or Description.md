# PHI-3955 [Rig Movement] - Search by Project Number/Description

- Jira: [PHI-3955](https://digiitphi.atlassian.net/browse/PHI-3955) · Story · To Do · no assignee · no description (as of 2026-12-16)
- Epic: [PHI-3911 FIELD](https://digiitphi.atlassian.net/browse/PHI-3911)
- PRD: [PRD Phantom Fase 2 Sprint 3 selanjutnya](https://docs.google.com/document/d/1dEUA3uMCSgKrKDDiFwh2dCS0N-ot_FbRfUp3nTGiI64/edit?tab=t.5umtgce2zye0), section "[Rig Movement] - Search by Project Number/Description"
- Figma: [RM 01 Project Overview - Workover](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=23809-34792)
- Checked: 2026-12-16 (Jira, Figma, PRD Google Doc).

## Figma focus

**RM 01 toolbar with search** · [Figma](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=23809-34890)

![[Sprint5/Rig Movement - M032/img/PHI-3955 - Search bar.png|RM 01 toolbar with search]]

## Screens (full frames)

**RM 01 Project Overview - Workover**

![[Sprint5/img/04 - RIG Movement & Productivity - Ticket 032 & M029/Rig Movement - Ticket M032/01 - Project Overview - Workover.png|RM 01 Project Overview - Workover]]

## PRD acceptance criteria

> Copied from the Google Doc on 2026-12-16. The text is in the original language (Bahasa Indonesia).

Location: Well Program → PHSS / PEP → Rig Movement

User story: As a Pengguna Fields, I want to memantau seluruh project rig movement yang sudah berjalan dengan filter data sesuai kebutuhan, so that dapat melihat gantt chart sesuai dengan search by.

- Sistem menampilkan Pencarian berdasarkan Project number dan Project Description
- Pengguna mengetik sebagian atau seluruh Project number dan Project Description. Setelah pengguna berhenti mengetik, Gantt Chart memperbarui hasil tanpa perlu menekan Enter.
- Pencocokan tidak membedakan huruf besar dan kecil. Contoh: g2700 cocok dengan Unit generator G2700.
- Pengguna mencari saat filter lain aktif, atau mengubah filter saat kata kunci masih terisi. Gantt Chart menampilkan Card Rig Movement yang cocok. Card yang tidak cocok disembunyikan.
- Jika tidak ada Rig yang cocok dengan kata kunci dan filter aktif: Gantt Chart menampilkan pesan "No Gantt data available."
- Pengguna mengosongkan kolom Search: filter kata kunci dihapus. Gantt Chart kembali menampilkan Card yang memenuhi filter aktif tanpa mereset pilihan pengguna.

Design link in the PRD: node 23809-47054.

## Figma comments

No open Figma comments on these screens.

## Gaps and open questions

1. The PRD design link (node 23809-47054) opens **Pump Strategy** (layer 02), not Rig Movement. The correct frame is RM 01 (node 23809-34792).
2. The example "g2700 cocok dengan Unit generator G2700" was copied from Generator Strategy. Use a project number example.
3. The placeholder says "Search data by Project Number/Description". The PRD does not say if a rig name also matches. A user will likely type a rig name on a rig chart.
4. No debounce time is given for "setelah pengguna berhenti mengetik". Use the current Gantt pages as reference.

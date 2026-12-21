# PHI-3960 [Rig Movement] - Project Details

- Jira: [PHI-3960](https://digiitphi.atlassian.net/browse/PHI-3960) · Story · To Do · no assignee · no description (as of 2026-12-16)
- Epic: [PHI-3911 FIELD](https://digiitphi.atlassian.net/browse/PHI-3911)
- PRD: [PRD Phantom Fase 2 Sprint 3 selanjutnya](https://docs.google.com/document/d/1dEUA3uMCSgKrKDDiFwh2dCS0N-ot_FbRfUp3nTGiI64/edit?tab=t.5umtgce2zye0), section "[Rig Movement] - Details Project"
- Figma: [RM 08 Project Details](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=23809-39259), [Layer 21 / 01 Project Details](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=24437-250958), [Layer 21 / 02 Project Details (predecessor hover)](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=24437-250958)
- Checked: 2026-12-16 (Jira, Figma, PRD Google Doc).

## Figma focus

**RM 08 Project Details tab** · [Figma](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=23809-39572)

![[Sprint5/Rig Movement - M032/img/PHI-3960 - Project Information.png|RM 08 Project Details tab]]

## Screens (full frames)

**RM 08 Project Details**

![[Sprint5/img/04 - RIG Movement & Productivity - Ticket 032 & M029/Rig Movement - Ticket M032/08 - Project Details.png|RM 08 Project Details]]

**Layer 21 / 01 Project Details**

![[Sprint5/img/21 - Multi Predecessor & Succesor in Project Detail/01 - Project Details.png|Layer 21 / 01 Project Details]]

**Layer 21 / 02 Project Details (predecessor hover)**

![[Sprint5/img/21 - Multi Predecessor & Succesor in Project Detail/02 - Project Details.png|Layer 21 / 02 Project Details (predecessor hover)]]

## PRD acceptance criteria

> Copied from the Google Doc on 2026-12-16. The text is in the original language (Bahasa Indonesia).

User story: As a Pengguna Fields, I want to melihat detail project yang sudah dibuat secara menyeluruh, so that dapat menampilkan dependensi pada project yang ada.

- When: Setelah membuat sebuah project dan simple schedule
- Then: Sistem menampilkan Project Details dengan behavior As is, dengan tambahan pada section tab Project Details. Project Information:
  - Project Number/AFE, WO Number, FID (new), WBS, Description, Project Category, Project Sub Category, Rig Name, Well Name, Working Area, Zone, Field, Area, Plant, Project Start Date, Project End Date, RK, RK Type
  - Estimation Cost (new): Menampilkan nilai estimasi, dalam $. Contoh: $1,000,000.00
  - Production Impact (new): Menampilkan tipe Production Gain / Loss Avoidance
  - LPO Impact: Menampilkan salah satu dari 2 opsi ini: Yes / No
  - Status
  - Predecessor: List project dengan ellipsis, contoh: Project XXX, Project XXX… Hover action: akan menampilkan semua list project Predecessor
  - Successor: List project dengan ellipsis, contoh: Project XXX, Project XXX… Hover action: akan menampilkan semua list project Successor
  - ETC, Remarks

Design link in the PRD: node 24437-250958 (layer 21, Multi Predecessor & Successor).

## Figma comments

No open Figma comments on these screens.

## Gaps and open questions

1. The PRD design link goes to layer 21, not RM 08. Both are valid: layer 21 has the predecessor hover; RM 08 is the screen in the Rig Movement flow.
2. LPO Impact is Yes/No in the PRD. Figma shows "LPO Potential" as numbers (MMSCF and BBLS). Pick one.
3. The breadcrumb in RM 08 is "Project Monitoring > PHSS ABI BD > Project Details". This links to the ABO vs ABI BD question in PHI-3958.
4. The PRD does not say where "View detail" in the Gantt hover (PHI-3954) goes. Assume this page.

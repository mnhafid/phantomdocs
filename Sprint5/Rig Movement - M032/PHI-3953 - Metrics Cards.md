# PHI-3953 [Rig Movement] - Metrics Cards

- Jira: [PHI-3953](https://digiitphi.atlassian.net/browse/PHI-3953) · Story · To Do · no assignee · no description (as of 2026-12-16)
- Epic: [PHI-3911 FIELD](https://digiitphi.atlassian.net/browse/PHI-3911)
- PRD: [PRD Phantom Fase 2 Sprint 3 selanjutnya](https://docs.google.com/document/d/1dEUA3uMCSgKrKDDiFwh2dCS0N-ot_FbRfUp3nTGiI64/edit?tab=t.5umtgce2zye0), section "[Rig Movement] - Metrics Cards"
- Figma: [RM 01 Project Overview - Workover](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=23809-34792)
- Checked: 2026-12-16 (Jira, Figma, PRD Google Doc).

## Figma focus

**RM 01 KPI row** · [Figma](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=23809-34832)

![[Sprint5/Rig Movement - M032/img/PHI-3953 - KPI cards.png|RM 01 KPI row]]

## Screens (full frames)

**RM 01 Project Overview - Workover**

![[Sprint5/img/04 - RIG Movement & Productivity - Ticket 032 & M029/Rig Movement - Ticket M032/01 - Project Overview - Workover.png|RM 01 Project Overview - Workover]]

## PRD acceptance criteria

> Copied from the Google Doc on 2026-12-16. The text is in the original language (Bahasa Indonesia).

Location: Well Program → PHSS / PEP → Rig Movement

User story: As a Pengguna Fields, I want to memantau seluruh well pada project WO yang sudah berjalan, so that dapat melihat progres dalam bentuk summary metrics card.

- Given: Menampilkan data summary well project dalam bentuk card
- When: Page well program, pada tab "Well Program"
- Then: Sistem menampilkan 3 tab section: Well Program, Rig Movement, Rig Productivity.
- Pada tab Well Program sistem menampilkan card dengan berbagai warna berbeda:
  - Total Wells: UNIQUE COUNT dari Rig yang ada pada rentang waktu yang aktif. Value-nya dapat dikroscek dengan Late Start + On-Going + Delay + Completed
  - Late Start: UNIQUE COUNT Rig dengan status Late Start
  - On-Going: UNIQUE COUNT Rig dengan status On-Going
  - Delay: UNIQUE COUNT Rig dengan status Delay
  - Completed: UNIQUE COUNT Rig dengan status Completed
  - Potential Gain: SUM Potential Rig seluruh Projects
  - Opportunity Cost: SUM Opportunity Cost seluruh Projects
- Pada (PHSS) menampilkan data PHSS saja. Pada (PEP) menampilkan data PEP saja.

## Figma comments

No open Figma comments on these screens.

## Gaps and open questions

1. The PRD "When" says tab "Well Program". This ticket is for the Rig Movement tab.
2. The PRD label is "Total Wells" and it counts rigs. Figma RM 01 says "Total projects". Decide what the card counts: rigs, wells or projects.
3. One rig can have projects with different statuses in the same year. Then Late Start + On-Going + Delay + Completed is not equal to a unique rig count. The cross-check in the PRD fails.
4. "SUM Potential Rig" has no definition. Figma shows two values (MMSCF and BBLS) for Potential Gain and Opportunity Cost.
5. The PRD does not say if the search and the year filter also change the cards.

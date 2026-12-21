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
- Then: Sistem menampilkan filter data untuk chart dan list rig: HP, All, Own, Rental

## Figma comments

| Who | Date | Screen | Comment |
|---|---|---|---|
| Iva Innaya | 2026-12-15 | RP 01 (HP filter) | ini HP apa ya mas Nanzzz Muhammad Rafly ardi.satia? |

## Gaps and open questions

1. **HP is not defined** in the PRD or in Figma. Probably rig horsepower (rig class). Then the list values and the master data column are needed.
2. Own / Rental needs an ownership field on the rig master data. Check `master_rigs` (PHI-2265) for this column.
3. The PRD says the filter applies to the chart and the rig list. Confirm it also applies to the summary cards (PHI-3962).

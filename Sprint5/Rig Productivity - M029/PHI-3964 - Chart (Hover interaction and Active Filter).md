# PHI-3964 [Rig Productivity] - Chart (Hover interaction & Active Filter)

- Jira: [PHI-3964](https://digiitphi.atlassian.net/browse/PHI-3964) · Story · To Do · no assignee · no description (as of 2026-12-16)
- Epic: [PHI-3911 FIELD](https://digiitphi.atlassian.net/browse/PHI-3911)
- PRD: [PRD Phantom Fase 2 Sprint 3 selanjutnya](https://docs.google.com/document/d/1dEUA3uMCSgKrKDDiFwh2dCS0N-ot_FbRfUp3nTGiI64/edit?tab=t.dvnm0rvr1tq), section "[Rig Productivity] - Chart (Hover interaction & Active Filter)"
- Figma: [RP 01 Rig Productivity (depth)](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=23809-31666), [RP 06 Rig Productivity (cost + hover)](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=23809-32094)
- Checked: 2026-12-16 (Jira, Figma, PRD Google Doc).

## Figma focus

**RP 01 chart (depth)** · [Figma](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=23809-31789)

![[Sprint5/Rig Productivity - M029/img/PHI-3964 - Chart depth.png|RP 01 chart (depth)]]

**RP 06 chart (cost, hover)** · [Figma](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=23809-32094)

![[Sprint5/Rig Productivity - M029/img/PHI-3964 - Chart cost hover.png|RP 06 chart (cost, hover)]]

## Screens (full frames)

**RP 01 Rig Productivity (depth)**

![[Sprint5/img/04 - RIG Movement & Productivity - Ticket 032 & M029/Rig Productivity - Ticket M029/01 - Rig Productivity.png|RP 01 Rig Productivity (depth)]]

**RP 06 Rig Productivity (cost + hover)**

![[Sprint5/img/04 - RIG Movement & Productivity - Ticket 032 & M029/Rig Productivity - Ticket M029/06 - Rig Productivity.png|RP 06 Rig Productivity (cost + hover)]]

## PRD acceptance criteria

> Copied from the Google Doc on 2026-12-16. The text is in the original language (Bahasa Indonesia).

Location: Well Program → PHSS / PEP → Rig Productivity

User story: As a user PO atau WLI, I want membandingkan produktivitas tiap rig, so that rig yang bermasalah cepat ketahuan.

- Given: Rig terdaftar dan punya project well service dengan progress dan depth harian.
- When: User membuka tab Rig Productivity.
- Then: Sistem menampilkan chart dengan:
  - Vertical axis: depth m/ day untuk filter peractive day; Cost $/ day untuk filter total
  - Horizontal axis, list fig name
  - Chart di bagi berdasarkan ketegori ownership: Own, Rental
  - Garis horizontal putus-putus menandakan avarage depth m/ day
- Hover:
  - Rig name (ketegori ownership rig tersebut)
  - By filter: Depth m/ day untuk filter peractive day; Cost $/ day untuk filter total
  - Vs average: Depth m/ day untuk filter peractive day; Cost $/ day untuk filter total
  - Active day
  - NPT

## Figma comments

| Who | Date | Screen | Comment |
|---|---|---|---|
| Muhammad Tristan | 2026-12-15 | RP 06 (chart) | tidak dibatasin untuk scroll, berstatus produksi >0 |
| Muhammad Tristan | 2026-12-15 | RP 06 (chart label) | takeout, sesuai depth |
| Muhammad Tristan | 2026-12-15 | RP 06 (Cost toggle) | Belum ada input |

## Gaps and open questions

1. The PRD joins two controls into one: "per active day → depth, total → cost". Figma has two toggle groups: [Per active day | Total] and [Depth (m) | Cost (USD)]. That gives 4 combinations. Decide which ones exist.
2. RP 06 shows mixed units on one chart ("$22.9K / day" and "3.000 m"). Tristan says take it out and follow depth.
3. Cost has no input source yet ("Belum ada input"). The Figma footnote says "Cost source: Project Management". If cost is removed, the Cost toggle and the hover cost line go too.
4. New rule from Figma, not in the PRD: show every rig with production > 0, with no limit; the chart scrolls.
5. The average line: the PRD says average depth m/day of all rigs. The MoM says red = average of all rigs, orange = rental, blue = own. Confirm the average ignores the Own/Rental filter.
6. "Active day" is not defined. Depth source in the Figma footnote: OpenWells.

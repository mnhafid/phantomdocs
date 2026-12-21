# PHI-3965 [Rig Productivity] - Rig List

- Jira: [PHI-3965](https://digiitphi.atlassian.net/browse/PHI-3965) · Story · To Do · no assignee · no description (as of 2026-12-16)
- Epic: [PHI-3911 FIELD](https://digiitphi.atlassian.net/browse/PHI-3911)
- PRD: [PRD Phantom Fase 2 Sprint 3 selanjutnya](https://docs.google.com/document/d/1dEUA3uMCSgKrKDDiFwh2dCS0N-ot_FbRfUp3nTGiI64/edit?tab=t.dvnm0rvr1tq), section "[Rig Productivity] - Rig List"
- Figma: [RP 01 Rig Productivity (depth)](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=23809-31666)
- Checked: 2026-12-16 (Jira, Figma, PRD Google Doc).

## Figma focus

**RP 01 Rig List** · [Figma](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=23809-31865)

![[Sprint5/Rig Productivity - M029/img/PHI-3965 - Rig List.png|RP 01 Rig List]]

## Screens (full frames)

**RP 01 Rig Productivity (depth)**

![[Sprint5/img/04 - RIG Movement & Productivity - Ticket 032 & M029/Rig Productivity - Ticket M029/01 - Rig Productivity.png|RP 01 Rig Productivity (depth)]]

## PRD acceptance criteria

> Copied from the Google Doc on 2026-12-16. The text is in the original language (Bahasa Indonesia).

Location: Well Program → PHSS / PEP → Rig Productivity

User story: As a user PO atau WLI, saya ingin mencari rig dan memeriksa sumur yang sedang dilayani beserta capaian periode tersebut.

- Given: Rig terdaftar ditampilkan dalam tabel
- When: User membuka tab Rig Productivity.
- Then: Sistem menampilkan table list rig:
  - indikator kepemilikan
  - Rig Name, Action (Details)
  - Current Well
  - Wells Completed (selected period)
  - Productivity (wells/month)
  - vs Selected Period (same length)
  - NPT (days)
  - Cost (USD)
- Dapat melakukan search sebagian Rig Name atau Current Well, cocok tampilkan baris yang sesuai tanpa membedakan kapital dan abaikan spasi luar.

## Figma comments

| Who | Date | Screen | Comment |
|---|---|---|---|
| Muhammad Tristan | 2026-12-15 | RP 01 (Cost column) | Take out |

## Gaps and open questions

1. The PRD keeps the Cost (USD) column. Tristan's comment says take it out. Same open point as the cost in PHI-3964.
2. The button above the table says "Input Data" in RP 01 / RP 06 and "Input NPT" in RP 03. Use one label ("Input NPT" matches PHI-3966).
3. The Productivity badge has colors (green / orange). The PRD does not give the thresholds.
4. Current Well is "-" for a rig with no active job (BTG-12). The PRD does not describe this empty state.
5. Pagination and default sort are not in the PRD. Figma lists own rigs first, then rental rigs.

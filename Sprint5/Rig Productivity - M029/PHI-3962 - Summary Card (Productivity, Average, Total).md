# PHI-3962 [Rig Productivity] - Summary card (Productivity, Average, Total)

- Jira: [PHI-3962](https://digiitphi.atlassian.net/browse/PHI-3962) · Story · To Do · no assignee · no description (as of 2026-12-16)
- Epic: [PHI-3911 FIELD](https://digiitphi.atlassian.net/browse/PHI-3911)
- PRD: [PRD Phantom Fase 2 Sprint 3 selanjutnya](https://docs.google.com/document/d/1dEUA3uMCSgKrKDDiFwh2dCS0N-ot_FbRfUp3nTGiI64/edit?tab=t.dvnm0rvr1tq), section "[Rig Productivity] - Summary card (Productivity, Average, Total)"
- Figma: [RP 01 Rig Productivity (depth)](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=23809-31666)
- Checked: 2026-12-16 (Jira, Figma, PRD Google Doc).

## Figma focus

**RP 01 summary cards** · [Figma](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=23809-31756)

![[Sprint5/Rig Productivity - M029/img/PHI-3962 - Summary cards.png|RP 01 summary cards]]

## Screens (full frames)

**RP 01 Rig Productivity (depth)**

![[Sprint5/img/04 - RIG Movement & Productivity - Ticket 032 & M029/Rig Productivity - Ticket M029/01 - Rig Productivity.png|RP 01 Rig Productivity (depth)]]

## PRD acceptance criteria

> Copied from the Google Doc on 2026-12-16. The text is in the original language (Bahasa Indonesia).

Location: Well Program → PHSS / PEP → Rig Productivity

User story: As a user PO atau WLI, I want membandingkan produktivitas tiap rig, so that rig yang bermasalah cepat ketahuan.

- Given: Rig terdaftar dan punya project well service dengan progress dan depth harian.
- When: User membuka tab Rig Productivity.
- Then: Sistem Metrik card depth per active day, cost per day, NPT.
- Productivity: Rata-rata produktivitas rig per bulan
  - Productivity per Rig = Total Wells Completed ÷ Total Period. Contoh: RIG (BKY-05): 18 Well ÷ 12 month = 1.5 wells/month
  - Summary card: Average Productivity = Σ Productivity seluruh rig ÷ Jumlah rig yang diperhitungkan. Contoh: = 20.6 ÷ 17= 1.2118 (1.2 wells/month) diambil 1 angka dibelakang koma
  - Selected period: behavior As is. Contoh: Current 1.2, Previous 1.0 → (1.2 − 1.0) ÷ 1.0 × 100% = +20%
- Average days per well: Rata-rata waktu penyelesaian pekerjaan sumur
  - Actual day = Σ Actual Days pekerjaan yang selesai ÷ Total Wells Completed. Contoh: = 2.575 ÷ 111 = 23.198 (23.2 days)
  - Wells Completed: COUNT penugasan pekerjaan sumur yang selesai dalam periode terpilih
- Total NPT: Akumulasi waktu tidak produktif
  - Total NPT Hours = Σ Duration seluruh NPT Entries
  - Total NPT Days = Total NPT Hours ÷ 24. Contoh: Total NPT Hours = 3.117,6 jam; Total NPT Days = 3.117,6 ÷ 24 = 129,9 days

## Figma comments

| Who | Date | Screen | Comment |
|---|---|---|---|
| Iva Innaya | 2026-12-14 | RP 01 (cards) | perhitungannya bagaimana? |

## Gaps and open questions

1. The intro line says "depth per active day, cost per day, NPT". The three cards are Productivity, Average days per well and Total NPT. The intro line is wrong.
2. Productivity is wells ÷ months. The PRD does not say the value for the 1D and 1W time frames (a fraction of a month).
3. "Jumlah rig yang diperhitungkan" has no definition: all rigs, or only rigs with at least one completed well? This changes the average.
4. Average Productivity is a simple mean of the rig values, not total wells ÷ total months. Confirm this is intended.
5. "Previous period" is not defined. Assume the period of the same length just before the selected one (Rig List uses "same length").
6. The examples use "." as a thousands separator ("2.575" = 2,575 days, "3.117,6" = 3,117.6 hours). Decide the display locale.
7. The Figma comment "perhitungannya bagaimana?" is answered by this PRD section. It can be resolved in Figma.

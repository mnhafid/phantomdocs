# RP05 Rig Productivity with Entitas filter and hover

- Figma frame: [23809-32537](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=23809-32537)
- Tickets: [PHI-3961](../Rig%20Productivity%20-%20M029/PHI-3961%20-%20Filter%20Data%20%28Date%2C%20Field%2C%20Area%29.md), [PHI-3964](../Rig%20Productivity%20-%20M029/PHI-3964%20-%20Chart%20%28Hover%20interaction%20and%20Active%20Filter%29.md)
- PRD: [PRD Phantom Fase 2 Sprint 3 selanjutnya](https://docs.google.com/document/d/1dEUA3uMCSgKrKDDiFwh2dCS0N-ot_FbRfUp3nTGiI64/edit?tab=t.dvnm0rvr1tq)
- Checked: 2026-12-17. Each PRD quote was matched to the live Google Doc.
- Result: 2 Match, 1 Differs, 1 Not in PRD

## Full screen

![[Sprint5/img/04 - RIG Movement & Productivity - Ticket 032 & M029/Rig Productivity - Ticket M029/05 - Rig Productivity.png|RP05 Rig Productivity with Entitas filter and hover]]

## Slices

### RP05-01 Period buttons and date picker: Match

![[Sprint5/Rig Microslices/img/RP05-01 - Period buttons and date picker.png|Period buttons and date picker]]

- Figma text (OCR): `1D · 1W · 1M · 1Y · 5Y · Jan 2026 - Dec 2026`
- PRD ([PHI-3961](../Rig%20Productivity%20-%20M029/PHI-3961%20-%20Filter%20Data%20%28Date%2C%20Field%2C%20Area%29.md)): "Time frame: day, week, month, year, 5 year. Behavior as is"
- Verdict: **Match**. Same as RP 01.
- Figma node: [23809-32611](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=23809-32611). Box in frame: x 317, y 276, 579×48.

### RP05-02 Entitas, Field and Area filters: Differs

![[Sprint5/Rig Microslices/img/RP05-02 - Entitas, Field and Area filters.png|Entitas, Field and Area filters]]

- Figma text (OCR): `Entitas · All · Field · All · Area · All`
- PRD ([PHI-3961](../Rig%20Productivity%20-%20M029/PHI-3961%20-%20Filter%20Data%20%28Date%2C%20Field%2C%20Area%29.md)): "Field: list field ...; Area: list area ..."
- Verdict: **Differs**. An extra "Entitas" dropdown is before Field and Area. The PRD and Jira do not have it.
- Figma node: [23809-32618](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=23809-32618). Box in frame: x 904, y 257, 640×67.

### RP05-03 Hover tooltip: Match

![[Sprint5/Rig Microslices/img/RP05-03 - Hover tooltip.png|Hover tooltip]]

- Figma text (OCR): `BKY - 05 (Own Rig) · Depth / day · 122 m/day · Vs average · +41% · Active days · 327 · NPT · 194 h`
- PRD ([PHI-3964](../Rig%20Productivity%20-%20M029/PHI-3964%20-%20Chart%20%28Hover%20interaction%20and%20Active%20Filter%29.md)): "Hover: Rig name (ketegori ownership rig tersebut); By filter: Depth m/ day untuk filter peractive day; Vs average; Active day; NPT"
- Verdict: **Match**. "BKY - 05 (Own Rig)", Depth / day 122 m/day, Vs average +41%, Active days 327, NPT 194 h.
- Figma node: [23809-32738](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=23809-32738). Box in frame: x 434, y 906, 198×128.

### RP05-04 Chart footnote: Not in PRD

![[Sprint5/Rig Microslices/img/RP05-04 - Chart footnote.png|Chart footnote]]

- Figma text (OCR): `Sample data. Depth source: OpenWells. Cost source: Project Management.`
- PRD: no line for this part (PHI-3964).
- Verdict: **Not in PRD**. Footnote: "Sample data. Depth source: OpenWells. Cost source: Project Management." The PRD gives no data source. Confirm the sources.
- Figma node: [23809-32737](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=23809-32737). Box in frame: x 350, y 1060, 1328×29.

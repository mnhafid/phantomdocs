# RP06 Rig Productivity (cost per day, hover)

- Figma frame: [23809-32094](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=23809-32094)
- Tickets: [PHI-3964](../Rig%20Productivity%20-%20M029/PHI-3964%20-%20Chart%20%28Hover%20interaction%20and%20Active%20Filter%29.md)
- PRD: [PRD Phantom Fase 2 Sprint 3 selanjutnya](https://docs.google.com/document/d/1dEUA3uMCSgKrKDDiFwh2dCS0N-ot_FbRfUp3nTGiI64/edit?tab=t.dvnm0rvr1tq)
- Checked: 2026-12-17. Each PRD quote was matched to the live Google Doc.
- Result: 1 Match, 2 Differs

## Full screen

![[Sprint5/img/04 - RIG Movement & Productivity - Ticket 032 & M029/Rig Productivity - Ticket M029/06 - Rig Productivity.png|RP06 Rig Productivity (cost per day, hover)]]

## Slices

### RP06-01 Chart title and toggles (cost): Differs

![[Sprint5/Rig Microslices/img/RP06-01 - Chart title and toggles (cost).png|Chart title and toggles (cost)]]

- Figma text (OCR): `Depth per active day, per rig vs average · Per active day · Total · Depth (m) · Cost (USD)`
- PRD ([PHI-3964](../Rig%20Productivity%20-%20M029/PHI-3964%20-%20Chart%20%28Hover%20interaction%20and%20Active%20Filter%29.md)): "Cost $/ day untuk filter total"
- Verdict: **Differs**. Total and Depth (m) are both selected, but the chart shows cost. The title still says "Depth per active day, per rig vs average".
- Figma node: [23809-32094](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=23809-32094). Box in frame: x 350, y 668, 1328×40.

### RP06-02 Chart body (cost): Differs

![[Sprint5/Rig Microslices/img/RP06-02 - Chart body (cost).png|Chart body (cost)]]

- Figma text (OCR): `$40K · $30K · $20K · $10K · $0 · $22.9K / day · $20.9K / day · 3.000 m · ----- · 2.654 m · 2.654 m · 2.000 m · BKY - 05 (Own Rig) · Cost / day · $ 22.9K/day · Vs average · +41% · Active days · 327 · NPT · 194 h · BKY-05 · PNR-04 · RNT-11 · MDN-07 · KDR-01 · TJG-03 · ------------------verage 2.498 m `
- PRD ([PHI-3964](../Rig%20Productivity%20-%20M029/PHI-3964%20-%20Chart%20%28Hover%20interaction%20and%20Active%20Filter%29.md)): "Vertical axis: ... Cost $/ day untuk filter total; Garis horizontal putus-putus menandakan avarage depth m/ day"
- Verdict: **Differs**. The y axis is in $ ($0 to $40K). Bar labels mix "$22.9K / day" and metres ("3.000 m"). The average line says "Average 2.498 m".
- Figma node: [23809-32094](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=23809-32094). Box in frame: x 350, y 753, 1328×299.

### RP06-03 Hover tooltip (cost): Match

![[Sprint5/Rig Microslices/img/RP06-03 - Hover tooltip (cost).png|Hover tooltip (cost)]]

- Figma text (OCR): `BKY - 05 (Own Rig) · Cost / day · $ 22.9K/day · Vs average · +41% · Active days · 327 · NPT · 194 h`
- PRD ([PHI-3964](../Rig%20Productivity%20-%20M029/PHI-3964%20-%20Chart%20%28Hover%20interaction%20and%20Active%20Filter%29.md)): "By filter: ... Cost $/ day untuk filter total"
- Verdict: **Match**. "Cost / day $ 22.9K/day". Vs average, Active days and NPT are the same as the depth hover.
- Figma node: [23809-32294](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=23809-32294). Box in frame: x 428, y 878, 198×128.

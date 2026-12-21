# RM04 Gantt 2 years, more lanes per rig

- Figma frame: [23809-38148](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=23809-38148)
- Tickets: [PHI-3954](../Rig%20Movement%20-%20M032/PHI-3954%20-%20Gantt%20Chart%20%28with%20Hover%20interaction%29.md)
- PRD: [PRD Phantom Fase 2 Sprint 3 selanjutnya](https://docs.google.com/document/d/1dEUA3uMCSgKrKDDiFwh2dCS0N-ot_FbRfUp3nTGiI64/edit?tab=t.5umtgce2zye0)
- Checked: 2026-12-17. Each PRD quote was matched to the live Google Doc.
- Result: 1 Match, 2 Differs

## Full screen

![[Sprint5/img/04 - RIG Movement & Productivity - Ticket 032 & M029/Rig Movement - Ticket M032/04 - Project Overview - Workover.png|RM04 Gantt 2 years, more lanes per rig]]

## Slices

### RM04-01 Gantt header, two years: Match

![[Sprint5/Rig Microslices/img/RM04-01 - Gantt header, two years.png|Gantt header, two years]]

- Figma text (OCR): `Rig · Jan · Feb · Mar · Apr · May · 2026 · Jun · Jul · Aug · Sep · Oct · Nov · Dec · Jan · Feb · Mar`
- PRD ([PHI-3954](../Rig%20Movement%20-%20M032/PHI-3954%20-%20Gantt%20Chart%20%28with%20Hover%20interaction%29.md)): "Pada horizontal axis, terdapat informasi bulan. Dan tahun sesuai filter yang dipilih"
- Verdict: **Match**. 2026 (blue) and 2027 (green) side by side.
- Figma node: [23809-38278](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=23809-38278). Box in frame: x 317, y 528, 1426×78.

### RM04-02 Rig column, rows with more lanes: Differs

![[Sprint5/Rig Microslices/img/RM04-02 - Rig column, rows with more lanes.png|Rig column, rows with more lanes]]

- Figma text (OCR): `BKY-05 · TJG-03 · PNR-04 · RNT-11`
- PRD ([PHI-3954](../Rig%20Movement%20-%20M032/PHI-3954%20-%20Gantt%20Chart%20%28with%20Hover%20interaction%29.md)): "Untuk dua Project dengan generator yang sama, Project yang tanggal mulai barnya lebih awal ditempatkan di paling atas."
- Verdict: **Differs**. Rows are taller when a rig has more lanes. The PRD rule says "generator" (copied from Generator Strategy). Read it as "rig".
- Figma node: [23809-38832](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=23809-38832). Box in frame: x 317, y 598, 148×784.

### RM04-03 Lanes and bars: Differs

![[Sprint5/Rig Microslices/img/RM04-03 - Lanes and bars.png|Lanes and bars]]

- Figma text (OCR): `TODAY · Move to BDK-209 · Completed · Move to BDK- 567 · Completed · Move to BDK - 219 · Delay · 31% · Move to BDK - 553 · Late Start · 0% · Move to NLM-240 · Completed · Move to NLM- 256 · Completed · Move to NLM - 928 · On Time · 74% · • WIl70 · MIT · • Droia · • Drillina 79 · RDK-005 · • WI179 · `
- PRD ([PHI-3954](../Rig%20Movement%20-%20M032/PHI-3954%20-%20Gantt%20Chart%20%28with%20Hover%20interaction%29.md)): "Tiap item merepresentasikan 1 project rig movement"
- Verdict: **Differs**. Lower lanes show small chips ("WLI Z9", "Drilling Z9", "BDK-005", "Proje..."). These are not "Move to" cards. The PRD does not describe them.
- Figma node: [23809-38844](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=23809-38844). Box in frame: x 457, y 598, 1285×784.

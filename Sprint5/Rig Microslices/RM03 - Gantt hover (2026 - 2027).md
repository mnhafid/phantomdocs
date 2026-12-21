# RM03 Gantt hover (2026 - 2027)

- Figma frame: [23809-38900](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=23809-38900)
- Tickets: [PHI-3954](../Rig%20Movement%20-%20M032/PHI-3954%20-%20Gantt%20Chart%20%28with%20Hover%20interaction%29.md), [PHI-3956](../Rig%20Movement%20-%20M032/PHI-3956%20-%20Filter%20by%20Year.md)
- PRD: [PRD Phantom Fase 2 Sprint 3 selanjutnya](https://docs.google.com/document/d/1dEUA3uMCSgKrKDDiFwh2dCS0N-ot_FbRfUp3nTGiI64/edit?tab=t.5umtgce2zye0)
- Checked: 2026-12-17. Each PRD quote was matched to the live Google Doc.
- Result: 4 Match, 1 Differs

## Full screen

![[Sprint5/img/04 - RIG Movement & Productivity - Ticket 032 & M029/Rig Movement - Ticket M032/03 - Project Overview - Workover.png|RM03 Gantt hover (2026 - 2027)]]

## Slices

### RM03-01 Year filter shows a range: Match

![[Sprint5/Rig Microslices/img/RM03-01 - Year filter shows a range.png|Year filter shows a range]]

- Figma text (OCR): `2026 - 2027`
- PRD ([PHI-3956](../Rig%20Movement%20-%20M032/PHI-3956%20-%20Filter%20by%20Year.md)): "Rentang 2 tahun: Menampilkan data 2 tahun, dengan format YYYY-YYYY (Behavior As is)"
- Verdict: **Match**. The field shows "2026 - 2027".
- Figma node: [23809-38995](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=23809-38995). Box in frame: x 1272, y 444, 162×52.

### RM03-02 Gantt header, month and year: Differs

![[Sprint5/Rig Microslices/img/RM03-02 - Gantt header, month and year.png|Gantt header, month and year]]

- Figma text (OCR): `Rig Name · Jan · Feb · Mar · Apr · Mav · TODAY · 2026 · Jun · Jul · Aug · Sep · Oct · Nov · Dec`
- PRD ([PHI-3954](../Rig%20Movement%20-%20M032/PHI-3954%20-%20Gantt%20Chart%20%28with%20Hover%20interaction%29.md)): "Pada horizontal axis, terdapat informasi bulan. Dan tahun sesuai filter yang dipilih"
- Verdict: **Differs**. The filter is 2026 - 2027, but the header shows only 2026 (Jan to Dec). RM 04 shows both years. TODAY is in May here and in Nov in RM 01.
- Figma node: [23809-39031](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=23809-39031). Box in frame: x 317, y 528, 1410×78.

### RM03-03 Rig name column: Match

![[Sprint5/Rig Microslices/img/RM03-03 - Rig name column.png|Rig name column]]

- Figma text (OCR): `BKY-05 · TJG-03 · PNR-04 · RGT-06`
- PRD ([PHI-3954](../Rig%20Movement%20-%20M032/PHI-3954%20-%20Gantt%20Chart%20%28with%20Hover%20interaction%29.md)): "Pada vertical axis, terdapat informasi Rig name."
- Verdict: **Match**. BKY-05, TJG-03, PNR-04, RGT-06.
- Figma node: [23809-39075](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=23809-39075). Box in frame: x 318, y 597, 158×404.

### RM03-04 Highlight, dim and dependency lines: Match

![[Sprint5/Rig Microslices/img/RM03-04 - Highlight, dim and dependency lines.png|Highlight, dim and dependency lines]]

- Figma text (OCR): `Move to BDK-001 · Completed · Move to TNJ-001 · On Time · 63% · Move to LMP-002 · Completed · Move to NLM-001 · Delay · 18% · Move to SGA-002 · Completed · Move to TNJ-002 · Late Start · 0% · Move to DMI-002 · Completed · Move to LMP-008 · On Time · 24% · Move to SEM-001 · Not Started · 0%`
- PRD ([PHI-3954](../Rig%20Movement%20-%20M032/PHI-3954%20-%20Gantt%20Chart%20%28with%20Hover%20interaction%29.md)): "Menyorot card terkait dan meredupkan card lain; Jika ada card dengan unit yang dependensi sama berdasarkan relasi proyek. Akan memunculkan line penghubung card terkait. Unit sama menampilkan garis tebal"
- Verdict: **Match**. The hovered card and its linked cards stay bright. Other cards are dim. Black connector lines join them. A thick line for the same unit is not visible: all lines look the same.
- Figma node: [23809-39192](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=23809-39192). Box in frame: x 468, y 597, 773×404.

### RM03-05 Hover popup: Match

![[Sprint5/Rig Microslices/img/RM03-05 - Hover popup.png|Hover popup]]

- Figma text (OCR): `Move to LMP-008 · Rig Name · From · To · Area · Plan Status · Revision · Planned by · Status · Progress · Start · End · Predecessor · Successor · RGT-06 · DMI-002 · LMP-008 · LMP · Approved (FM) · Rev 0 · WLI · On Time · 24% · 23/04/2026 · 31/07/2026 · Move to NLM-001 · Move to PAM-001 · View Detail`
- PRD ([PHI-3954](../Rig%20Movement%20-%20M032/PHI-3954%20-%20Gantt%20Chart%20%28with%20Hover%20interaction%29.md)): "Menampilkan detail project movement pada card yang dipilih; Struktur: Rig name, From, To, Area, Plan status, Revision, Planned By, Status, Progress, Start, End, Predecessor, Successor, Action button View detail"
- Verdict: **Match**. All 14 items are present and in the PRD order. From and To have no input field in Add Project (RM 06).
- Figma node: [23809-39207](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=23809-39207). Box in frame: x 1228, y 664, 318×458.

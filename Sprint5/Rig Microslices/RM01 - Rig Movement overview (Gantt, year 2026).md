# RM01 Rig Movement overview (Gantt, year 2026)

- Figma frame: [23809-34792](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=23809-34792)
- Tickets: [PHI-3953](../Rig%20Movement%20-%20M032/PHI-3953%20-%20Metrics%20Cards.md), [PHI-3954](../Rig%20Movement%20-%20M032/PHI-3954%20-%20Gantt%20Chart%20%28with%20Hover%20interaction%29.md), [PHI-3955](../Rig%20Movement%20-%20M032/PHI-3955%20-%20Search%20by%20Project%20Number%20or%20Description.md), [PHI-3956](../Rig%20Movement%20-%20M032/PHI-3956%20-%20Filter%20by%20Year.md), [PHI-3957](../Rig%20Movement%20-%20M032/PHI-3957%20-%20Export.md), [PHI-3958](../Rig%20Movement%20-%20M032/PHI-3958%20-%20Add%20Project.md)
- PRD: [PRD Phantom Fase 2 Sprint 3 selanjutnya](https://docs.google.com/document/d/1dEUA3uMCSgKrKDDiFwh2dCS0N-ot_FbRfUp3nTGiI64/edit?tab=t.5umtgce2zye0)
- Checked: 2026-12-17. Each PRD quote was matched to the live Google Doc.
- Result: 14 Match, 5 Differs, 2 Not in PRD, 1 Behavior

## Full screen

![[Sprint5/img/04 - RIG Movement & Productivity - Ticket 032 & M029/Rig Movement - Ticket M032/01 - Project Overview - Workover.png|RM01 Rig Movement overview (Gantt, year 2026)]]

## Slices

### RM01-01 Breadcrumb: Match

![[Sprint5/Rig Microslices/img/RM01-01 - Breadcrumb.png|Breadcrumb]]

- Figma text (OCR): `• > Well Program > PHSS > Rig Movement`
- PRD ([PHI-3953](../Rig%20Movement%20-%20M032/PHI-3953%20-%20Metrics%20Cards.md)): "Location: Well Program → PHSS / PEP → Rig Movement"
- Verdict: **Match**. Breadcrumb is Well Program > PHSS > Rig Movement.
- Figma node: [23809-47045](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=23809-47045). Box in frame: x 284, y 76, 1460×55.

### RM01-02 Tabs Well Program / Rig Movement / Rig Productivity: Match

![[Sprint5/Rig Microslices/img/RM01-02 - Tabs Well Program - Rig Movement - Rig Productivity.png|Tabs Well Program / Rig Movement / Rig Productivity]]

- Figma text (OCR): `Well Program · Rig Movement · Rig Productivity`
- PRD ([PHI-3953](../Rig%20Movement%20-%20M032/PHI-3953%20-%20Metrics%20Cards.md)): "Sistem menampilkan 3 tab section: Well Program, Rig Movement, Rig Productivity."
- Verdict: **Match**. 3 tabs. Rig Movement is active.
- Figma node: [23809-34826](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=23809-34826). Box in frame: x 296, y 155, 1436×57.

### RM01-03 Section title: Not in PRD

![[Sprint5/Rig Microslices/img/RM01-03 - Section title.png|Section title]]

- Figma text (OCR): `Project Monitoring Overview`
- PRD: no line for this part (PHI-3953).
- Verdict: **Not in PRD**. Title "Project Monitoring Overview". The PRD gives no title.
- Figma node: [23809-34831](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=23809-34831). Box in frame: x 300, y 252, 344×40.

### RM01-04 KPI Total projects: Differs

![[Sprint5/Rig Microslices/img/RM01-04 - KPI Total projects.png|KPI Total projects]]

- Figma text (OCR): `48 · Total projects`
- PRD ([PHI-3953](../Rig%20Movement%20-%20M032/PHI-3953%20-%20Metrics%20Cards.md)): "Total Wells: UNIQUE COUNT dari Rig yang ada pada rentang waktu yang aktif. Value-nya dapat dikroscek dengan Late Start + On-Going + Delay + Completed"
- Verdict: **Differs**. Label is "Total projects", not "Total Wells". The PRD counts rigs. The sample adds up: 1 + 8 + 15 + 24 = 48. The legend has a "Not Started" status, but there is no card for it and it is not in the PRD sum.
- Figma node: [23809-34833](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=23809-34833). Box in frame: x 300, y 300, 197×119.

### RM01-05 KPI Late Start: Match

![[Sprint5/Rig Microslices/img/RM01-05 - KPI Late Start.png|KPI Late Start]]

- Figma text (OCR): `1 · Late Start`
- PRD ([PHI-3953](../Rig%20Movement%20-%20M032/PHI-3953%20-%20Metrics%20Cards.md)): "Late Start: UNIQUE COUNT Rig dengan status Late Start"
- Verdict: **Match**. Label and colour (red) match. The count unit (rig or project) is open, see RM01-04.
- Figma node: [23809-34843](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=23809-34843). Box in frame: x 505, y 300, 197×119.

### RM01-06 KPI On-Going: Match

![[Sprint5/Rig Microslices/img/RM01-06 - KPI On-Going.png|KPI On-Going]]

- Figma text (OCR): `8 · On-Going`
- PRD ([PHI-3953](../Rig%20Movement%20-%20M032/PHI-3953%20-%20Metrics%20Cards.md)): "On-Going: UNIQUE COUNT Rig dengan status On-Going"
- Verdict: **Match**. The card says On-Going. The Gantt legend says "On Time". Two names for one status.
- Figma node: [23809-34849](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=23809-34849). Box in frame: x 710, y 300, 197×119.

### RM01-07 KPI Delay: Match

![[Sprint5/Rig Microslices/img/RM01-07 - KPI Delay.png|KPI Delay]]

- Figma text (OCR): `15 · Delay`
- PRD ([PHI-3953](../Rig%20Movement%20-%20M032/PHI-3953%20-%20Metrics%20Cards.md)): "Delay: UNIQUE COUNT Rig dengan status Delay"
- Verdict: **Match**.
- Figma node: [23809-34855](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=23809-34855). Box in frame: x 915, y 300, 197×119.

### RM01-08 KPI Completed: Match

![[Sprint5/Rig Microslices/img/RM01-08 - KPI Completed.png|KPI Completed]]

- Figma text (OCR): `24 · Completed`
- PRD ([PHI-3953](../Rig%20Movement%20-%20M032/PHI-3953%20-%20Metrics%20Cards.md)): "Completed: UNIQUE COUNT Rig dengan status Completed"
- Verdict: **Match**.
- Figma node: [23809-34861](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=23809-34861). Box in frame: x 1120, y 300, 197×119.

### RM01-09 KPI Potential Gain: Differs

![[Sprint5/Rig Microslices/img/RM01-09 - KPI Potential Gain.png|KPI Potential Gain]]

- Figma text (OCR): `412,80 · 1,06 · Potential Gain`
- PRD ([PHI-3953](../Rig%20Movement%20-%20M032/PHI-3953%20-%20Metrics%20Cards.md)): "Potential Gain: SUM Potential Rig seluruh Projects"
- Verdict: **Differs**. The card shows 2 numbers (412,80 and 1,06) with no unit. The PRD gives one sum. "Potential Rig" has no definition.
- Figma node: [23809-34867](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=23809-34867). Box in frame: x 1325, y 300, 197×119.

### RM01-10 KPI Opportunity Cost: Differs

![[Sprint5/Rig Microslices/img/RM01-10 - KPI Opportunity Cost.png|KPI Opportunity Cost]]

- Figma text (OCR): `21.480,7 · 5,93 · Opportunity Cost`
- PRD ([PHI-3953](../Rig%20Movement%20-%20M032/PHI-3953%20-%20Metrics%20Cards.md)): "Opportunity Cost: SUM Opportunity Cost seluruh Projects"
- Verdict: **Differs**. The card shows 2 numbers (21.480,7 and 5,93) with no unit or currency.
- Figma node: [23809-34874](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=23809-34874). Box in frame: x 1530, y 300, 197×119.

### RM01-11 Search field: Match

![[Sprint5/Rig Microslices/img/RM01-11 - Search field.png|Search field]]

- Figma text (OCR): `Search data by Project Number/Description`
- PRD ([PHI-3955](../Rig%20Movement%20-%20M032/PHI-3955%20-%20Search%20by%20Project%20Number%20or%20Description.md)): "Sistem menampilkan Pencarian berdasarkan Project number dan Project Description"
- Verdict: **Match**. Placeholder: "Search data by Project Number/Description". Debounce, case rules and the empty message are behavior. Figma cannot show them.
- Figma node: [23809-34889](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=23809-34889). Box in frame: x 317, y 442, 844×56.

### RM01-12 Two icon buttons: Not in PRD

![[Sprint5/Rig Microslices/img/RM01-12 - Two icon buttons.png|Two icon buttons]]

- Figma text (OCR): none (icons or graphics only)
- PRD: no line for this part.
- Verdict: **Not in PRD**. 2 icon buttons (mail and collapse) next to the search. The PRD does not name them.
- Figma node: [23809-34889](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=23809-34889). Box in frame: x 1160, y 442, 112×56.

### RM01-13 Year filter: Match

![[Sprint5/Rig Microslices/img/RM01-13 - Year filter.png|Year filter]]

- Figma text (OCR): `2026`
- PRD ([PHI-3956](../Rig%20Movement%20-%20M032/PHI-3956%20-%20Filter%20by%20Year.md)): "By Default menampilkan tahun berjalan saat ini"
- Verdict: **Match**. Default 2026 (current year in the design).
- Figma node: [23809-34902](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=23809-34902). Box in frame: x 1272, y 444, 162×52.

### RM01-14 Export button: Behavior

![[Sprint5/Rig Microslices/img/RM01-14 - Export button.png|Export button]]

- Figma text (OCR): `Export`
- PRD ([PHI-3957](../Rig%20Movement%20-%20M032/PHI-3957%20-%20Export.md)): "Sistem otomatis memberikan unduh satu file Excel (.xlsx) berisi seluruh hasil, termasuk bulan di luar layar. TBC?"
- Verdict: **Behavior**. The button exists. The file content is not designed.
- Figma node: [23809-34907](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=23809-34907). Box in frame: x 1434, y 444, 113×52.

### RM01-15 Add Project button: Differs

![[Sprint5/Rig Microslices/img/RM01-15 - Add Project button.png|Add Project button]]

- Figma text (OCR): `+ Add Project`
- PRD ([PHI-3958](../Rig%20Movement%20-%20M032/PHI-3958%20-%20Add%20Project.md)): "When: Berada di Generator Strategy, klik "Add Project". Then: Sistem akan pindah ke dashboard project monitoring dan user memilih sesuai kebutuhan."
- Verdict: **Differs**. The button opens "Add Project ABO" (RM 06) directly. The PRD says the user goes to Project Monitoring first and picks "PHSS/PEP ABI NBD".
- Figma node: [23809-34908](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=23809-34908). Box in frame: x 1547, y 444, 182×52.

### RM01-16 Legend: Match

![[Sprint5/Rig Microslices/img/RM01-16 - Legend.png|Legend]]

- Figma text (OCR): `Completed · On Time · Delay · • Not Started · Late Start · •• Project Interpedency`
- PRD ([PHI-3954](../Rig%20Movement%20-%20M032/PHI-3954%20-%20Gantt%20Chart%20%28with%20Hover%20interaction%29.md)): "Pewarnaan: Warna card = status"
- Verdict: **Match**. 5 statuses: Completed, On Time, Delay, Not Started, Late Start, plus the interdependency line. Typo: "Project Interpedency".
- Figma node: [23817-47225](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=23817-47225). Box in frame: x 1086, y 496, 628×32.

### RM01-17 Gantt header (year, months): Match

![[Sprint5/Rig Microslices/img/RM01-17 - Gantt header (year, months).png|Gantt header (year, months)]]

- Figma text (OCR): `Rig Name · Jan · Feb · Mar`
- PRD ([PHI-3954](../Rig%20Movement%20-%20M032/PHI-3954%20-%20Gantt%20Chart%20%28with%20Hover%20interaction%29.md)): "Pada horizontal axis, terdapat informasi bulan. Dan tahun sesuai filter yang dipilih"
- Verdict: **Match**. Year row 2026, then Jan to Dec.
- Figma node: [23809-34929](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=23809-34929). Box in frame: x 317, y 528, 1394×78.

### RM01-18 Rig name column: Differs

![[Sprint5/Rig Microslices/img/RM01-18 - Rig name column.png|Rig name column]]

- Figma text (OCR): `BKY-05 · BKY-04 · ELANG-3 · ELANG - 2 · ELANG - 2 · ELANG - 2`
- PRD ([PHI-3954](../Rig%20Movement%20-%20M032/PHI-3954%20-%20Gantt%20Chart%20%28with%20Hover%20interaction%29.md)): "Pada vertical axis, terdapat informasi Rig name. Pada (PHSS) karna project rigless expected ditampilkan area"
- Verdict: **Differs**. Rig names are shown. "ELANG - 2" has 3 separate rows. RM 04 puts one rig in one row with more lanes. No area is shown for rigless projects.
- Figma node: [23809-34924](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=23809-34924). Box in frame: x 318, y 598, 140×752.

### RM01-19 Bar: Completed: Match

![[Sprint5/Rig Microslices/img/RM01-19 - Bar: Completed.png|Bar: Completed]]

- Figma text (OCR): `Move to BDK-209 · Completed`
- PRD ([PHI-3954](../Rig%20Movement%20-%20M032/PHI-3954%20-%20Gantt%20Chart%20%28with%20Hover%20interaction%29.md)): "Jika project selesai menampilkan "Complete" saja."
- Verdict: **Match**. "Move to BDK-209" and "Completed". No percentage. The text is "Completed", the PRD says "Complete".
- Figma node: [23809-34957](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=23809-34957). Box in frame: x 448, y 618, 180×92.

### RM01-20 Bar: Delay with progress: Match

![[Sprint5/Rig Microslices/img/RM01-20 - Bar: Delay with progress.png|Bar: Delay with progress]]

- Figma text (OCR): `Move to BDK - 219 · Delay · 31%`
- PRD ([PHI-3954](../Rig%20Movement%20-%20M032/PHI-3954%20-%20Gantt%20Chart%20%28with%20Hover%20interaction%29.md)): "Jika project project on going atau not started, menampilkan actual status dan percentage progress"
- Verdict: **Match**. "Move to BDK - 219", Delay, 31 %, progress bar.
- Figma node: [23809-34957](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=23809-34957). Box in frame: x 1036, y 618, 366×92.

### RM01-21 Bar: On Time with progress: Match

![[Sprint5/Rig Microslices/img/RM01-21 - Bar: On Time with progress.png|Bar: On Time with progress]]

- Figma text (OCR): `Move to NLM - 928 · On Time · 74%`
- PRD ([PHI-3954](../Rig%20Movement%20-%20M032/PHI-3954%20-%20Gantt%20Chart%20%28with%20Hover%20interaction%29.md)): "Jika project project on going atau not started, menampilkan actual status dan percentage progress"
- Verdict: **Match**. On Time, 74 %, progress bar.
- Figma node: [23809-35001](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=23809-35001). Box in frame: x 1388, y 742, 296×92.

### RM01-22 Bar: Late Start and TODAY line: Match

![[Sprint5/Rig Microslices/img/RM01-22 - Bar: Late Start and TODAY line.png|Bar: Late Start and TODAY line]]

- Figma text (OCR): `NOV · TODAY · Dec · Move to BDK - 553 · Late Sart · 0%`
- PRD ([PHI-3954](../Rig%20Movement%20-%20M032/PHI-3954%20-%20Gantt%20Chart%20%28with%20Hover%20interaction%29.md)): "Line indicator: garis merah melintang, mempresentasikan hari saat ini (Today)"
- Verdict: **Match**. Red vertical line with a "TODAY" label. Late Start card shows 0 %.
- Figma node: [23809-34957](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=23809-34957). Box in frame: x 1496, y 580, 215×132.

# RM07 Simple schedule dialog (in layer 04)

- Figma frame: [23809-37123](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=23809-37123)
- Tickets: [PHI-3959](../Rig%20Movement%20-%20M032/PHI-3959%20-%20Add%20Simple%20Schedule.md)
- PRD: [PRD Phantom Fase 2 Sprint 3 selanjutnya](https://docs.google.com/document/d/1dEUA3uMCSgKrKDDiFwh2dCS0N-ot_FbRfUp3nTGiI64/edit?tab=t.5umtgce2zye0)
- Checked: 2026-12-17. Each PRD quote was matched to the live Google Doc.
- Result: 1 Match, 3 Differs, 2 As is

## Full screen

![[Sprint5/img/04 - RIG Movement & Productivity - Ticket 032 & M029/Rig Movement - Ticket M032/07 - Project Overview - Workover.png|RM07 Simple schedule dialog (in layer 04)]]

## Slices

### RM07-01 Dialog header: Match

![[Sprint5/Rig Microslices/img/RM07-01 - Dialog header.png|Dialog header]]

- Figma text (OCR): `Add Project ABO`
- PRD ([PHI-3959](../Rig%20Movement%20-%20M032/PHI-3959%20-%20Add%20Simple%20Schedule.md)): "When: Setelah mengisi form create project, dan klik "Next""
- Verdict: **Match**. Dialog title "Add Project ABO".
- Figma node: [23809-37866](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=23809-37866). Box in frame: x 318, y 318, 1128×144.

### RM07-02 Table header: As is

![[Sprint5/Rig Microslices/img/RM07-02 - Table header.png|Table header]]

- Figma text (OCR): `Breakdown · Task Desc · Start Date · End Date · Predecessor · Cost (S) · Percentage (%)`
- PRD ([PHI-3959](../Rig%20Movement%20-%20M032/PHI-3959%20-%20Add%20Simple%20Schedule.md)): "Sistem menampilkan form simple schedule dengan behavior As is"
- Verdict: **As is**. Breakdown, Task Desc, Start Date, End Date, Predecessor, Cost ($), Percentage (%). No Depth column (layer 22 has one).
- Figma node: [23809-37878](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=23809-37878). Box in frame: x 334, y 470, 1096×45.

### RM07-03 Rows: parent task and first task: Differs

![[Sprint5/Rig Microslices/img/RM07-03 - Rows: parent task and first task.png|Rows: parent task and first task]]

- Figma text (OCR): `1 · Pengeboran Sumur MU... 01/03/2026 · Mobilisasi rig · 01/03/2026 # · 10/05/2026 · 20/03/2026 • · Auto (FS) · $450 · $ · 150 · 0% · 100 · %`
- PRD ([PHI-3959](../Rig%20Movement%20-%20M032/PHI-3959%20-%20Add%20Simple%20Schedule.md)): "#Mobilisasi Rig: Gantt Chart menggunakan tanggal ini sebagai awal rentang bar pekerjaan"
- Verdict: **Differs**. "Mobilisasi rig" is a normal editable task, not a predefined # task.
- Figma node: [23809-37878](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=23809-37878). Box in frame: x 334, y 507, 1096×104.

### RM07-04 Rows: tasks: Differs

![[Sprint5/Rig Microslices/img/RM07-04 - Rows: tasks.png|Rows: tasks]]

- Figma text (OCR): `E · 2 · 3 · Perforasi · #Perizinan · 22/03/2026 B · 10/05/2026 · dd/mm/yyyy B · dd/mm/yyyy • · 1 · $ · 300 · 50 · Auto (FS) · $ · %`
- PRD: no line for this part (PHI-3959).
- Verdict: **Differs**. Predefined "#Perizinan". Not in the PRD list.
- Figma node: [23809-37878](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=23809-37878). Box in frame: x 334, y 603, 1096×164.

### RM07-05 Rows: tasks (end): Differs

![[Sprint5/Rig Microslices/img/RM07-05 - Rows: tasks (end).png|Rows: tasks (end)]]

- Figma text (OCR): `4 · 5 · 6 · # Land Acquistion · #Site preparation · # On Stream · dd/mm/yyyy · dd/mm/yyyy B · dd/mm/yyyyB · dd/mm/yyyy · E · dd/mm/yyyy б · dd/mm/yyyy B · Auto (FS) · Auto (FS) · Auto (FS) · $ · $ · $ · 0 · 0 · % · %`
- PRD ([PHI-3959](../Rig%20Movement%20-%20M032/PHI-3959%20-%20Add%20Simple%20Schedule.md)): "#OnStream: Gantt Chart menggunakan tanggal ini sebagai akhir rentang bar pekerjaan."
- Verdict: **Differs**. "# On Stream" is present. "# Land Acquistion" and "# Site preparation" are extra. No "# Mobilisasi Rig". This frame is not the PRD design link. Use layer 22 (L22).
- Figma node: [23809-37878](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=23809-37878). Box in frame: x 334, y 759, 1096×204.

### RM07-06 Footer and buttons: As is

![[Sprint5/Rig Microslices/img/RM07-06 - Footer and buttons.png|Footer and buttons]]

- Figma text (OCR): `Add Task · Back · Submit`
- PRD: no line for this part (PHI-3959).
- Verdict: **As is**. Add Task, Back, Submit.
- Figma node: [23809-38137](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=23809-38137). Box in frame: x 334, y 955, 1096×92.

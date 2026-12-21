# L22 Simple schedule Rig Movement (layer 22)

- Figma frame: [24437-250964](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=24437-250964)
- Tickets: [PHI-3959](../Rig%20Movement%20-%20M032/PHI-3959%20-%20Add%20Simple%20Schedule.md)
- PRD: [PRD Phantom Fase 2 Sprint 3 selanjutnya](https://docs.google.com/document/d/1dEUA3uMCSgKrKDDiFwh2dCS0N-ot_FbRfUp3nTGiI64/edit?tab=t.5umtgce2zye0)
- Checked: 2026-12-17. Each PRD quote was matched to the live Google Doc.
- Result: 2 Match, 1 Differs, 2 As is

## Full screen

![[Sprint5/img/22 - Simple Schedule RIG MOVEMENT, COMPRESSOR, PUMP, GENERATOR MAINTENANCE/01 - Simple schedule Rig Movement.png|L22 Simple schedule Rig Movement (layer 22)]]

## Slices

### L22-01 Dialog header: Match

![[Sprint5/Rig Microslices/img/L22-01 - Dialog header.png|Dialog header]]

- Figma text (OCR): `•nтаr nraiart niimnar · Add Project ABO`
- PRD ([PHI-3959](../Rig%20Movement%20-%20M032/PHI-3959%20-%20Add%20Simple%20Schedule.md)): "When: Setelah mengisi form create project, dan klik "Next""
- Verdict: **Match**. Title "Add Project ABO". The Add Project form is behind it.
- Figma node: [24452-138763](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=24452-138763). Box in frame: x 254, y 377, 1256×144.

### L22-02 Table header: Differs

![[Sprint5/Rig Microslices/img/L22-02 - Table header.png|Table header]]

- Figma text (OCR): `Breakdown · Task Desc · Start Date · End Date · Predecessor · Cost (S) · Percentage (%) · Depth`
- PRD ([PHI-3959](../Rig%20Movement%20-%20M032/PHI-3959%20-%20Add%20Simple%20Schedule.md)): "Sistem menampilkan form simple schedule dengan behavior As is"
- Verdict: **Differs**. A "Depth" column (m) is new. The PRD does not mention it. The PRD 3961 "Given" needs daily depth, so this may be its source. Confirm.
- Figma node: [24452-138776](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=24452-138776). Box in frame: x 270, y 529, 1224×45.

### L22-03 Rows: parent task and first task: As is

![[Sprint5/Rig Microslices/img/L22-03 - Rows: parent task and first task.png|Rows: parent task and first task]]

- Figma text (OCR): `1 · Pengeboran Sumur M... · Mobilisasi rig · dd/mm/yyyy · dd/mm/yyyy B · dd/mm/yyyy · 20/03/2026 • · Auto (FS) · $O · $ · 0 · 0% · % · 0m`
- PRD: no line for this part (PHI-3959).
- Verdict: **As is**. Parent task 0 and the editable task "Mobilisasi rig".
- Figma node: [24452-138776](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=24452-138776). Box in frame: x 270, y 566, 1224×104.

### L22-04 Rows: tasks: Match

![[Sprint5/Rig Microslices/img/L22-04 - Rows: tasks.png|Rows: tasks]]

- Figma text (OCR): `2 · 3 · 4 · Perforasi · # Mobilisasi Rig · # On Stream · dd/mm/yyyy · dd/mm/yyyy · dd/mm/yyyy · 10/05/2026 · dd/mm/yyyyB · dd/mm/yyyy # · 1 · Auto (FS) · Auto (FS) · $ · $ · $ · 0 · 0`
- PRD ([PHI-3959](../Rig%20Movement%20-%20M032/PHI-3959%20-%20Add%20Simple%20Schedule.md)): "#Mobilisasi Rig: Gantt Chart menggunakan tanggal ini sebagai awal rentang bar pekerjaan; #OnStream: Gantt Chart menggunakan tanggal ini sebagai akhir rentang bar pekerjaan."
- Verdict: **Match**. Predefined "# Mobilisasi Rig" and "# On Stream". An editable "Mobilisasi rig" row is also there, so there are 2 rows with this name.
- Figma node: [24452-138776](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=24452-138776). Box in frame: x 270, y 662, 1224×225.

### L22-05 Footer and buttons: As is

![[Sprint5/Rig Microslices/img/L22-05 - Footer and buttons.png|Footer and buttons]]

- Figma text (OCR): `Add Task · Back · Submit`
- PRD: no line for this part (PHI-3959).
- Verdict: **As is**. Add Task, Back, Submit.
- Figma node: [24452-138967](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=24452-138967). Box in frame: x 270, y 895, 1224×92.

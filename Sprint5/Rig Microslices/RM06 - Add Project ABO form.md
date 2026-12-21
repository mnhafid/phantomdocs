# RM06 Add Project ABO form

- Figma frame: [23809-36382](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=23809-36382)
- Tickets: [PHI-3958](../Rig%20Movement%20-%20M032/PHI-3958%20-%20Add%20Project.md)
- PRD: [PRD Phantom Fase 2 Sprint 3 selanjutnya](https://docs.google.com/document/d/1dEUA3uMCSgKrKDDiFwh2dCS0N-ot_FbRfUp3nTGiI64/edit?tab=t.5umtgce2zye0)
- Checked: 2026-12-17. Each PRD quote was matched to the live Google Doc.
- Result: 10 Match, 3 Differs

## Full screen

![[Sprint5/img/04 - RIG Movement & Productivity - Ticket 032 & M029/Rig Movement - Ticket M032/06 - Project Overview - Workover.png|RM06 Add Project ABO form]]

## Slices

### RM06-01 Modal header: Match

![[Sprint5/Rig Microslices/img/RM06-01 - Modal header.png|Modal header]]

- Figma text (OCR): `Add Project ABO · Fill in the project details to create a new project.`
- PRD ([PHI-3958](../Rig%20Movement%20-%20M032/PHI-3958%20-%20Add%20Project.md)): "Project Type prefilled ABO (Disable)"
- Verdict: **Match**. Title "Add Project ABO". The PRD "When" line says "ABI NBD". This conflicts with ABO.
- Figma node: [24304-288581](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=24304-288581). Box in frame: x 262, y 44, 1240×134.

### RM06-02 Main details: description, number, FID: Match

![[Sprint5/Rig Microslices/img/RM06-02 - Main details: description, number, FID.png|Main details: description, number, FID]]

- Figma text (OCR): `B · Main Project Details · Project Description * · Input Project Description`
- PRD ([PHI-3958](../Rig%20Movement%20-%20M032/PHI-3958%20-%20Add%20Project.md)): "Project Description (Required) As is; Project Number (Required) As is; FID (Required) As is"
- Verdict: **Match**. All 3 have a red asterisk.
- Figma node: [24304-288594](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=24304-288594). Box in frame: x 262, y 194, 1240×218.

### RM06-03 Main details: type, category, sub category: Match

![[Sprint5/Rig Microslices/img/RM06-03 - Main details: type, category, sub category.png|Main details: type, category, sub category]]

- Figma text (OCR): `Project Number * · Enter project number · Project Type * · Category * · FID* · Enter FID · Sub Category *`
- PRD ([PHI-3958](../Rig%20Movement%20-%20M032/PHI-3958%20-%20Add%20Project.md)): "Project Type prefilled ABO (Disable); Category (Required), Behavior list WLI: Well service; Sub Category (Required), ketika pilih Category Fasprod."
- Verdict: **Match**. ABO is grey (disabled). Category and Sub Category are required. Sub Category is always shown, not only for Fasprod.
- Figma node: [24304-288611](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=24304-288611). Box in frame: x 262, y 406, 1240×80.

### RM06-04 Main details: rig name, well name: Differs

![[Sprint5/Rig Microslices/img/RM06-04 - Main details: rig name, well name.png|Main details: rig name, well name]]

- Figma text (OCR): `Project Type * · ABO · Rig Name* · Select Rig Name · Category* · Select Category · Well Name* · Select Well · ^ · Sub Category * · Select Sub Category · ^`
- PRD ([PHI-3958](../Rig%20Movement%20-%20M032/PHI-3958%20-%20Add%20Project.md)): "Rig name (Required) As is; Well Name (Required) As is; Rig Movement condition:"
- Verdict: **Differs**. Rig Name and Well Name are present. There is no "Rig Movement condition" field. The PRD leaves it empty.
- Figma node: [24304-288627](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=24304-288627). Box in frame: x 262, y 482, 1240×80.

### RM06-05 Project Interdependency: Match

![[Sprint5/Rig Microslices/img/RM06-05 - Project Interdependency.png|Project Interdependency]]

- Figma text (OCR): `Project Interdependency · Predecessor · Department · Select Departement · V · Add Predecessor · Sucessor · Department · Select Departement · Add Sucessor · Project Name · Select Project · Project Name · Select Project · V · Dependency Types · Select Project · Dependency Types · Select Project · V · `
- PRD ([PHI-3958](../Rig%20Movement%20-%20M032/PHI-3958%20-%20Add%20Project.md)): "Project Interdependency: default opsional jika Departement di isi akan menjadi required"
- Verdict: **Match**. Department, Project Name, Dependency Types, Lead / Lag Period, Time 0 days, delete icon, Add buttons. Copy errors: "Sucessor", "Select Departement", and the Dependency Types placeholder says "Select Project".
- Figma node: [24304-288638](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=24304-288638). Box in frame: x 262, y 580, 1240×462.

### RM06-06 Project Location: Differs

![[Sprint5/Rig Microslices/img/RM06-06 - Project Location.png|Project Location]]

- Figma text (OCR): `Project Location · Field * · Southern · Area * · Mutiara · Plant* · Select Plant`
- PRD ([PHI-3958](../Rig%20Movement%20-%20M032/PHI-3958%20-%20Add%20Project.md)): "Field: Required, Disabled, Prefilled berdasarkan Generator yang dipilih; Area: Required, Disabled, Prefilled berdasarkan Generator yang dipilih; Plant: Required, List: MCP, BCP, SBK-M"
- Verdict: **Differs**. Field "Southern" and Area "Mutiara" are disabled and prefilled. The PRD source is "Generator" (copy error): prefill from which rig or well? Plant is a required dropdown. Its list is not visible.
- Figma node: [24304-288702](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=24304-288702). Box in frame: x 262, y 1050, 1240×150.

### RM06-07 Schedule: Match

![[Sprint5/Rig Microslices/img/RM06-07 - Schedule.png|Schedule]]

- Figma text (OCR): `Schedule · Start Date * · Select start date · End Date* · Select end date`
- PRD ([PHI-3958](../Rig%20Movement%20-%20M032/PHI-3958%20-%20Add%20Project.md)): "Schedule: Start date As is; End date As is"
- Verdict: **Match**.
- Figma node: [24304-288723](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=24304-288723). Box in frame: x 262, y 1208, 1240×150.

### RM06-08 Project Classification: Match

![[Sprint5/Rig Microslices/img/RM06-08 - Project Classification.png|Project Classification]]

- Figma text (OCR): `Project Classification · WBS* · Input WBS · RK* · Select RK · ^ · RK Type* · Select RK Type · Estimation Cost * · Enter estimation cost`
- PRD ([PHI-3958](../Rig%20Movement%20-%20M032/PHI-3958%20-%20Add%20Project.md)): "Project Classification; WBS Required As-is; RK Required As-is; RK Type Required As-is; Estimation Cost Required Input number Prefix USD Akan dipakai untuk breakdown Simple Schedule"
- Verdict: **Match**. Estimation Cost has a "$" prefix.
- Figma node: [24304-288739](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=24304-288739). Box in frame: x 262, y 1366, 1240×226.

### RM06-09 Production Impact: Match

![[Sprint5/Rig Microslices/img/RM06-09 - Production Impact.png|Production Impact]]

- Figma text (OCR): `~ Production Impact * · Production Gain & Loss Avoidance · LPO Impact · Enter Volume · Enter Volume · MMSCF · MMSCF · Enter Volume · Enter Volume · BBLS · BBLS`
- PRD ([PHI-3958](../Rig%20Movement%20-%20M032/PHI-3958%20-%20Add%20Project.md)): "Production Impact (Required): Production Gain & Loss Avoidance As is; LPO Impact As is"
- Verdict: **Match**. 2 rows, each with MMSCF and BBLS volume.
- Figma node: [24304-288766](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=24304-288766). Box in frame: x 262, y 1600, 1240×178.

### RM06-10 Approval Flow and Rebaseline Approval Flow: Differs

![[Sprint5/Rig Microslices/img/RM06-10 - Approval Flow and Rebaseline Approval Flow.png|Approval Flow and Rebaseline Approval Flow]]

- Figma text (OCR): `Approval Flow · • Search the title of approval flow then choose the desired title and the progress approval information will appear · Select Rebaseline Approval Flow · Rebaseline Approval Flow · • Search the title of approval flow then choose the desired title and the progress approval information w`
- PRD ([PHI-3958](../Rig%20Movement%20-%20M032/PHI-3958%20-%20Add%20Project.md)): "Approval Flow As is; Rebaseline Approval Flow As is"
- Verdict: **Differs**. The Approval Flow dropdown placeholder says "Select Rebaseline Approval Flow". Copy error.
- Figma node: [24304-288786](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=24304-288786). Box in frame: x 262, y 1786, 1240×348.

### RM06-11 Remarks: Match

![[Sprint5/Rig Microslices/img/RM06-11 - Remarks.png|Remarks]]

- Figma text (OCR): `Remarks · Enter remarks (optional)`
- PRD ([PHI-3958](../Rig%20Movement%20-%20M032/PHI-3958%20-%20Add%20Project.md)): "Remarks As is"
- Verdict: **Match**. Optional.
- Figma node: [24304-288804](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=24304-288804). Box in frame: x 262, y 2142, 1240×166.

### RM06-12 Project PIC: Match

![[Sprint5/Rig Microslices/img/RM06-12 - Project PIC.png|Project PIC]]

- Figma text (OCR): `Project PIC * · Select / search PIC`
- PRD ([PHI-3958](../Rig%20Movement%20-%20M032/PHI-3958%20-%20Add%20Project.md)): "Project PIC Required As is"
- Verdict: **Match**.
- Figma node: [24304-288810](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=24304-288810). Box in frame: x 262, y 2316, 1240×126.

### RM06-13 Footer buttons: Match

![[Sprint5/Rig Microslices/img/RM06-13 - Footer buttons.png|Footer buttons]]

- Figma text (OCR): `Back · Next`
- PRD ([PHI-3958](../Rig%20Movement%20-%20M032/PHI-3958%20-%20Add%20Project.md)): "Action Button: Back As is; Next As is"
- Verdict: **Match**. Next is disabled until the form is valid.
- Figma node: [24304-288817](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=24304-288817). Box in frame: x 262, y 2458, 1240×48.

# Rig Movement (M032)

Tickets for the Rig Movement tab: Well Program → PHSS / PEP → Rig Movement. One file for each Jira ticket.

Checked: 2026-12-16 against Jira, Figma and the PRD Google Doc.

- Jira epic: [PHI-3911 FIELD](https://digiitphi.atlassian.net/browse/PHI-3911). All tickets are To Do, with no assignee and no description.
- PRD: [PRD Phantom Fase 2 Sprint 3 selanjutnya, Rig Movement tab](https://docs.google.com/document/d/1dEUA3uMCSgKrKDDiFwh2dCS0N-ot_FbRfUp3nTGiI64/edit?tab=t.5umtgce2zye0)
- Figma: [Rig Movement ( Ticket M032 )](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=23817-47481). Screens: [04 - RIG Movement & Productivity](../04%20-%20RIG%20Movement%20%26%20Productivity%20-%20Ticket%20032%20%26%20M029.md)
- MoM: [00 - MoM Kick-off Sprint 5](../00%20-%20MoM%20Kick-off%20Sprint%205.md), section "M003, M032, M029"

## Figma overview

All screens of the section, with the flow arrows as drawn in Figma. [Open in Figma](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=23817-47481)

![[Sprint5/img/04 - RIG Movement & Productivity - Ticket 032 & M029/Rig Movement - Ticket M032/00 - Overview.png|Rig Movement - Ticket M032 overview]]

Each ticket file has a "Figma focus" crop of the part it builds, then the full frames.

For a slice-by-slice check of each screen against the PRD, see [Rig Microslices](../Rig%20Microslices/README.md).

All Rig Movement endpoints, with the change log for the FE: [Rig Movement - Screens and Endpoints](Rig%20Movement%20-%20Screens%20and%20Endpoints.md).

## Tickets

| Ticket | Title | Figma | Main open point |
|---|---|---|---|
| [PHI-3953](PHI-3953%20-%20Metrics%20Cards.md) | Metrics Cards | RM 01 | Counts rigs vs "Total projects"; status sum does not add up |
| [PHI-3954](PHI-3954%20-%20Gantt%20Chart%20(with%20Hover%20interaction).md) | Gantt Chart (with Hover interaction) | RM 01–05 | Bar start task; From/To in hover has no source |
| [PHI-3955](PHI-3955%20-%20Search%20by%20Project%20Number%20or%20Description.md) | Search by Project Number/Description | RM 01 | PRD design link opens Pump Strategy |
| [PHI-3956](PHI-3956%20-%20Filter%20by%20Year.md) | Filter by Year | RM 01 | PRD allows 2 years; Figma shows 1 |
| [PHI-3957](PHI-3957%20-%20Export.md) | Export | RM 01 | Columns not defined; scope TBC |
| [PHI-3958](PHI-3958%20-%20Add%20Project.md) | Add Project | RM 06 | Copied from Generator Strategy; ABO vs ABI BD; "Rig Movement condition" empty |
| [PHI-3959](PHI-3959%20-%20Add%20Simple%20Schedule.md) | Add Simple Schedule | RM 07, layer 22 | #MobilisasiRig vs "Mobilisasi rig" vs "moving" |
| [PHI-3960](PHI-3960%20-%20Project%20Details.md) | Project Details | RM 08, layer 21 | LPO Impact Yes/No vs numbers |

## Questions for the PO (all tickets)

1. Which project type does a rig movement project use: ABO or ABI BD?
2. Which simple schedule task starts the Gantt bar: predefined #MobilisasiRig, the editable "Mobilisasi rig" row, or a "moving" sub-task?
3. Do we add From / To fields to Add Project? The Gantt hover needs them.
4. Can the PRD sections that were copied from Generator Strategy be fixed (titles of 3956–3959, location, persona, Field/Area prefill, Plant list, search example)?

## Not in this folder

- PHI-3922 [Side bar menu]: see [07 - Pengelompokan Compressor](../07%20-%20Pengelompokan%20Compressor.md) and [25 - Navigation](../25%20-%20Navigation%20and%20other%20loose%20frames.md).
- PHI-3967 [Permission] Field User: see [00 - New Departments](../00%20-%20New%20Departments.md) and the MoM section on Field tenants.

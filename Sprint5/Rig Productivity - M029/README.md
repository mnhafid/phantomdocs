# Rig Productivity (M029)

Tickets for the Rig Productivity tab: Well Program → PHSS / PEP → Rig Productivity. One file for each Jira ticket.

Checked: 2026-12-16 against Jira, Figma and the PRD Google Doc.

- Jira epic: [PHI-3911 FIELD](https://digiitphi.atlassian.net/browse/PHI-3911). All tickets are To Do, with no assignee and no description.
- PRD: [PRD Phantom Fase 2 Sprint 3 selanjutnya, Rig Productivity tab](https://docs.google.com/document/d/1dEUA3uMCSgKrKDDiFwh2dCS0N-ot_FbRfUp3nTGiI64/edit?tab=t.dvnm0rvr1tq)
- Figma: [Rig Productivity ( Ticket M029 )](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=23809-31665). Screens: [04 - RIG Movement & Productivity](../04%20-%20RIG%20Movement%20%26%20Productivity%20-%20Ticket%20032%20%26%20M029.md)
- MoM: [00 - MoM Kick-off Sprint 5](../00%20-%20MoM%20Kick-off%20Sprint%205.md), section "M003, M032, M029"

Build from RP 01 and RP 06. RP 02 to RP 04 (the screens behind the modals) are an older layout with no Field/Area filter. RP 05 has Field and Area plus an extra "Entitas" filter that the PRD does not have.

## Figma overview

All screens of the section, with the flow arrows as drawn in Figma. [Open in Figma](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=23809-31665)

![[Sprint5/img/04 - RIG Movement & Productivity - Ticket 032 & M029/Rig Productivity - Ticket M029/00 - Overview.png|Rig Productivity - Ticket M029 overview]]

Each ticket file has a "Figma focus" crop of the part it builds, then the full frames.

For a slice-by-slice check of each screen against the PRD, see [Rig Microslices](../Rig%20Microslices/README.md).

## Tickets

All Rig Productivity endpoints, with the change log for the FE: [Rig Productivity - Screens and Endpoints](Rig%20Productivity%20-%20Screens%20and%20Endpoints.md).

Each ticket file ends with an "Endpoints (request and response)" section: the API calls of that screen part, with a curl, the response and the errors.

| Ticket | Title | Figma | Main open point |
|---|---|---|---|
| [PHI-3961](PHI-3961%20-%20Filter%20Data%20(Date%2C%20Field%2C%20Area).md) | Filter Data (Date, Field, Area) | RP 01, RP 05 | "Entitas" filter in RP 05 not in PRD; Field → Area cascade; daily depth input does not exist yet |
| [PHI-3962](PHI-3962%20-%20Summary%20Card%20(Productivity%2C%20Average%2C%20Total).md) | Summary card (Productivity, Average, Total) | RP 01 | 1D/1W value; which rigs count in the average |
| [PHI-3963](PHI-3963%20-%20Filter%20Data%20(HP%2C%20All%2C%20Own%2C%20Rental).md) | Filter Data (HP, All, Own, Rental) | RP 01 | HP is not defined |
| [PHI-3964](PHI-3964%20-%20Chart%20(Hover%20interaction%20and%20Active%20Filter).md) | Chart (Hover interaction & Active Filter) | RP 01, RP 06 | Two toggles vs one rule; cost has no source |
| [PHI-3965](PHI-3965%20-%20Rig%20List.md) | Rig List | RP 01 | Cost column "Take out" |
| [PHI-3966](PHI-3966%20-%20Details%20Rig%20and%20Input%20NPT.md) | Details Rig & Input NPT | RP 02–04 | Cost field (MoM) missing; Category values only in a comment |

## Questions for the PO (all tickets)

1. What does HP mean, and what are its values?
2. Does cost stay or go? It affects the chart toggle (3964), the Rig List column (3965), the Wells tab and the NPT form (3966). If it stays, what is the source?
3. Which rigs count in the averages: all rigs, or only rigs with production > 0?
4. Where does daily depth come from? The MoM says WLI daily progress must include depth.

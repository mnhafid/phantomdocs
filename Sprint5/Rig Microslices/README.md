# Rig Microslices

Every Figma screen that relates to rigs, cut into small slices. Each slice is checked against the PRD.

Checked: 2026-12-17.

## Scope

- Layer 04 "RIG Movement & Productivity": RM 01 to RM 08 and RP 01 to RP 06 (14 frames). The Well Program frame in layer 04 is out of scope (M003, no rig content).
- Layer 21 "Multi Predecessor & Succesor in Project Detail": 2 frames (L21a, L21b). The PRD for PHI-3960 links to this layer.
- Layer 22 "Simple Schedule RIG MOVEMENT...": the Rig Movement frame (L22). The PRD for PHI-3959 links to it. The Compressor, Pump and Generator frames are not rig screens.

## Method

1. Slice boxes come from the Figma node tree (get_metadata), not from guesses. Each slice is a 1x crop of the frame PNG with 4 px padding.
2. Text in each slice comes from on-device OCR (macOS Vision) at 2x. OCR can miss small text. Each slice was also checked by eye.
3. Each PRD quote was matched to the live Google Doc tabs (Rig Movement, Rig Productivity) on 2026-12-17. The match is case-sensitive and ignores spaces and punctuation. 132 of 132 quote segments match.

## Verdicts

- **Match**: the slice does what the PRD line says.
- **Differs**: the slice and the PRD do not agree, or the PRD line has an error. Read the note.
- **Not in PRD**: the slice shows something the PRD does not describe.
- **As is**: the PRD says "As is" or the part is an existing screen. No new rule to check.
- **Behavior**: the PRD rule is behavior that a static design cannot show.

## Screens

| Screen | Slices | Match | Differs | Not in PRD | As is | Behavior |
|---|---|---|---|---|---|---|
| [RM01 Rig Movement overview (Gantt, year 2026)](RM01%20-%20Rig%20Movement%20overview%20%28Gantt%2C%20year%202026%29.md) | 22 | 14 | 5 | 2 | 0 | 1 |
| [RM02 Year picker open](RM02%20-%20Year%20picker%20open.md) | 1 | 1 | 0 | 0 | 0 | 0 |
| [RM03 Gantt hover (2026 - 2027)](RM03%20-%20Gantt%20hover%20%282026%20-%202027%29.md) | 5 | 4 | 1 | 0 | 0 | 0 |
| [RM04 Gantt 2 years, more lanes per rig](RM04%20-%20Gantt%202%20years%2C%20more%20lanes%20per%20rig.md) | 3 | 1 | 2 | 0 | 0 | 0 |
| [RM05 Gantt 2 years, scrolled](RM05%20-%20Gantt%202%20years%2C%20scrolled.md) | 2 | 2 | 0 | 0 | 0 | 0 |
| [RM06 Add Project ABO form](RM06%20-%20Add%20Project%20ABO%20form.md) | 13 | 10 | 3 | 0 | 0 | 0 |
| [RM07 Simple schedule dialog (in layer 04)](RM07%20-%20Simple%20schedule%20dialog%20%28in%20layer%2004%29.md) | 6 | 1 | 3 | 0 | 2 | 0 |
| [RM08 Project Details](RM08%20-%20Project%20Details.md) | 17 | 7 | 2 | 0 | 8 | 0 |
| [L21a Project Details, multi predecessor (layer 21)](L21a%20-%20Project%20Details%2C%20multi%20predecessor%20%28layer%2021%29.md) | 3 | 1 | 1 | 1 | 0 | 0 |
| [L21b Project Details, multi predecessor hover (layer 21)](L21b%20-%20Project%20Details%2C%20multi%20predecessor%20hover%20%28layer%2021%29.md) | 1 | 1 | 0 | 0 | 0 | 0 |
| [L22 Simple schedule Rig Movement (layer 22)](L22%20-%20Simple%20schedule%20Rig%20Movement%20%28layer%2022%29.md) | 5 | 2 | 1 | 0 | 2 | 0 |
| [RP01 Rig Productivity (depth per active day)](RP01%20-%20Rig%20Productivity%20%28depth%20per%20active%20day%29.md) | 15 | 13 | 2 | 0 | 0 | 0 |
| [RP02 Detail Rig, tab Wells](RP02%20-%20Detail%20Rig%2C%20tab%20Wells.md) | 5 | 5 | 0 | 0 | 0 | 0 |
| [RP03 Detail Rig, tab NPT Entries](RP03%20-%20Detail%20Rig%2C%20tab%20NPT%20Entries.md) | 4 | 3 | 1 | 0 | 0 | 0 |
| [RP04 Input NPT form](RP04%20-%20Input%20NPT%20form.md) | 6 | 5 | 1 | 0 | 0 | 0 |
| [RP05 Rig Productivity with Entitas filter and hover](RP05%20-%20Rig%20Productivity%20with%20Entitas%20filter%20and%20hover.md) | 4 | 2 | 1 | 1 | 0 | 0 |
| [RP06 Rig Productivity (cost per day, hover)](RP06%20-%20Rig%20Productivity%20%28cost%20per%20day%2C%20hover%29.md) | 3 | 1 | 2 | 0 | 0 | 0 |
| **Total** | **115** | **73** | **25** | **4** | **12** | **1** |

## Differs, by ticket

### [PHI-3953](../Rig%20Movement%20-%20M032/PHI-3953%20-%20Metrics%20Cards.md) [Rig Movement] - Metrics Cards

- [RM01-04](RM01%20-%20Rig%20Movement%20overview%20%28Gantt%2C%20year%202026%29.md) KPI Total projects: Label is "Total projects", not "Total Wells". The PRD counts rigs. The sample adds up: 1 + 8 + 15 + 24 = 48. The legend has a "Not Started" status, but there is no card for it and it is not in the PRD sum.
- [RM01-09](RM01%20-%20Rig%20Movement%20overview%20%28Gantt%2C%20year%202026%29.md) KPI Potential Gain: The card shows 2 numbers (412,80 and 1,06) with no unit. The PRD gives one sum. "Potential Rig" has no definition.
- [RM01-10](RM01%20-%20Rig%20Movement%20overview%20%28Gantt%2C%20year%202026%29.md) KPI Opportunity Cost: The card shows 2 numbers (21.480,7 and 5,93) with no unit or currency.

### [PHI-3954](../Rig%20Movement%20-%20M032/PHI-3954%20-%20Gantt%20Chart%20%28with%20Hover%20interaction%29.md) [Rig Movement] - Gantt Chart (with Hover interaction)

- [RM01-18](RM01%20-%20Rig%20Movement%20overview%20%28Gantt%2C%20year%202026%29.md) Rig name column: Rig names are shown. "ELANG - 2" has 3 separate rows. RM 04 puts one rig in one row with more lanes. No area is shown for rigless projects.
- [RM03-02](RM03%20-%20Gantt%20hover%20%282026%20-%202027%29.md) Gantt header, month and year: The filter is 2026 - 2027, but the header shows only 2026 (Jan to Dec). RM 04 shows both years. TODAY is in May here and in Nov in RM 01.
- [RM04-02](RM04%20-%20Gantt%202%20years%2C%20more%20lanes%20per%20rig.md) Rig column, rows with more lanes: Rows are taller when a rig has more lanes. The PRD rule says "generator" (copied from Generator Strategy). Read it as "rig".
- [RM04-03](RM04%20-%20Gantt%202%20years%2C%20more%20lanes%20per%20rig.md) Lanes and bars: Lower lanes show small chips ("WLI Z9", "Drilling Z9", "BDK-005", "Proje..."). These are not "Move to" cards. The PRD does not describe them.

### [PHI-3958](../Rig%20Movement%20-%20M032/PHI-3958%20-%20Add%20Project.md) [Rig Movement] - Add Project

- [RM01-15](RM01%20-%20Rig%20Movement%20overview%20%28Gantt%2C%20year%202026%29.md) Add Project button: The button opens "Add Project ABO" (RM 06) directly. The PRD says the user goes to Project Monitoring first and picks "PHSS/PEP ABI NBD".
- [RM06-04](RM06%20-%20Add%20Project%20ABO%20form.md) Main details: rig name, well name: Rig Name and Well Name are present. There is no "Rig Movement condition" field. The PRD leaves it empty.
- [RM06-06](RM06%20-%20Add%20Project%20ABO%20form.md) Project Location: Field "Southern" and Area "Mutiara" are disabled and prefilled. The PRD source is "Generator" (copy error): prefill from which rig or well? Plant is a required dropdown. Its list is not visible.
- [RM06-10](RM06%20-%20Add%20Project%20ABO%20form.md) Approval Flow and Rebaseline Approval Flow: The Approval Flow dropdown placeholder says "Select Rebaseline Approval Flow". Copy error.

### [PHI-3959](../Rig%20Movement%20-%20M032/PHI-3959%20-%20Add%20Simple%20Schedule.md) [Rig Movement] - Add Simple Schedule

- [RM07-03](RM07%20-%20Simple%20schedule%20dialog%20%28in%20layer%2004%29.md) Rows: parent task and first task: "Mobilisasi rig" is a normal editable task, not a predefined # task.
- [RM07-04](RM07%20-%20Simple%20schedule%20dialog%20%28in%20layer%2004%29.md) Rows: tasks: Predefined "#Perizinan". Not in the PRD list.
- [RM07-05](RM07%20-%20Simple%20schedule%20dialog%20%28in%20layer%2004%29.md) Rows: tasks (end): "# On Stream" is present. "# Land Acquistion" and "# Site preparation" are extra. No "# Mobilisasi Rig". This frame is not the PRD design link. Use layer 22 (L22).
- [L22-02](L22%20-%20Simple%20schedule%20Rig%20Movement%20%28layer%2022%29.md) Table header: A "Depth" column (m) is new. The PRD does not mention it. The PRD 3961 "Given" needs daily depth, so this may be its source. Confirm.

### [PHI-3960](../Rig%20Movement%20-%20M032/PHI-3960%20-%20Project%20Details.md) [Rig Movement] - Project Details

- [RM08-09](RM08%20-%20Project%20Details.md) Info right: rows 5-8: The label is "LPO Potential", not "LPO Impact". All 4 values are "-", so the $ format and the Yes / No value are not shown.
- [RM08-10](RM08%20-%20Project%20Details.md) Info right: rows 9-12: Status "In Progress". Predecessor and Successor show one "Project XXX" with no ellipsis. Layer 21 (L21a-03) has the PRD version.
- [L21a-02](L21a%20-%20Project%20Details%2C%20multi%20predecessor%20%28layer%2021%29.md) Info right: rows 5-8: Same as RM08-09: label "LPO Potential", values "-".

### [PHI-3961](../Rig%20Productivity%20-%20M029/PHI-3961%20-%20Filter%20Data%20%28Date%2C%20Field%2C%20Area%29.md) [Rig Productivity] - Filter Data (Date, Field, Area)

- [RP05-02](RP05%20-%20Rig%20Productivity%20with%20Entitas%20filter%20and%20hover.md) Entitas, Field and Area filters: An extra "Entitas" dropdown is before Field and Area. The PRD and Jira do not have it.

### [PHI-3964](../Rig%20Productivity%20-%20M029/PHI-3964%20-%20Chart%20%28Hover%20interaction%20and%20Active%20Filter%29.md) [Rig Productivity] - Chart (Hover interaction & Active Filter)

- [RP01-09](RP01%20-%20Rig%20Productivity%20%28depth%20per%20active%20day%29.md) Chart title and toggles: Figma has 2 toggles: Per active day / Total, and Depth (m) / Cost (USD). The PRD has 1 rule: per active day = depth, total = cost.
- [RP06-01](RP06%20-%20Rig%20Productivity%20%28cost%20per%20day%2C%20hover%29.md) Chart title and toggles (cost): Total and Depth (m) are both selected, but the chart shows cost. The title still says "Depth per active day, per rig vs average".
- [RP06-02](RP06%20-%20Rig%20Productivity%20%28cost%20per%20day%2C%20hover%29.md) Chart body (cost): The y axis is in $ ($0 to $40K). Bar labels mix "$22.9K / day" and metres ("3.000 m"). The average line says "Average 2.498 m".

### [PHI-3965](../Rig%20Productivity%20-%20M029/PHI-3965%20-%20Rig%20List.md) [Rig Productivity] - Rig List

- [RP01-12](RP01%20-%20Rig%20Productivity%20%28depth%20per%20active%20day%29.md) Rig List search and button: Placeholder is "Search data". It does not say Rig Name or Current Well. The button is "Input Data". The PRD names only "Input NPT" (inside the detail modal).

### [PHI-3966](../Rig%20Productivity%20-%20M029/PHI-3966%20-%20Details%20Rig%20and%20Input%20NPT.md) [Rig Productivity] - Details Rig & Input NPT

- [RP03-04](RP03%20-%20Detail%20Rig%2C%20tab%20NPT%20Entries.md) NPT table rows: Category values are "Category 3" and "Category 4". The real list is only in a Figma comment.
- [RP04-01](RP04%20-%20Input%20NPT%20form.md) Modal header: The modal title is "Input NPT", not "Input Rig".

## Not in PRD

- [RM01-03](RM01%20-%20Rig%20Movement%20overview%20%28Gantt%2C%20year%202026%29.md) Section title: Title "Project Monitoring Overview". The PRD gives no title.
- [RM01-12](RM01%20-%20Rig%20Movement%20overview%20%28Gantt%2C%20year%202026%29.md) Two icon buttons: 2 icon buttons (mail and collapse) next to the search. The PRD does not name them.
- [L21a-01](L21a%20-%20Project%20Details%2C%20multi%20predecessor%20%28layer%2021%29.md) Summary chart: The summary panel has a Gantt Chart tab (Level 1 phase, Level 2 task). RM 08 shows the S-Curve tab. The PRD does not mention it.
- [RP05-04](RP05%20-%20Rig%20Productivity%20with%20Entitas%20filter%20and%20hover.md) Chart footnote: Footnote: "Sample data. Depth source: OpenWells. Cost source: Project Management." The PRD gives no data source. Confirm the sources.

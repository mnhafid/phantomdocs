# Rig Movement and Rig Productivity: important differences

Figma compared with the PRD, slice by slice. Checked: 2026-12-17 against the live Google Doc. All slices and full notes are in [Rig Microslices](Rig%20Microslices/README.md).

Result over 115 slices: 73 Match, 25 Differs, 12 As is, 4 Not in PRD, 1 Behavior.

The items below are the ones that change what we build. They are in 3 groups:

- **A. PO decision**: the PRD and Figma disagree, or the PRD has no rule. We cannot build it correctly until the PO decides.
- **B. Design fix**: the PRD is clear and Figma is wrong or incomplete. The designer must fix Figma, or we follow the PRD.
- **C. Copy fix**: text errors only.

## A. PO decision (blocks build)

| # | Ticket | Slice | Difference | Build default until the PO decides |
|---|---|---|---|---|
| A1 | PHI-3953 | [RM01-04](Rig%20Microslices/RM01%20-%20Rig%20Movement%20overview%20%28Gantt%2C%20year%202026%29.md) | Card label is "Total projects". The PRD says "Total Wells" and counts unique rigs. The "Not Started" status has no card and is not in the PRD cross-check sum. | Count projects. Show "Total projects". Report Not Started as its own count in the API. |
| A2 | PHI-3953 | [RM01-09, RM01-10](Rig%20Microslices/RM01%20-%20Rig%20Movement%20overview%20%28Gantt%2C%20year%202026%29.md) | Potential Gain and Opportunity Cost each show 2 numbers with no unit. The PRD gives 1 sum, and "Potential Rig" has no definition. | Return 2 sums with units (MMSCF, BBLS) from the project production impact fields. |
| A3 | PHI-3958 | [RM01-15](Rig%20Microslices/RM01%20-%20Rig%20Movement%20overview%20%28Gantt%2C%20year%202026%29.md), [RM06-01](Rig%20Microslices/RM06%20-%20Add%20Project%20ABO%20form.md) | Add Project opens "Add Project ABO" directly. The PRD says the user goes to Project Monitoring and picks "PHSS/PEP ABI NBD". ABO and ABI NBD conflict. | Use the existing create-project flow. The project type comes from the form. |
| A4 | PHI-3959 | [RM07-03 to RM07-05](Rig%20Microslices/RM07%20-%20Simple%20schedule%20dialog%20%28in%20layer%2004%29.md), [L22-04](Rig%20Microslices/L22%20-%20Simple%20schedule%20Rig%20Movement%20%28layer%2022%29.md) | RM 07 has no "#Mobilisasi Rig" and adds #Perizinan, #Land Acquistion and #Site preparation. Layer 22 (the PRD design link) has "# Mobilisasi Rig" and "# On Stream". | Follow layer 22: predefined "#Mobilisasi Rig" and "#OnStream". The Gantt bar runs from the start of #Mobilisasi Rig to the end of #OnStream. |
| A5 | PHI-3959 | [L22-02](Rig%20Microslices/L22%20-%20Simple%20schedule%20Rig%20Movement%20%28layer%2022%29.md) | Layer 22 adds a "Depth" column (m) to the simple schedule. The PRD does not mention it. Rig Productivity needs depth (PRD 3961 "Given"). | Store depth per task as optional. It is the depth source for Rig Productivity until OpenWells is connected. |
| A6 | PHI-3964 | [RP01-09](Rig%20Microslices/RP01%20-%20Rig%20Productivity%20%28depth%20per%20active%20day%29.md), [RP06-01](Rig%20Microslices/RP06%20-%20Rig%20Productivity%20%28cost%20per%20day%2C%20hover%29.md) | Figma has 2 toggles (Per active day / Total, and Depth / Cost). The PRD has 1 rule: per active day = depth, total = cost. | API accepts `basis` and `metric` separately, so both readings work. |
| A7 | PHI-3961 | [RP05-02](Rig%20Microslices/RP05%20-%20Rig%20Productivity%20with%20Entitas%20filter%20and%20hover.md) | RP 05 has an "Entitas" filter. The PRD and Jira do not. | Do not build Entitas. Field and Area only. |
| A8 | PHI-3965, PHI-3966 | [RP01-12](Rig%20Microslices/RP01%20-%20Rig%20Productivity%20%28depth%20per%20active%20day%29.md), [RP04-01](Rig%20Microslices/RP04%20-%20Input%20NPT%20form.md) | The rig list button says "Input Data". The PRD modal is "Input Rig", but Figma calls it "Input NPT". The MoM asks for a Cost field in the NPT form. Figma has none. | One Input NPT endpoint. Add an optional cost field. |
| A9 | PHI-3963 | [RP01-07](Rig%20Microslices/RP01%20-%20Rig%20Productivity%20%28depth%20per%20active%20day%29.md) | HP filter: HP has no definition. **Resolved 2026-12-21:** the PRD now says HP = rig capacity, ranges All, 0 - 499, 500 - 999, 1000 - 1999, 2000 >. | Range filter `capacity_min` / `capacity_max` on master_rigs capacity (unit HP). |
| A10 | PHI-3964, PHI-3965 | [RP05-04](Rig%20Microslices/RP05%20-%20Rig%20Productivity%20with%20Entitas%20filter%20and%20hover.md) | The footnote names the sources: depth from OpenWells, cost from Project Management. The PRD names no source. | Depth from the simple schedule (A5). Cost from project actual cost. |

## B. Design fix (PRD is clear)

| # | Ticket | Slice | Difference |
|---|---|---|---|
| B1 | PHI-3964 | [RP06-02](Rig%20Microslices/RP06%20-%20Rig%20Productivity%20%28cost%20per%20day%2C%20hover%29.md) | Cost chart: the y axis is in $, but the bar labels and the average line are in metres ("3.000 m", "Average 2.498 m"). The title still says "Depth per active day". |
| B2 | PHI-3960 | [RM08-09](Rig%20Microslices/RM08%20-%20Project%20Details.md), [L21a-02](Rig%20Microslices/L21a%20-%20Project%20Details%2C%20multi%20predecessor%20%28layer%2021%29.md) | The label is "LPO Potential". The PRD says "LPO Impact" with a Yes / No value. Estimation Cost and Production Impact show "-", so the $ format is not visible. |
| B3 | PHI-3960 | [RM08-10](Rig%20Microslices/RM08%20-%20Project%20Details.md) | RM 08 shows a single "Project XXX" for Predecessor and Successor. Layer 21 has the PRD version (list with ellipsis, hover list). Build from layer 21. Only the Predecessor hover is drawn. |
| B4 | PHI-3954 | [RM01-18](Rig%20Microslices/RM01%20-%20Rig%20Movement%20overview%20%28Gantt%2C%20year%202026%29.md), [RM04-02](Rig%20Microslices/RM04%20-%20Gantt%202%20years%2C%20more%20lanes%20per%20rig.md) | RM 01 repeats "ELANG - 2" in 3 rows. RM 04 uses one row per rig with more lanes. Build one row per rig. |
| B5 | PHI-3954, PHI-3956 | [RM03-02](Rig%20Microslices/RM03%20-%20Gantt%20hover%20%282026%20-%202027%29.md) | Filter 2026 - 2027, but the RM 03 header shows only 2026. RM 04 shows both years. Build from RM 04. |
| B6 | PHI-3954 | [RM04-03](Rig%20Microslices/RM04%20-%20Gantt%202%20years%2C%20more%20lanes%20per%20rig.md) | Small chips ("WLI Z9", "Drilling Z9") in the lower lanes. The PRD describes only "Move to" cards. |
| B7 | PHI-3954 | [RM03-05](Rig%20Microslices/RM03%20-%20Gantt%20hover%20%282026%20-%202027%29.md) | The hover shows From and To. Add Project (RM 06) has no From / To field. The data has no source. |
| B8 | PHI-3958 | [RM06-04](Rig%20Microslices/RM06%20-%20Add%20Project%20ABO%20form.md) | No "Rig Movement condition" field. The PRD lists it with an empty value. |

## C. Copy fix

- Add Project: "Sucessor" → "Successor". "Select Departement" → "Select Department". The Dependency Types placeholder says "Select Project". The Approval Flow placeholder says "Select Rebaseline Approval Flow".
- Gantt legend: "Project Interpedency" → "Project Interdependency".
- Input NPT: the Cause placeholder says "Placeholder".
- PRD copy errors (from Generator Strategy): location, persona, "generator" in the Gantt rule, Field / Area "berdasarkan Generator", search example "g2700". See [Rig Movement - M032](Rig%20Movement%20-%20M032/README.md).

## Correction to our ticket files

On 2026-12-17 the live PRD check found 16 lines in 6 ticket files that were not verbatim (case, wording, a dropped doubled word). They are now corrected: PHI-3954, PHI-3955, PHI-3956, PHI-3958, PHI-3960, PHI-3962.

# PHI-3958 [Rig Movement] - Add Project

- Jira: [PHI-3958](https://digiitphi.atlassian.net/browse/PHI-3958) · Story · To Do · no assignee · no description (as of 2026-12-16)
- Epic: [PHI-3911 FIELD](https://digiitphi.atlassian.net/browse/PHI-3911)
- PRD: [PRD Phantom Fase 2 Sprint 3 selanjutnya](https://docs.google.com/document/d/1dEUA3uMCSgKrKDDiFwh2dCS0N-ot_FbRfUp3nTGiI64/edit?tab=t.5umtgce2zye0), section "Generator Strategy] - Add Project"
- Figma: [RM 06 Add Project ABO](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=23809-36382)
- Checked: 2026-12-16 (Jira, Figma, PRD Google Doc).

## Figma focus

**RM 06 Add Project ABO modal** · [Figma](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=24304-288579)

![[Sprint5/Rig Movement - M032/img/PHI-3958 - Add Project ABO form.png|RM 06 Add Project ABO modal]]

## Screens (full frames)

**RM 06 Add Project ABO**

![[Sprint5/img/04 - RIG Movement & Productivity - Ticket 032 & M029/Rig Movement - Ticket M032/06 - Project Overview - Workover.png|RM 06 Add Project ABO]]

## PRD acceptance criteria

> Copied from the Google Doc on 2026-12-16. The text is in the original language (Bahasa Indonesia).

Location (as written): Asset Management → PHSS / PEP → Maintenance Planning → Generator Management → Generator Strategy

User story: As a Planner OSF dan RAM, I want to membuat sebuah project generator maintenance memilih unit, komponen, pelaksana dan hubungan antar proyek, so that dapat membuat project maintenance terdaftar pada generator yang benar.

- When: Berada di Generator Strategy, klik "Add Project". Then: Sistem akan pindah ke dashboard project monitoring dan user memilih sesuai kebutuhan.
- When: User memilih PHSS/PEP ABI NBD. Then: Sistem menampilkan form create project dengan beberapa section:
- Main Project Details
  - Project Description (Required) As is; Project Number (Required) As is; FID (Required) As is
  - Project Type prefilled ABO (Disable)
  - Category (Required), Behavior list WLI: Well service
  - Sub Category (Required), ketika pilih Category Fasprod. Behavior list WLI: Sub category pada well service
  - Rig name (Required) As is; Well Name (Required) As is
  - Rig Movement condition: (empty)
- Project Interdependency: default opsional jika Departement di isi akan menjadi required
  - Predecessor / Successor: Department As is; Project Name sesuai department, bisa search project number or project name; Dependency Types FS, SS, FF, SF; Lead/Lag opsional, jika dipilih wajib isi Time; Time bilangan bulat dalam hari, nilai awal 0
  - Action button: Delete: hapus baris Predecessor atau Successor; Add Predecessor atau Successor, menambah baris baru Predecessor atau Successor
- Project Location
  - Field: Required, Disabled, Prefilled berdasarkan Generator yang dipilih
  - Area: Required, Disabled, Prefilled berdasarkan Generator yang dipilih
  - Plant: Required, List: MCP, BCP, SBK-M
- Schedule: Start date As is; End date As is
- Project Classification: WBS, RK, RK Type (Required, As-is); Estimation Cost (Required, input number, prefix USD, dipakai untuk breakdown Simple Schedule)
- Production Impact (Required): Production Gain & Loss Avoidance As is; LPO Impact As is
- Approval Flow As is; Rebaseline Approval Flow As is; Remarks As is; Project PIC Required As is
- Action Button: Back As is; Next As is

## Figma comments

| Who | Date | Screen | Comment |
|---|---|---|---|
| ardi.satia | 2026-12-11 | RM 06 | karena Well service, maka masuk ke ABO |
| ardi.satia | 2026-12-11 | RM 06 | Predecessor |
| Muhammad Tristan | 2026-12-15 | RM 06 | Pembeda move to dengan form sebelumnya? |
| Iva Innaya | 2026-12-14 | RM 03 | nambah field from to di add project? |

## Gaps and open questions

1. Most of this PRD section was copied from Generator Strategy: the title, the location, the persona (Planner OSF dan RAM), the user story, and Field/Area "prefilled berdasarkan Generator yang dipilih". A rig project has no generator to pick.
2. The Plant list (MCP, BCP, SBK-M) is a compressor plant list. Confirm the plant list for a well service project.
3. "Rig Movement condition:" is empty. This is the main rig-specific rule of the form.
4. Project type conflict: the PRD says "user memilih PHSS/PEP ABI NBD" and then "Project Type prefilled ABO". Figma RM 06 title is "Add Project ABO". RM 07 and RM 08 show "ABI BD". Ardi's comment says Well service goes to ABO.
5. The entry point is not clear. The MoM says Add Project on the Rig Movement tab goes to ABO with rig and well predefined. The PRD says the system moves to the Project Monitoring dashboard first.
6. No From/To field exists (Iva's comment). The Gantt hover in PHI-3954 needs From and To. Tristan asks what makes this form different from the current Add Project form.
7. "Sub Category (Required), ketika pilih Category Fasprod" conflicts with "Category: Well service".

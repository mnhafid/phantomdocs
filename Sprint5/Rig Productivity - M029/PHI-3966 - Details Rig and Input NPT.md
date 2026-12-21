# PHI-3966 [Rig Productivity] - Details Rig & Input NPT

- Jira: [PHI-3966](https://digiitphi.atlassian.net/browse/PHI-3966) · Story · To Do · no assignee · no description (as of 2026-12-16)
- Epic: [PHI-3911 FIELD](https://digiitphi.atlassian.net/browse/PHI-3911)
- PRD: [PRD Phantom Fase 2 Sprint 3 selanjutnya](https://docs.google.com/document/d/1dEUA3uMCSgKrKDDiFwh2dCS0N-ot_FbRfUp3nTGiI64/edit?tab=t.dvnm0rvr1tq), section "[Rig Productivity] - Details Rig & Input NPT"
- Figma: [RP 02 Detail Rig Productivity](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=23809-32981), [RP 03 Detail Rig Productivity (NPT Entries)](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=23809-33574), [RP 04 Input NPT](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=23809-34062)
- Checked: 2026-12-16 (Jira, Figma, PRD Google Doc).

## Figma focus

**RP 02 rig detail, Wells tab** · [Figma](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=23809-33408)

![[Sprint5/Rig Productivity - M029/img/PHI-3966 - Detail Wells tab.png|RP 02 rig detail, Wells tab]]

**RP 03 rig detail, NPT Entries tab** · [Figma](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=23809-34001)

![[Sprint5/Rig Productivity - M029/img/PHI-3966 - Detail NPT Entries tab.png|RP 03 rig detail, NPT Entries tab]]

**RP 04 Input NPT modal** · [Figma](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=23809-34489)

![[Sprint5/Rig Productivity - M029/img/PHI-3966 - Input NPT form.png|RP 04 Input NPT modal]]

## Screens (full frames)

**RP 02 Detail Rig Productivity**

![[Sprint5/img/04 - RIG Movement & Productivity - Ticket 032 & M029/Rig Productivity - Ticket M029/02 - Detail Rig Productifity.png|RP 02 Detail Rig Productivity]]

**RP 03 Detail Rig Productivity (NPT Entries)**

![[Sprint5/img/04 - RIG Movement & Productivity - Ticket 032 & M029/Rig Productivity - Ticket M029/03 - Detail Rig Productifity.png|RP 03 Detail Rig Productivity (NPT Entries)]]

**RP 04 Input NPT**

![[Sprint5/img/04 - RIG Movement & Productivity - Ticket 032 & M029/Rig Productivity - Ticket M029/04 - Input NPT.png|RP 04 Input NPT]]

## PRD acceptance criteria

> Copied from the Google Doc on 2026-12-16. The text is in the original language (Bahasa Indonesia).

Location: Well Program → PHSS / PEP → Rig Productivity

User story: As a user PO atau WLI, saya ingin mencari rig dan memeriksa sumur yang sedang dilayani beserta capaian periode tersebut.

- When: User detail pada action button rig list
- Then: Sistem menampilkan pop-up modal:
  - Nama Rig
  - Summary card: Productivity (Wells/month), Wells completed, Avg day per completed well, NPT
  - Tab Wells: Well name, Start date, End date, Days (Actual), NPT (Days), Cost
  - Tab NPT Entries: Date, Well name, Category, Duration (Hours), Cause, Remarks
- When: User klik button "Input NPT"
- Then: Sistem menampilkan pop up modal "Input Rig":
  - Rig: list dropdown rig
  - Well: list dropdown well
  - Category: list dropdown category
  - Cause: input text
  - Date: select date
  - Duration: desimal dalam hours
  - Remarks: input text
  - Action button: Cancel, Submit

## Figma comments

| Who | Date | Screen | Comment |
|---|---|---|---|
| ardi.satia | 2026-12-11 | RP 04 (Category) | Category 1 (Ok) / Category 2 / Category 3 / Category 4 (Severe) |

## Gaps and open questions

1. The modal title is "Input Rig" in the PRD and "Input NPT" in Figma RP 04. Use "Input NPT".
2. The PRD and Figma have no cost field. The MoM says Input NPT has cost (free text). Decide.
3. The Category values exist only in Ardi's Figma comment (Category 1 Ok to Category 4 Severe). Add them to the PRD and pick the store (custom_configurations LOV or an enum).
4. Required fields are not marked. Remarks is optional in Figma ("Add a note (optional)"). Assume the others are required.
5. The Well dropdown: any well, or only wells this rig worked on? When opened from a rig's Details, the Rig field should be prefilled.
6. Edit and delete of an NPT entry are not in the PRD or Figma.
7. The Wells tab has a Cost column. Same open point as cost in PHI-3964 / PHI-3965.

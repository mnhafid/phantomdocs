# PHI-3954 [Rig Movement] - Gantt Chart (with Hover interaction)

- Jira: [PHI-3954](https://digiitphi.atlassian.net/browse/PHI-3954) · Story · To Do · no assignee · no description (as of 2026-12-16)
- Epic: [PHI-3911 FIELD](https://digiitphi.atlassian.net/browse/PHI-3911)
- PRD: [PRD Phantom Fase 2 Sprint 3 selanjutnya](https://docs.google.com/document/d/1dEUA3uMCSgKrKDDiFwh2dCS0N-ot_FbRfUp3nTGiI64/edit?tab=t.5umtgce2zye0), section "[Rig Movement] - Gantt Chart (with Hover interaction)"
- Figma: [RM 01 Project Overview - Workover](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=23809-34792), [RM 02 Project Overview - Workover](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=23809-35191), [RM 03 Project Overview - Workover (hover)](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=23809-38900), [RM 04 Project Overview - Workover](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=23809-38148), [RM 05 Project Overview - Workover (horizontal scroll)](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=23809-35643)
- Checked: 2026-12-16 (Jira, Figma, PRD Google Doc).

## Figma focus

**RM 01 Gantt** · [Figma](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=23809-34924)

![[Sprint5/Rig Movement - M032/img/PHI-3954 - Gantt.png|RM 01 Gantt]]

**RM 03 Gantt with hover** · [Figma](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=23809-39030)

![[Sprint5/Rig Movement - M032/img/PHI-3954 - Gantt hover.png|RM 03 Gantt with hover]]

## Screens (full frames)

**RM 01 Project Overview - Workover**

![[Sprint5/img/04 - RIG Movement & Productivity - Ticket 032 & M029/Rig Movement - Ticket M032/01 - Project Overview - Workover.png|RM 01 Project Overview - Workover]]

**RM 02 Project Overview - Workover**

![[Sprint5/img/04 - RIG Movement & Productivity - Ticket 032 & M029/Rig Movement - Ticket M032/02 - Project Overview - Workover.png|RM 02 Project Overview - Workover]]

**RM 03 Project Overview - Workover (hover)**

![[Sprint5/img/04 - RIG Movement & Productivity - Ticket 032 & M029/Rig Movement - Ticket M032/03 - Project Overview - Workover.png|RM 03 Project Overview - Workover (hover)]]

**RM 04 Project Overview - Workover**

![[Sprint5/img/04 - RIG Movement & Productivity - Ticket 032 & M029/Rig Movement - Ticket M032/04 - Project Overview - Workover.png|RM 04 Project Overview - Workover]]

**RM 05 Project Overview - Workover (horizontal scroll)**

![[Sprint5/img/04 - RIG Movement & Productivity - Ticket 032 & M029/Rig Movement - Ticket M032/05 - Project Overview - Workover.png|RM 05 Project Overview - Workover (horizontal scroll)]]

## PRD acceptance criteria

> Copied from the Google Doc on 2026-12-16. The text is in the original language (Bahasa Indonesia).

Location: Well Program → PHSS / PEP → Rig Movement

User story: As a Pengguna Fields, I want to menelusuri waktu maintenance, unit cadangan dan ketergantungan proyek pada generator, so that dapat melihat progres dalam bentuk gantt chart dengan menampilkan detail ketika di hover.

- Given: Menampilkan data progress rig movement dalam bentuk gantt chart
- When: Berada di well program, tab "Rig Movement"
- Then: Kriteria data yang ditampilkan:
  - Project dengan kategori Well service
  - Yang memiliki simple schedule, dengan predefined #MobilisasiRig. TBC Dev?
- Struktur gantt chart:
  - Pada vertical axis, terdapat informasi Rig name. Pada (PHSS) karna project rigless expected ditampilkan area
  - Pada horizontal axis, terdapat informasi bulan. Dan tahun sesuai filter yang dipilih
  - Tiap item merepresentasikan 1 project rig movement
  - Lebar tiap project berdasarkan #MobilisasiRig dan #OnStream
  - Untuk dua Project dengan generator yang sama, Project yang tanggal mulai barnya lebih awal ditempatkan di paling atas.
  - Line indicator: garis merah melintang, mempresentasikan hari saat ini (Today)
- Struktur card pada gantt chart: Move to (Rig name); Status Project. Jika project selesai menampilkan "Complete" saja. Jika project project on going atau not started, menampilkan actual status dan percentage progress
- Pewarnaan: Warna card = status
- Hover:
  - Menyorot card terkait dan meredupkan card lain
  - Jika ada card dengan unit yang dependensi sama berdasarkan relasi proyek. Akan memunculkan line penghubung card terkait. Unit sama menampilkan garis tebal
  - Menampilkan detail project movement pada card yang dipilih. Struktur: Rig name, From, To, Area, Plan status, Revision, Planned By, Status, Progress, Start, End, Predecessor, Successor, Action button View detail

## Figma comments

| Who | Date | Screen | Comment |
|---|---|---|---|
| Iva Innaya | 2026-12-14 | RM section | project simple schedule start date: #MobilisasiRig, end date : #onstream |
| Iva Innaya | 2026-12-14 | RM 03 | nambah field from to di add project? |

## Gaps and open questions

1. The user story and the ordering rule were copied from Generator Strategy ("pada generator", "generator yang sama"). For rigs, the rule is probably: same rig row, earlier start on top.
2. The bar runs from #MobilisasiRig to #OnStream. The PRD still marks #MobilisasiRig as "TBC Dev?". See PHI-3959: Figma RM 07 has "Mobilisasi rig" as a normal row, not a predefined # task. The MoM says the move time comes from a "moving" sub-task.
3. The card title is "Move to (Rig name)". Figma shows "Move to BDK-209", which is a well or area code, not a rig.
4. The hover shows From and To. Add Project has no From/To field (Iva's comment on RM 03). Decide the source: the previous project of the same rig, or a new field.
5. No source is given for Plan status, Revision and Planned By.
6. PHSS rigless projects show the area on the vertical axis. The PRD does not say how the row is named or sorted.
7. Only Well service projects appear. Decide if other categories with a rig (Workover in RM 08) also appear.

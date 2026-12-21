# MoM Kick-off Sprint 5 Phantom (10-11 Des 2026)

> Source: Google Doc "Recap MOM PHI (Phantom)", tab "MoM Kick-off Sprint 5" ([link](https://docs.google.com/document/d/10YzIw_-i5oXEiTSLueDq5k4sYMgk4HY94ybpZrgHWSo/edit?tab=t.5r2eghteeswf)).
> Copied: 2026-12-14. The text is in the original language (Bahasa Indonesia).
> The Google Doc has 16 images. They are not copied here. Each "Figma:" caption links to the Sprint 5 note that has the screenshots.

Dec 14, 2026 · @Digi IT Ocean

## **Informasi rapat**

Kick-off (KOM) Sprint 5 membahas requirement modul Field dan enhancement Asset Management, Well Program, WO dan Message. Sprint 5 dijadwalkan mulai 15 Desember 2026.

| Sesi | Tanggal | Topik utama |
| :-: | :-: | :-: |
| 1A | Kamis, 10 Des 2026 | Scope Sprint 5, M028 notifikasi sumur, mapping tenant Field (Retina), sidebar Asset Management, M035 Compressor Strategy |
| 1B | Kamis, 10 Des 2026 | Lanjutan M035: sub-kategori project, standby, executed by, progress, LPO |
| 1A | Jumat, 11 Des 2026 | Executed by, standby equipment, M125 project interdependency |
| 1B | Jumat, 11 Des 2026 | M046 pump & generator, M003/M029/M032 well program & rig, M027/M030/M054, M033/M050, M037/M049 |
| 1C | Jumat, 11 Des 2026 | M048 message, M034 blow well/cyclic well, M031, reuse modul Field, aturan schedule, timeline |

**Peserta:**

  - PHI: Mas Ardi, Mba Atina, Mas Nanda, Mas Hamzah, Mas Rafly
  - Tim Ocean (developer): Mba Naya, Mas Tristan, Mas Tiar, Mas Dany, dkk.

Catatan: nama diambil dari transkrip otomatis, jadi ejaan bisa keliru. Obrolan di luar topik

Referensi desain: [Figma PHI - Latest Design, halaman Field Sprint 5](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=23781-14588). Screenshot di dokumen ini diambil pada 14 Des 2026 dan bisa berbeda dari versi Figma terbaru.

## **Ringkasan**

Sprint 5 membuka modul Field (PEP Sanga-Sanga, Sangata, Tanjung dan PHSS) dengan reuse sebagian besar modul zona yang sudah ada. Ada 26 group tiket yang masuk Sprint 5 dan selesai di-KOM-kan per 11 Desember; daftarnya ada di bagian berikut.

  - **Modul baru/besar:** Compressor/Pump/Generator Strategy (Gantt terintegrasi), Project Interdependency, Well Program + Rig Movement + Rig Productivity, Message.
  - **Perubahan lintas modul:** sidebar Asset Management dibalik (working area dulu), sub-kategori project baru (Compressor/Pump/Generator Maintenance), tag schedule #normal shutdown dan #onstream.
  - **Risiko:** fitur Message butuh assessment infrastruktur dengan ICT; tim Ocean belum dapat VPN, sehingga deploy 17-18 Des belum pernah dites di environment ICT.

## **Daftar tiket Sprint 5**

Sumber: sheet "KOM Sprint 5" di file requirement Phase 2 (Alignment R2 KOM). Semua 26 tiket bertipe Include.

| ID | Item | Status KOM | PIC | Catatan |
| :-: | :-: | :-: | :-: | :-: |
| M001 | LPO & Analisa Sumur Mati | Done | Rafly | Modul LPO muncul di tenant Field PHSS & PEP |
| M003 | Program Sumuran PE (Well Program) | Done | Hamzah |   |
| M026 | Executive Summary Produksi Field | Done | Rafly | Production report muncul di tenant Field PHSS & PEP |
| M027 | PO Field: Produksi Sumur & Well Test Report | Done | Rafly |   |
| M028 | Notifikasi Sumur Mati & Follow Up PE/RAM | Done with note | Nanda | Trigger facilities problem; potensi role management |
| M029 | Produktivitas Rig, NPT & Kategori 3/4 | Done | Nanda |   |
| M030 | Well Profile & Data Downhole/Stock | Done | Rafly |   |
| M031 | Realisasi & Progress Pekerjaan WS/WLI | Done | Hamzah | Relate M029: update parameter realisasi WLI mencatat performa sumur |
| M032 | Perencanaan Pergerakan Rig | Done | Nanda |   |
| M033 | Work Order & Disposisi WLI | Done | Hamzah |   |
| M034 | Action List Surveillance Engineer & Request WO | Done with note | Hamzah | Sesuai fitur WO; perlu flow di Figma |
| M035 | RAM: Rotating Maintenance (PM, TOH, GOH) | Done | Nanda |   |
| M036 | Monitoring Ongoing Project & Pemeliharaan RAM | Done | Nanda | Relate M035 |
| M037 | RAM: Road & Civil Maintenance | Done with note | Hamzah | Kurang flow create project dan modul RAM (PEP) / FM (PHSS) |
| M038 | RAM: Static Maintenance & Job Ticket Shutdown Sumur | Done | Hamzah |   |
| M039 | RAM: Hoist, E&I & Unplanned Maintenance | Done | Hamzah |   |
| M041 | Create Blanket Contract & PO Material | Done | Rafly | Reuse Contract Mgmt, OE, RKS, Tender, Vendor Mgmt di Field |
| M043 | Approval SPK & Work Order RAM | Done | Rafly |   |
| M046 | RAM: Running Hours Genset & Unplanned Maintenance | Done | Rafly | Pump & Generator Management |
| M047 | LPO: Plan, Notifikasi & Realisasi per Kategori | Done with note | Nanda | Reuse modul LPO; plan vs actual LPO harus ditampilkan |
| M049 | Work Order: Pembuatan, Review, Approval & Disposisi | Done with note | Hamzah | Kurang flow create project dan modul RAM (PEP) / FM (PHSS) |
| M050 | Plan Shutdown Request & Approval | Done | Hamzah | Berlaku untuk action plan dan WO; upgrade setelah Sprint 5 |
| M053 | Approval FM, SPK & Contract/Vendor Monitoring | Done | Rafly | Reuse Contract Mgmt, OE, RKS, Tender, Vendor Mgmt di Field |
| M054 | PE: Akses Well Profile & Data Sumur | Done | Rafly |   |
| M126 | Communication & Message Tools | Done | Hamzah | Abaikan redundansi dialog; Ocean buat assessment teknologi dan dampak sistem |
| M127 | Project Interdependency Successor & Predecessor | Done | Hamzah |   |

## **Pembahasan per item**

### **Modul Field: tenant dan mapping user (Retina)**

  - PEP Sanga-Sanga Field sejajar dengan PNP dan SSDP, karena Field Manager-nya setara Senior Manager. PEP Tanjung, Sangata dan PHSS berada di bawah PNP.
  - Sub-departemen PEP field: PE, PO, RAM, WOS (plus Operation Planning). PHSS: Facility Maintenance dan PE.
  - Mapping dari Retina: field di bawah PNP pakai **department** (mis. "Sangata Field") dan **section** (mis. "Sangata Petroleum Engineer"). Sanga-Sanga tidak punya department, jadi pakai **subdivision** "Sanga Sanga Field" dan section (Sanga Sanga PE/PO/RAM/OP).
  - Di dalam satu field tidak ada segregasi akses: PE, PO dan RAM melihat halaman yang sama.
  - Tenant baru didaftarkan di database Phantom dengan role permission matrix sendiri. RAM mirip Project/OSF versi lapangan, PE mirip SSDP. Menu: project, kontrak, SPK, well surveillance, NWD.
  - Detail mapping perlu sesi lanjutan dengan ICT.

### **M028: Notifikasi sumur mati dan follow-up PE/RAM**

  - Notifikasi diambil dari logic well surveillance yang sudah ada, lalu ditampilkan di modul Field (PE dan RAM) untuk Sanga-Sanga, Sangata, Tanjung dan PHSS.
  - Tiga jenis: downhole problem, facilities problem, submergence drop.
  - Penerima: semua user di field terkait, bukan hanya PIC well.
  - **Submergence drop:** deviasi harian (hari ini dikurangi kemarin) lebih dari 30 m dalam rentang kurang dari 7 hari. Bukan nilai akumulasi.
  - **Downhole problem:** flow RTLS = 0 dan ada sudden decrease RTHP dan FLP < 30 psi.
  - **Facilities problem:** logic masih TBC di Notion ID 212.
  - CTA: buka detail sumur atau langsung **create WO**. Notifikasi existing (saat ini hanya ke detail well) juga disesuaikan agar bisa ke create WO.
  - Ardi PHI mengatakan, ketika notifikasi diklik, maka notifikasi dapat mengarahkan pengguna ke Well Detail atau Work Order (Untuk Downhole problem, Submergence, atau Facilities Problem)

*Figma: alur notifikasi Inactive Well Detected di Well Surveillance (Field).*

→ Screenshot: [01 - Sumur Mati - Ticket MO28](01%20-%20Sumur%20Mati%20-%20Ticket%20MO28.md)

### **Sidebar Asset Management**

  - Struktur dibalik untuk **semua tenant**: working area dulu (PHSS / PEP), lalu Maintenance Planning, IMS, Asset List.
  - Maintenance Planning berisi Compressor, Pump dan Generator Management. Masing-masing punya **Monitoring** dan **Strategy**.
  - Compressor Monitoring = gabungan unit monitoring dan schematic lama. Di pump/generator menjadi tab Unit (detail) dan Network (schematic).

*Figma: sidebar Asset Management sebelum dan sesudah pengelompokan; unit dan schematic digabung ke Compressor Monitoring.*

→ Screenshot: [07 - Pengelompokan Compressor](07%20-%20Pengelompokan%20Compressor.md)

### **M035 dan M036: Compressor Strategy (Gantt terintegrasi)**

**Tampilan dan data**

  - Konsep sama dengan integrated NWD: view 1 tahun atau 2 tahun berurutan (mis. 2025-2026, 2026-2027), search unit, card summary clickable sebagai filter (Total Unit, Maintenance Plan = not started, Ongoing, Delay, Completed).
  - Data dari project details OSF, RAM field dan Facility Maintenance PHSS (multi-door). Satu project = satu package.
  - Panjang bar: mulai dari task bertag #Normally shutdown, selesai di task bertag #On stream. Total durasi project tidak dipakai karena pengadaan bisa 2-3 tahun.
  - Toggle Plan vs Actual: plan pakai tanggal plan, actual pakai tanggal actual. **Default = Actual.** Bar plan berwarna netral.
  - Progress dari progress project level 1 (global). Progress material/execution per compressor dan engine **di-take out**, hanya ada di detail project.
  - Status (not started, on time, delay, complete, late start) ikut status project. Late start perlu ditambahkan di legend.
  - Filter ("zoom in/zoom out" = slicing data): maintenance category, plant, system, detail overhaul (package / compressor / engine), ownership (own / rental). Zoom in sampai level sequence pekerjaan direncanakan sekitar 2 sprint lagi.

**Kategori maintenance**

  - PM (Predictive Maintenance), TOH (Top Overhaul), GOH (General Overhaul), Corrective Maintenance, Replace Cooler, Retrofit (ganti ECU), dan Candle. Cases:
      
      - TOH =\> Turun mesin setengah
      - GOH =\> Turun mesin semua
      - PM =\> Maintenance rutin , seperti pembersihan perangkat atau ganti oli
      - Replace Cooler =\> Ganti cooler compressor
      - Corrective =\> Kejadian tidak terduga untuk perbaikan compressor
      - Retrofit =\> Penggantian khusus computer engineer compressor
  - Kategori ini adalah jenis kegiatan, bukan status kompresor. Status kompresor existing (running, standby, breakdown, maintenance, dll.) tetap.
  - Kombinasi kegiatan (mis. GOH + Retrofit): disepakati sementara tetap single select dengan opsi gabungan tambahan dan legend-nya.

**Warna**

  - Warna status bar: biru = complete, hijau = berjalan on time, oranye = delay, abu-abu = not started.
  - Warna unit yang sebelumnya acak diganti **berdasarkan tipe kompresor** (VLP / LP / MP / HP). Tidak ditampilkan di legend, tapi dicatat di dev note Figma.

**Standby equipment**

  - Standby Equipment tidak mandatory tapi dapat dipilih Multiple, dengan maksimum 7 Equipment dipilih.
      
      - Ardi PHI menawarkan solusi dengan menampilkan Standby Unit (Compressor Name) pada Hover Project Detail.
      - Ardi PHI mengkonfirmasi hanya perlu 1 Cart saja yang ditampilkan pada Progress Bar. Kemudian saat pengguna hover ke Progress Bar Standby Cart, lalu Hover menampilkan pilihan Compressor yang standby - up to 7 Equipment (Compressor)
      - Compressor Name dipilih (atau hover ke nama Compressor), lalu menampilkan hover pop-up tersebut dengan informasi RH, Reliability, dan Capacity.
  - Menandai unit yang mem-backup kompresor saat maintenance. Ditempel **di bawah** bar kompresor yang di-backup, panjangnya mengikuti bar tersebut, tanpa progress atau status complete.
  - Standby tanpa pasangan (idle) tidak ditampilkan.
  - Lebih dari 2 standby digabung jadi satu card. Saat hover tampil list: nama unit, capacity, running hour, reliability.
  - Garis koneksi antar unit/project muncul **saat hover** (bukan default) agar Gantt tidak terlalu ramai.

**Detail unit**

  - Tambah field ownership **Own / Rental** di add new compressor dan detail compressor, bisa di-update.
  - Hover card menampilkan ownership, executed by dan running hour.

**LPO**

  - LPO dihitung overall per project, tidak dipisah per compressor/engine. LPO per hari = total LPO project dibagi durasi.
  - Mengikuti tanggal actual (mati sampai onstream). Jika ada unit backup, tidak ada LPO.

**Tombol Add Project:** redirect ke halaman project monitoring terkait dan membuka modal add project.

*Figma: Compressor Strategy, termasuk filter, toggle plan/actual, popover detail package dan standby.*

→ Screenshot: [02 - Rotating Maintenance - M035, M036](02%20-%20Rotating%20Maintenance%20-%20M035%2C%20M036.md)

### **Perubahan form Create Project (OSF, RAM, Facility Maintenance)**

  - Kategori Fasprod mendapat **sub-kategori**: Fasprod, Compressor Maintenance, Pump Maintenance, dan Generator Maintenance. Data existing dianggap sub-kategori Fasprod.
  - Berlaku di **ABO dan AB NBD** untuk OSF, RAM (Sanga-Sanga, Sangata, Tanjung) dan Facility Maintenance PHSS. Tidak berlaku untuk AB BD.
  - Jika sub-kategori maintenance dipilih, muncul field:

  - Maintenance Category (GOH, TOH, PM, dll.)
  - Maintenance Type: package / compressor / engine (pump: package / pump / prime mover)
  - Package Name: dari database unit yang sudah terdaftar
  - Tag Number: terisi otomatis dari package; di-disable jika type = package
  - Standby Equipment: multi-select, hanya unit berstatus **Running** (bukan overhaul, PM, standby, breakdown)
  - Compressor Executed By dan Engine Executed By: pilih **In-house** atau vendor dari kontrak OSF dan kontrak field (RAM / FM PHSS). In-house wajib ada walau tidak terdaftar di kontrak.

  - Jika sub-kategori Fasprod: field maintenance **disabled** (tetap tampil untuk visibilitas).
  - Rig Name disabled untuk Fasprod; Well Name opsional. Rig Name tetap mandatory untuk NWD.
  - Simple schedule RAM/FM wajib punya tag #onstream dan #normal shutdown untuk sub-kategori maintenance.

*Figma: form Add Project dengan maintenance type package, compressor dan engine, executed by, standby equipment dan interdependency.*

→ Screenshot: [12 - Compressor Maintenance](12%20-%20Compressor%20Maintenance.md), [24 - Add Project - loose frames](24%20-%20Add%20Project%20-%20loose%20frames.md), [10 - Maintenance Type](10%20-%20Maintenance%20Type.md), [11 - Drop Down List](11%20-%20Drop%20Down%20List.md)

*Figma: simple schedule untuk rig movement dan compressor/pump/generator maintenance, dengan task* *#Normally Shutdown* *dan* *#On Stream**.*

→ Screenshot: [22 - Simple Schedule RIG MOVEMENT, COMPRESSOR, PUMP, GENERATOR MAINTENANCE](22%20-%20Simple%20Schedule%20RIG%20MOVEMENT%2C%20COMPRESSOR%2C%20PUMP%2C%20GENERATOR%20MAINTENANCE.md)

### **M127: Project interdependency**

  - Permintaan stakeholder (Pak Faris): agar keterlambatan satu project terlihat dampaknya ke project lain dan ke potensi LPO.
  - Input: Department, Project Name, Dependency Type (FS, SS, FF, SF), Lead/Lag (opsional, bilangan bulat, default 0). Predecessor dan successor bisa lebih dari satu.
  - Project Name: search berdasarkan project number atau description. Opsi tampil project number di atas, description di bawah.
  - Search Behavior: Mencari dari Project Description atau Project Number
  - Daftar project: semua project di department terpilih, lintas sub-kategori, status **In Progress dan Finish**.
  - Field lanjutan disabled sampai department dipilih. Setelah department dipilih, project name jadi required.
  - *Start Date* dan *End Date* yg diperbolehkan saat *Create New Project* harus di antara *End Date Predecessor Project* dan *Start Date Successor*.

*Tabel: Acceptable simulated scenario untuk Schedule*

  - **Project baru:** interdependency menjadi parameter. Validasi dijalankan saat input schedule, dengan acuan **plan**:

  - FS: #normal shutdown project harus setelah #onstream predecessor.
  - #onstream project harus sebelum #normal shutdown successor.
  - Lead/lag menggeser batas tersebut.

  - **Project existing:** interdependency ditambah dari project details. Tidak bisa disimpan jika schedule existing melanggar. Opsinya: sesuaikan lead/lag, atau rebaseline schedule dulu.
  - Ditampilkan sebagai garis penghubung di Gantt. Berlaku juga untuk Well Program dan rig.

*Figma: multi predecessor dan successor di Project Details; daftar project muncul saat hover.*

→ Screenshot: [21 - Multi Predecessor & Succesor in Project Detail](21%20-%20Multi%20Predecessor%20%26%20Succesor%20in%20Project%20Detail.md), [17 - New Well Development New Connector - Ticket M0127](17%20-%20New%20Well%20Development%20New%20Connector%20-%20Ticket%20M0127.md)

### **M046: Pump dan Generator Management**

  - Reuse compressor: dashboard, monitoring (Unit + Network), strategy, add new (single dan **bulk upload**).
  - Hierarki: Entity \> Field \> Area \> Plant \> Compressor / Well / Pump / Generator.
  - Pump package = pump + prime mover (electric motor, diesel engine, gas engine). Prefix tag P-XXX.
  - Generator package = generator + prime mover (turbine, diesel engine, gas engine).
  - Atribut: serial number, tag number, manufacture (brand), model, type. Brand diatur di data config.
  - System pump: transfer, injection, condensate, fire pump (4 opsi, tanpa leveling). Generator tanpa system.
  - Maintenance category disamakan dengan compressor untuk sementara.
  - Satuan pump: barrel/day. Data capacity, flow, reliability, running hour diinput manual (belum terhubung IoT/RTWS).
  - Ownership, executed by dan standby sama dengan compressor. Standby pump maksimum 3 unit.

*Figma: Pump Strategy, dengan konsep yang sama seperti Compressor Strategy.*

→ Screenshot: [20 - Ticket M046](20%20-%20Ticket%20M046.md)

*Figma: Data Config, Material Overhaul Pump Manufacture (tab Pump dan Prime Mover Manufacture).*

→ Screenshot: [20 - Ticket M046](20%20-%20Ticket%20M046.md)

### **M003, M032, M029: Well Program, Rig Movement, Rig Productivity**

  - **Well Program (M003):** Gantt terintegrasi untuk kegiatan sumur existing non-NWD (artificial lift, well service, well test, dll.) per area. Sumber data: WO lalu simple schedule. View gabungan, PHSS saja, atau PEP saja; 1 atau 2 tahun. Warna per area; status biru complete, hijau on time, kuning delay. Interdependency berlaku.
  - **Rig Movement (M032):** per rig (PEP own/rental; PHSS rigless ditampilkan per area). Waktu moving dari sub-task "moving" di simple schedule. Hover menampilkan status rig. Add Project untuk WS masuk ke ABO dengan rig dan well predefined.
  - **Rig Productivity (M029):** per rig, time frame day / week / month / year / 5 year. Metrik: depth per active day, cost per day, NPT. Filter all / own / rental. Garis merah = rata-rata semua rig; oranye = rental, biru = own.
  - Detail per sumur: NPT, days actual, current state, start/end date, cost berjalan, riwayat NPT.
  - Input NPT: rig, well, kategori (predefined 1-4), cost (free text), date, durasi (jam).
  - Implikasi WLI: update progress harian wajib isi persentase dan **depth**.

*Figma: Well Program untuk gabungan, PHSS dan PEP.*

→ Screenshot: [08 - Well Program New Connector - Ticket M003](08%20-%20Well%20Program%20New%20Connector%20-%20Ticket%20M003.md)

*Figma: Rig Productivity, dengan detail per rig dan input NPT.*

→ Screenshot: [04 - RIG Movement & Productivity - Ticket 032 & M029](04%20-%20RIG%20Movement%20%26%20Productivity%20-%20Ticket%20032%20%26%20M029.md)

### **M027, M030, M054: Downhole dan Well Surveillance di Field**

  - Pada dasarnya reuse ke modul Field.
  - M030: well profile mendapat type tubing (lining, PE, CS, biasa) dengan depth dan size, serta type casing (surface, conductor pipe, intermediate, dll.).
  - M027: notifikasi yang sudah ada (mis. SRP) ditampilkan juga di modul PE field.
  - M054: well surveillance di Field bersifat **view only**. Update data sumur oleh PO dan SDI. WO juga bisa diterima oleh field.

*Figma: Well Surveillance di Field memakai desain existing.*

→ Screenshot: [06 - Well Surveillance - Ticket M054](06%20-%20Well%20Surveillance%20-%20Ticket%20M054.md)

### **M033 dan M050: WO well service dari Field dan plan shutdown**

  - Field (mis. Sangata) bisa membuat WO intra/inter sub-departemen, ke departemen lain di field, atau ke zona (WLI, SDA, Project, OSF).
  - Isi WO well service: kegiatan (workover/WS), target well (predefined per field), parameter (join atau meter), depth (feet), cost, potential risk, shutdown plan, production impact, potential LPO.
  - Potential LPO = Yes memunculkan entry per hari (dihitung per 24 jam) yang terhubung ke LPO plan.
  - WO berisi LPO mengirim notifikasi ke PO.
  - Penerima (WLI) membuat project: rig, depth (total depth jadi parameter), interdependency, simple schedule.
  - Update progress harian: persentase + depth, untuk rig productivity.
  - Saat finish project: input actual LPO (meng-override plan).
  - Urgency level: high priority ditandai **ikon tanda seru merah** di sebelah judul WO pada detail (sama dengan list). Field urgency level di detail tetap tampil.
  - WLI sprint 4 dikembangkan tanpa field date; field date ditambahkan sebagai enhancement di sprint 5.

*Figma: list Work Order di Field dengan indikator tanda seru untuk high priority.*

→ Screenshot: [13 - WLI Z9 Well Service Action Plan - M050,M033,M031](13%20-%20WLI%20Z9%20Well%20Service%20Action%20Plan%20-%20M050%2CM033%2CM031.md), [16 - Action Plan](16%20-%20Action%20Plan.md)

### **M037, M038, M039 dan M049: WO ke RAM dan Facility Maintenance**

  - Kategori RAM (PEP): EI (Electrical Instrument), maintenance, modification, road civil maintenance, static maintenance, others.
  - Kategori Facility Maintenance (PHSS): APA, HE (Heavy Equipment), PLM, PCC, others. Ejaan singkatan perlu dicek di Figma.
  - **Others** tetap sebagai kategori; saat dipilih muncul input free text di bawah field kategori.
  - Setelah submit: create project di modul Field (ABO / AB NBD), sub-kategori Fasprod, dengan simple schedule.

*Figma: kategori baru WO ke RAM dan Facility Maintenance PHSS; Others memunculkan input free text.*

→ Screenshot: [14 - RAM & PHSS New Category - M037, M049, M038, M039](14%20-%20RAM%20%26%20PHSS%20New%20Category%20-%20M037%2C%20M049%2C%20M038%2C%20M039.md)

### **M034: Blow well dan open/close cyclic well**

  - Reuse WO. Tambahan kategori untuk fungsi PE: blow well dan open/close cyclic well, dengan target well, target waktu, target pressure dan shutdown plan.
  - Approval route field sampai Field Manager.
  - Tugas tampil di dashboard PIC. Setelah eksekusi, PIC update WO dan data well surveillance.
  - Perlu create project (simple schedule) agar muncul di Well Program.

*Figma: create WO fungsi PE dengan action plan blow well dan open/close cyclic well.*

→ Screenshot: [15 - Field PE New Category - M034](15%20-%20Field%20PE%20New%20Category%20-%20M034.md)

### **M031: Realisasi progress pekerjaan WS**

  - Update parameter join/depth saat progress memperbarui NPT, cost dan productivity per sumur (terkait M029/M032).

### **M126: Message**

  - Akses dari tab Message di dashboard (samping My Task List), tab Message di detail WO / project / SPK / contract, dan tombol Message di navbar (pop-up seperti LinkedIn, bisa diminimize, posisi di kiri maskot).
  - Satu topik per WO / project / SPK / kontrak, dibuat saat record dibuat. Judul topik = description, sub-judul = nomor.
  - Member = PIC + approval route. WO: requester + level target; PIC departemen tujuan otomatis masuk saat WO pindah departemen. Field inspector SPK ikut chat.
  - Non-member hanya view only. User yang dilepas dari PIC tetap melihat topik, view only.
  - Fitur: read receipt (read by / delivered), daftar member + role, filter sidebar (tipe pekerjaan, urgency), search dalam chat dengan navigasi atas/bawah, pin (pin terbaru paling atas), badge = jumlah topik belum dibaca, ikon urgency (hanya WO). Tidak ada archive.
  - **Send request** (approval / review): penerima multi-select, deadline, masuk tab Request di notification center. Approval tetap harus dilakukan di halaman terkait.
  - Direct message hanya untuk role tertentu (stakeholder).
  - Chat tetap aktif setelah WO close; dampak beban sistem perlu assessment.
  - Disposisi (M048) dipindah ke Sprint 7 sebagai enhancement.

*Figma: tab Message di Dashboard, dengan pinned, recent, send request dan open WO.*

→ Screenshot: [09 - Message - M0126](09%20-%20Message%20-%20M0126.md)

*Figma: tab Message di detail Work Order.*

→ Screenshot: [09 - Message - M0126](09%20-%20Message%20-%20M0126.md)

### **Reuse ke modul Field**

→ Screenshot: [23 - Ticket M001, M026, MO47](23%20-%20Ticket%20M001%2C%20M026%2C%20MO47.md), [18 - Ticket M041](18%20-%20Ticket%20M041.md), [19 - Ticket M053 & M043](19%20-%20Ticket%20M053%20%26%20M043.md)

  - M001 dan M047 LPO: modul LPO (reuse) muncul di tenant Field PHSS dan PEP. Perlu tampilan **LPO plan vs actual** (plan dari WO, actual dari finish project); desain menyusul.
  - M026: production report di tenant Field PHSS dan PEP.
  - M041 dan M053: blanket contract, PO material, OE, RKS, tender, vendor management, contract management, SPK monitoring, vendor performance. Commodity tender sama dengan zona.
  - M043: approval route WO dan SPK di field sampai Field Manager.

### **Aturan jenis schedule**

  - Fungsi **Project dan OSF:** project-based schedule (detail/MPP), baik dari WO maupun create project langsung.
  - Fungsi lain (field, WLI, drilling, SDA, PE, PO): **simple schedule**, baik dari WO maupun create project langsung.
  - Penentuan berdasarkan fungsi penerima, bukan kategori WO. Contoh: artificial lift installation ke Project = project-based; dikerjakan PO = simple schedule.
  - Tim Ocean menemukan ketidaksesuaian di WO yang sudah naik production; dibahas di sesi terpisah.

## **Keputusan utama**

| No | Area | Keputusan |
| :-: | :-: | :-: |
| 1 | Sidebar | Asset Management dibalik: working area dulu, lalu modul. Berlaku untuk semua tenant. |
| 2 | Create Project | Sub-kategori baru di Fasprod (Compressor/Pump/Generator Maintenance). Data lama dianggap Fasprod. Field maintenance di-disable (bukan disembunyikan) untuk Fasprod. |
| 3 | Executed By | Dipilih manual: In-house atau vendor dari kontrak OSF dan field. Tidak ditarik dari SPK/task. |
| 4 | Standby | Hanya unit berstatus Running. Multi-select (compressor sampai 7, pump sampai 3). Ditampilkan di bawah unit yang di-backup, panjang mengikuti unit tersebut. |
| 5 | Gantt Strategy | Bar dari #normal shutdown sampai #onstream. Default view Actual. Progress global level 1; progress material/execution di-take out. |
| 6 | Warna Gantt | Warna unit berdasarkan tipe kompresor (VLP/LP/MP/HP), dicatat di dev note, tidak di legend. |
| 7 | Koneksi Gantt | Garis interdependency muncul saat hover. |
| 8 | LPO maintenance | Dihitung overall per project, mengikuti actual; tidak ada LPO jika ada backup. |
| 9 | Interdependency | Daftar project = status In Progress dan Finish. Validasi berdasarkan tanggal plan; pelanggaran diselesaikan lewat lead/lag atau rebaseline. |
| 10 | Pump/Generator | Reuse compressor penuh, termasuk bulk upload. Pump punya 4 system; generator tanpa system. |
| 11 | Others di WO RAM/FM | Kategori Others tetap ada dan memunculkan input free text di bawahnya. |
| 12 | Urgency WO | High priority ditandai ikon tanda seru merah di sebelah judul WO. |
| 13 | Well surveillance Field | View only; update data oleh PO dan SDA. |
| 14 | Jenis schedule | Project dan OSF = project-based; fungsi lain = simple schedule, dari pintu mana pun. |
| 15 | Message | Satu topik per record; non-member view only; DM hanya role tertentu; disposisi pindah ke sprint berikutnya. |

## **Action items**

| No | Action | PIC | Target |
| :-: | :-: | :-: | :-: |
| 1 | Lengkapi logic facilities problem di Notion ID 212 | Mas Ardi | 10 Des (sore) |
| 2 | Desain Figma project details (tampilan dan edit) untuk field baru: maintenance type, package, tag number, standby, executed by, interdependency; format nilai multiple | Nanda | Sebelum dev mulai |
| 3 | Desain simple schedule yang menampilkan tag #normal shutdown, #onstream dan task moving rig | Nanda | Sebelum dev mulai |
| 4 | Update Gantt Strategy: warna by tipe + dev note, legend late start, posisi standby di bawah, card standby gabungan + hover list | Nanda | Sebelum dev mulai |
| 5 | Tambah ikon urgency di detail WO dan input free text untuk Others | Nanda / Hamzah | Sebelum dev mulai |
| 6 | Lengkapi flow Message: pin, minimize; hapus opsi archive | Hamzah | Sebelum dev mulai |
| 7 | Desain LPO plan vs actual di modul Field | Tim desain PHI | Senin, 14 Des |
| 8 | Kirim tabel warna per departemen untuk Gantt Well Program | Mas Ardi | Sebelum dev mulai |
| 9 | Assessment infrastruktur fitur Message (kebutuhan, dampak, stack yang diusulkan), share di grup koordinasi | Tim Ocean | Senin, 14 Des |
| 10 | Agendakan diskusi dengan ICT dan Mbak Atina terkait Message dan mapping tenant Field | Mas Ardi | Setelah item 11 |
| 11 | Regroup desain susulan | Semua | Senin, 14 Des (sore) |
| 12 | Update status NDA, VPN dan email account | Mas Ardi | Senin, 14 Des |

## **Open issue dan perlu konfirmasi**

  - ☐ Logic trigger **facilities problem** (M028) masih TBC.
  - ☐ Kombinasi maintenance category: opsi gabungan single select (mis. "GOH + Retrofit") atau multiple select (mis. PM + Retrofit + TOH, warna ikut kategori dominan). Diskusi belum final.
  - ☐ Batas maksimum standby: compressor disebut 7, pump 3. Perlu dipastikan apakah angka ini berlaku umum.
  - ☐ Status project untuk dropdown interdependency: di KOM sempat menyebut "semua kecuali cancel", lalu "In Progress dan Finish". Perlu dikunci.
  - ☐ Flow tombol Add Project dari Strategy: langsung ke modal di project monitoring, atau user memilih halaman dulu.
  - ☐ Batas karakter pesan Message: 255 atau 500 karakter, tergantung kesiapan backend.
  - ☐ Dampak beban sistem fitur Message (chat aktif terus setelah WO close) dan stack yang dibutuhkan; menunggu assessment dan ICT.
  - ☐ Ejaan singkatan kategori Facility Maintenance PHSS (APA, HE, PLM, PCC) dan kategori maintenance "Candle".
  - ☐ Mapping tenant Field dari Retina: struktur data tidak seragam (department vs subdivision/section); perlu sesi dengan ICT.
  - ☐ Akses VPN tim Ocean belum ada, sehingga deploy belum bisa dites di environment ICT.

# PRD — Project Interdependency (Predecessor/Successor)

> Source: Claude Doc [PRD — Project Interdependency (Predecessor/Successor)](https://claude.ai/artifact/TgkviqLArbvetvL85czwNH#4dd44610-c433), dated 2026-12-14.
> Copied: 2026-12-15, updated 2026-12-21, transcribed from the rendered page (the doc has no export). The text is in the original language (Bahasa Indonesia).
> The link "dokumen desain" in the source could not be copied. Open the source doc to follow it.

Phantom akan mencatat ketergantungan antar-project (predecessor/successor) dan menolak input jadwal task yang melanggarnya, supaya urutan pekerjaan lapangan, misalnya maintenance kompresor sebelum on-stream sumur lain, terjaga sejak perencanaan.

## Latar belakang

Saat ini setiap project dijadwalkan sendiri-sendiri. Tidak ada cara mencatat bahwa project B baru boleh mulai setelah project A selesai, sehingga konflik urutan baru ketahuan di lapangan.

- Project fasprod belum membedakan pekerjaan maintenance (compressor, pump, generator) dari fasprod biasa. Sub-category fasprod selama ini selalu dikosongkan sistem.
- Pekerjaan maintenance punya periode shutdown yang menentukan kapan pekerjaan dimulai, tapi periode ini belum punya task penanda.
- Task penanda `#On Stream` sudah wajib di project fasprod dan dipakai sebagai acuan tanggal selesai.

## Tujuan

1. User bisa menautkan project ke project lain sebagai predecessor atau successor, termasuk lintas department.
2. Tipe hubungan FS, SS, FF, SF dengan lead/lag dalam hari kalender.
3. Jadwal task yang melanggar hubungan ditolak di semua jalur input task, dengan pesan yang menyebut project, task, tanggal, dan tanggal paling awal yang diizinkan.
4. Project fasprod bisa diberi sub-category maintenance, yang mewajibkan task `#Normally Shutdown`.

## Di luar cakupan

- Penjadwalan ulang otomatis successor saat predecessor bergeser. Sistem hanya menolak, tidak menggeser.
- Hitungan hari kerja atau hari libur untuk lead/lag. Untuk saat ini hari kalender.
- Ketergantungan antar-task lintas project. Acuan hanya task penanda (`#On Stream`, `#Normally Shutdown`).
- Validasi pada rekalkulasi ETC (usulan, belum dikonfirmasi).

## User stories

Pengguna utama adalah planner atau project engineer yang punya permission create/edit project. Pembaca hasilnya adalah approver dan manajemen yang melihat jadwal.

| # | Sebagai | Saya ingin | Supaya |
|---|---|---|---|
| 1 | Planner | memilih sub-category maintenance (compressor/pump/generator) untuk project fasprod | periode shutdown tercatat sebagai task wajib |
| 2 | Planner | memilih department lalu project lain sebagai predecessor/successor saat create atau edit project | urutan antar-project tercatat |
| 3 | Planner | mengisi tipe (FS/SS/FF/SF), lead atau lag, dan jumlah harinya | aturan jarak waktu bisa dihitung sistem |
| 4 | Planner | langsung tahu task mana yang melanggar dan tanggal paling awal yang diizinkan saat upload MPP, isi simple schedule, atau rebaseline | bisa memperbaiki jadwal tanpa menebak |
| 5 | Approver | melihat daftar predecessor/successor di detail project | bisa menilai dampak jadwal sebelum approve |

## Kebutuhan fungsional

### F1. Sub-category fasprod

- Pilihan: `fasprod`, `compressor_maintenance`, `pump_maintenance`, `generator_maintenance`.
- Create tanpa isian → `fasprod`. Edit tanpa isian → nilai yang sekarang dipertahankan. Nilai lain ditolak.
- Project fasprod lama yang sub-category-nya kosong diisi `fasprod`; user mengganti sendiri bila perlu.
- Dashboard per kategori tetap menampilkan fasprod sebagai satu baris.

### F2. Task wajib

| Sub-category | Task wajib | Tanggal mulai acuan | Tanggal selesai acuan |
|---|---|---|---|
| compressor / pump / generator maintenance | `#Normally Shutdown` dan `#On Stream` | start `#Normally Shutdown` | end `#On Stream` |
| fasprod dan kategori lain | `#On Stream` | start `#On Stream` | end `#On Stream` |

Nama task harus persis, termasuk `#` dan spasi, sama seperti `#Perizinan` atau `#Land Acquisition`. Berlaku di upload baseline MPP, simple schedule (form dan Excel), dan rebaseline.

Project maintenance yang belum punya `#Normally Shutdown` (sub-category-nya diganti setelah jadwal diinput) memakai start `#On Stream` sebagai tanggal mulai acuan, sampai jadwalnya di-rebaseline. Daftar pelanggaran menyebut task penanda yang benar-benar dipakai.

### F3. Predecessor/successor

- Field per hubungan: project, tipe (FS/SS/FF/SF), jenis lead atau lag, jumlah hari (≥ 0).
- Diisi di form create dan edit project; permission mengikuti create/edit project.
- Boleh lintas department: user memilih department dulu, lalu project.
- Ditolak: project menunjuk dirinya sendiri, hubungan ganda ke project yang sama, hubungan melingkar, dan predecessor yang belum punya task `#On Stream`.
- Detail project menampilkan daftar predecessor dan successor.

Syarat `#On Stream` untuk project yang sedang dibuat/diedit (sebagai predecessor dari successor-nya) hanya berlaku bila project itu sudah punya task. Saat create project, atau edit sebelum jadwal diinput, successor boleh langsung diisi; tanggalnya dicek ketika task project diinput.

### F4. Aturan tanggal

Lag = tambah hari, lead = kurangi hari, hari kalender. P = predecessor, S = successor. Tanggal successor tidak boleh lebih awal dari batas:

| Tipe | Aturan | Contoh (P selesai 10 Mar, lag 0) |
|---|---|---|
| FS (Finish-to-Start) | S.start ≥ P.end + 1 + lag | S mulai paling cepat 11 Mar |
| SS (Start-to-Start) | S.start ≥ P.start + lag | — |
| FF (Finish-to-Finish) | S.end ≥ P.end + lag | S selesai paling cepat 10 Mar |
| SF (Start-to-Finish) | S.end ≥ P.start + lag | — |

### F5. Kapan validasi dijalankan

- Create project: hanya cek struktur (F3), karena belum ada task. Tanggal dicek saat task pertama kali diinput (upload MPP atau simple schedule).
- Edit project: cek struktur, plus tanggal langsung jika project sudah punya task.
- Input atau ubah task (upload MPP, simple schedule, rebaseline): selalu cek tanggal terhadap semua predecessor dan successor.
- Pelanggaran ditolak. Response memuat daftar `dependency_violations` berisi project terkait, task dan tanggal yang dicek, tanggal paling awal yang diizinkan, dan selisih harinya. Validate-upload MPP mengembalikan status Need Revision; API lain mengembalikan error 400.
- **Flag:** validasi tanggal (F4) bisa diaktifkan/dinonaktifkan per environment lewat custom configuration `project.dependency_date_validation`, detail key `enabled` = `"true"`. Tanpa baris konfigurasi = nonaktif, sama seperti `spk.date_within_contract_period`. Admin bisa mengubahnya tanpa deploy ulang. Aturan struktur (F3) tidak terpengaruh flag.

Isi tiap item `dependency_violations`: `project_id`, `project_no` (project di sisi lain), `relation` (`predecessor` / `successor`), `dependency_type`, `lead_lag_type`, `lead_lag_days`, `checked_project_no` (successor yang tanggalnya dicek), `checked_task`, `checked_field` (`start` / `end`), `checked_date`, `earliest_allowed_date`, `days_short`, `message`. Pengecekan berjalan dua arah: project ini terhadap predecessor-nya, dan successor-nya terhadap project ini. Hubungan yang project lainnya belum punya jadwal dilewati. Edit project hanya mengecek hubungan yang baru atau berubah.

### F6. Response detail project

`GET /api/v1/projects/{projectId}` menambahkan dua array di `data`: `predecessors` (project yang harus didahulukan) dan `successors` (project yang menunggu project ini). Keduanya `[]` bila tidak ada hubungan, tidak pernah `null`. Isinya tampil untuk semua pembuka detail, termasuk project lintas department.

```json
{
  "process_time": "95.31ms",
  "status": "success",
  "code": "success",
  "message": "Success",
  "data": {
    "id": "5b8e...",
    "project_no": "PRJ-005",
    "category": "fasprod",
    "sub_category": "compressor_maintenance",
    "...": "field detail lain tetap",
    "predecessors": [
      {
        "id": "c3f1...",
        "project_id": "7d4e...",
        "project_no": "PRJ-001",
        "description": "Compressor A overhaul",
        "department_id": "Projects",
        "sub_category": "compressor_maintenance",
        "status": "inprogress",
        "dependency_type": "FS",
        "lead_lag_type": "lag",
        "lead_lag_days": 3,
        "anchor_start_date": "10-01-2027",
        "anchor_end_date": "20-01-2027"
      }
    ],
    "successors": [
      {
        "id": "d920...",
        "project_id": "9a12...",
        "project_no": "PRJ-009",
        "description": "Pump B maintenance",
        "department_id": "Operation & Surface Facilities",
        "sub_category": "pump_maintenance",
        "status": "draft",
        "dependency_type": "SS",
        "lead_lag_type": "lead",
        "lead_lag_days": 2,
        "anchor_start_date": null,
        "anchor_end_date": null
      }
    ]
  }
}
```

| Field | Arti |
|---|---|
| `id` | ID baris dependency |
| `project_id`, `project_no`, `description` | Project di sisi lain hubungan |
| `department_id` | Department project tersebut, karena hubungan boleh lintas department |
| `sub_category`, `status` | Sub-category dan status project tersebut |
| `dependency_type` | `FS`, `SS`, `FF`, atau `SF`; selalu dibaca dari predecessor ke successor |
| `lead_lag_type`, `lead_lag_days` | `lead` atau `lag`, jumlah hari kalender ≥ 0 |
| `anchor_start_date`, `anchor_end_date` | Tanggal acuan project tersebut (F2), format `dd-MM-yyyy`; `null` bila task penandanya belum ada |

Tipe dan lead/lag di `successors` sama dengan yang tersimpan di sisi successor, jadi contoh SS lead 2 di atas berarti PRJ-009 mulai paling cepat 2 hari sebelum start project ini.

### F7. List project untuk pilihan predecessor/successor

`GET /api/v1/projects/dependency-options` mengisi dropdown project setelah user memilih department. Endpoint ini mengembalikan project di department mana pun (tidak terbatas department user), kecuali yang berstatus `canceled` atau sudah dihapus, urut `project_no`.

| Parameter | Wajib | Keterangan |
|---|---|---|
| `department_id` | Ya | Department project yang dicari. Kosong → 400 |
| `search` | Tidak | Cocok sebagian dengan `project_no` atau `description` |
| `page` | Tidak | Default 1 |
| `page_size` | Tidak | Default 10, maksimal 100 |

```json
{
  "process_time": "21.07ms",
  "status": "success",
  "code": "success",
  "message": "Get project dependency options succeed",
  "data": {
    "list": [
      { "id": "7d4e...", "project_no": "PRJ-001", "description": "Compressor A overhaul" },
      { "id": "9a12...", "project_no": "PRJ-009", "description": "Pump B maintenance" }
    ],
    "count": 2
  }
}
```

`count` adalah jumlah semua project yang cocok, bukan jumlah di halaman ini.

## Alur UI

**Form create/edit project**

1. Kategori fasprod menampilkan dropdown sub-category dengan 4 pilihan (default `fasprod`). FE menyimpan daftar pilihan sendiri karena BE tidak punya endpoint sub-category.
2. Bagian Predecessor dan Successor berisi baris yang bisa ditambah atau dihapus.
3. Tiap baris: pilih department → pilih project (dari `GET /projects/dependency-options?department_id=…`) → tipe → lead/lag → jumlah hari.
4. Simpan. Error struktur atau tanggal ditampilkan per baris.

**Input task (upload MPP, simple schedule, rebaseline)**

1. Project maintenance tanpa `#Normally Shutdown` ditolak dengan pesan task wajib, sama seperti `#On Stream` hari ini.
2. Pelanggaran tanggal ditampilkan sebagai daftar: project terkait, aturan, tanggal yang dicek, tanggal paling awal yang diizinkan, selisih hari.
3. User memperbaiki jadwal lalu mengirim ulang.

**Detail project** menampilkan tabel predecessor dan successor (project, department, tipe, lead/lag, hari).

## Data dan migrasi

| Data | Perubahan | Catatan |
|---|---|---|
| `projects.sub_category` | Kolom sudah ada; fasprod kini diisi | Backfill `fasprod` untuk project fasprod lama yang kosong (661 project di dev) |
| `project_dependencies` | Tabel baru: predecessor, successor, tipe, lead/lag, hari, audit, soft delete | Unik per pasangan project; tidak boleh menunjuk diri sendiri |
| Task `#Normally Shutdown` | Nama task baru yang wajib untuk 3 sub-category maintenance | Tidak ada perubahan skema |

Project maintenance lama tidak ada, karena semua project lama diisi `fasprod`. Task `#Normally Shutdown` baru diwajibkan setelah user mengganti sub-category, yaitu pada input atau rebaseline berikutnya.

Detail teknis (kolom, index, kontrak API, contoh response) ada di dokumen desain.

## Acceptance criteria

**Sub-category dan task wajib**

- [ ] Create project fasprod tanpa sub-category tersimpan sebagai `fasprod`.
- [ ] Edit project fasprod tanpa mengirim sub-category tidak mengubah nilainya.
- [ ] Sub-category di luar 4 pilihan ditolak.
- [ ] Project `compressor_maintenance` tanpa task `#Normally Shutdown` ditolak di upload MPP, simple schedule, dan rebaseline.
- [ ] `#NormallyShutdown` (tanpa spasi) tidak dianggap sebagai task wajib.
- [ ] Dashboard kategori tetap satu baris fasprod.

**Predecessor/successor**

- [ ] Project bisa ditautkan ke project department lain.
- [ ] Tautan ke diri sendiri, ganda, atau melingkar ditolak.
- [ ] Predecessor tanpa `#On Stream` ditolak saat disimpan.
- [ ] Detail project menampilkan predecessor dan successor.

**Validasi tanggal**

- [ ] FS lag 0, P selesai 10 Mar: S mulai 10 Mar ditolak, 11 Mar diterima.
- [ ] FS lag 3: batas 14 Mar. FS lead 3: batas 8 Mar.
- [ ] SS, FF, SF mengikuti rumus F4, dengan tanggal acuan sesuai sub-category.
- [ ] Pelanggaran mengembalikan `dependency_violations` dengan tanggal paling awal dan selisih hari.
- [ ] Validate-upload MPP mengembalikan Need Revision; API lain 400 `dependency_violation`.
- [ ] Edit project yang sudah punya task langsung divalidasi tanggalnya.

## Rilis bertahap

Fitur dirilis dalam 3 PR backend. FE bisa mulai dari PR 1 karena kontraknya sudah tetap.

| Tahap | Isi | Status | Catatan |
|---|---|---|---|
| PR 1 | Sub-category fasprod, task wajib `#Normally Shutdown`, script backfill, `GET /projects/dependency-options` (F7) | Merged | [oceaninov/phantom#1671](https://github.com/oceaninov/phantom/pull/1671); merged; backfill belum dijalankan di dev |
| PR 2 | Tabel `project_dependencies`, predecessor/successor di create/edit/detail, validasi struktur | Review | oceaninov/phantom#1724; butuh migrasi DB (script DDL belum dijalankan di dev) |
| PR 3 | Validasi tanggal di semua jalur input task dan edit project, di balik flag project.dependency_date_validation, response `dependency_violations` | Review | [oceaninov/phantom#1728](https://github.com/oceaninov/phantom/pull/1728), stack di atas #1724; approval terakhir rebaseline ikut dicek ulang; edit task tunggal belum dicek |

## Pertanyaan terbuka

Tujuh hal masih menunggu keputusan. Kolom usulan dipakai sebagai default sampai diputuskan lain.

| # | Pertanyaan | Usulan |
|---|---|---|
| 1 | Predecessor di-rebaseline sehingga successor-nya jadi melanggar: ditolak atau diizinkan? | Ditolak, dengan daftar successor yang terdampak |
| 2 | Predecessor yang dibatalkan, dihapus, atau sudah selesai | Dibatalkan/dihapus diabaikan; selesai pakai tanggal plan |
| 3 | Dependency boleh diubah setelah project di-approve? | Boleh |
| 4 | Rekalkulasi ETC ikut divalidasi? | Tidak |
| 5 | Sub-category fasprod wajib diisi saat create? | Tidak wajib; kosong otomatis `fasprod` |
| 6 | Nama department ganda (`OSF` vs `Operation & Surface Facilities`) di pilihan department | Ditampilkan apa adanya sebagai opsi terpisah |
| 7 | Perlu permission Project Read di department lain untuk memilih project-nya? | Tidak perlu |

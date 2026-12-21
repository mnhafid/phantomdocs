# PRD — API Compressor Maintenance Gantt Chart

> Source: Claude Doc [PRD — API Compressor Maintenance Gantt Chart](https://claude.ai/artifact/43owN4hWooMKfA7z5MKPC9#56f1f6ff-4e57) ("Compressor strategy gantt chart"), dated 2026-12-15.
> Copied: 2026-12-21, transcribed from the rendered page (the doc has no export). The text is in the original language (Bahasa Indonesia).

## Latar belakang & tujuan

Halaman Compressor Monitoring butuh Gantt yang menampilkan semua project maintenance compressor per Plant dan System, lengkap dengan status, progress, compressor yang dikerjakan, dan unit standby-nya. API `GET /api/v1/compressor-strategies/gantt-chart` menyediakan data itu dalam satu panggilan.

Tujuan:

- Satu kartu Gantt per project compressor maintenance, dengan jadwal plan dan actual dari milestone shutdown dan on-stream.
- Status dan progress yang sama persis dengan Project Monitoring (`/projects/nwd/list`).
- Popup kartu (Compressor / Engine: model, ownership, pelaksana, running hours, reliability) terisi tanpa panggilan API tambahan.
- Grouping baris per Plant project dan System compressor (VLP / LP / MP / HP).

## Ruang lingkup

API hanya membaca project dengan category `fasprod` dan sub category `compressor_maintenance`. Datanya berasal dari field compressor maintenance pada project ([PRD Field Compressor Maintenance](02%20-%20PRD%20Field%20Compressor%20Maintenance%20pada%20Project.md)).

**Termasuk:**

- Endpoint `GET /api/v1/compressor-strategies/gantt-chart`, tanpa paginasi, dan endpoint kartu GET /api/v1/compressor-strategies/gantt-chart/overview.
- Filter working area, rentang tahun, dan search (nama plant atau compressor).
- Data project, milestone, compressor utama, unit standby, plant, dan compressor system.

**Tidak termasuk:**

- Rantai dependency lebih dari satu lompatan: hanya predecessor/successor langsung yang ikut.
- LPO per unit compressor (diputuskan 2026-12-14: LPO hanya di level project).
- Filter tambahan selain search (status, system) dan export.
- Pembatasan per departemen: semua departemen ikut tampil.

## Spesifikasi request

`GET /api/v1/compressor-strategies/gantt-chart?working_area=phss&year_start=2026&year_end=2027`

| Parameter | Wajib | Nilai | Validasi (HTTP 400) |
|---|---|---|---|
| `working_area` | ya | `phss` atau `pep`, tidak membedakan huruf besar/kecil | kosong atau nilai lain → `working_area is required (phss or pep)` |
| `year_start` | ya | tahun, mis. `2026` | kosong/bukan tahun → `year_start is required (e.g. 2026)` |
| `year_end` | tidak | tahun; default = `year_start` | bukan tahun → `year_end must be a year (e.g. 2026)`; sebelum year_start → `year_end must not be before year_start`; rentang > 2 tahun → `Year range must not exceed 2 years` |
| `search` | tidak | kata kunci; cocok jika nama plant project, nama compressor utama, atau nama salah satu compressor standby mengandung kata ini (tidak membedakan huruf besar/kecil, spasi di awal/akhir diabaikan) | — (kosong = tanpa filter) |

Aturan tahun sama dengan `/projects/nwd/list`. Response sukses memakai envelope standar (`process_time`, `status`, `code`, `message`, `data`).

## Aturan data

### Project yang tampil

Satu item per project yang memenuhi semua syarat:

1. Belum dihapus, status bukan `draft` dan bukan `canceled`.
2. Category `fasprod` dan sub category `compressor_maintenance`.
3. Working area project (`project_working_areas`) sama dengan `working_area`.
4. Rentang task project (start task paling awal s.d. end task paling akhir) beririsan dengan `year_start`–`year_end`. Project tanpa task memakai `projects.start_date` / `end_date`.

Semua departemen ikut. Urutan: `plan_start_date` paling awal dulu (kosong di akhir), lalu `project_no`.

### Status & progress

Sama dengan `/projects/nwd/list`; behind plan = variance `vwProjectSummary` < -0,005.

| status | Kondisi |
|---|---|
| `completed` | project `finished` |
| `on_time` | `in progress` dan tidak behind plan |
| `delay` | `in progress` dan behind plan |
| `late_start` | `on hold` dan `projects.start_date` sudah lewat |
| `not_started` | `on hold` dengan start date hari ini/ke depan atau kosong, dan status lain |

`progress` = actual weight ITD dari `vwProjectSummary`, 0–100, dibulatkan 2 desimal.

### Tanggal

Semua tanggal berformat `dd-MM-yyyy`, dan `null` jika task-nya tidak ada.

| Field | Aturan |
|---|---|
| `plan_start_date` | start plan task `#Normally Shutdown` (paling awal jika ada lebih dari satu) |
| `plan_end_date` | end plan task `#On Stream` (paling akhir jika ada lebih dari satu) |
| `actual_start_date` | hari pertama `#Normally Shutdown` (atau item di bawahnya) punya actual progress di schedule |
| `actual_end_date` | hari terakhir `#On Stream` punya actual progress, hanya jika semua task `#On Stream` berstatus finished / finished with note |

Nama task dicocokkan setelah di-trim, tanpa membedakan huruf besar/kecil. Aturan hari actual sama dengan actual start/end di detail task.

## Struktur response

`data` berupa object dengan tiga daftar. Setiap project hanya muncul satu kali di `projects` atau di `linked_projects`.

| Field | Isi |
|---|---|
| `projects` | project compressor maintenance yang lolos filter (item project, di bawah) |
| `linked_projects` | predecessor/successor langsung (satu lompatan) dari `projects` yang tidak ada di `projects`; tidak terikat filter tahun, working area, departemen, maupun search; draft/canceled tidak ikut |
| `links` | dependency antar project: `{ predecessor_id, successor_id, type (FS/SS/FF/SF), lag_days }`, lag dalam hari kalender (negatif = lead) |

Sejak 2026-12-18 `links` dan `linked_projects` diisi dari tabel `project_dependencies` (PR #1724). `links` berisi semua dependency aktif yang menyentuh baris Gantt; `lag_days` bertanda (lag positif, lead negatif). Link ke project draft/canceled ikut dibuang.

### Linked project

| Field | Isi |
|---|---|
| `id`, `project_no`, `title` | `projects` (title = description) |
| `category`, `sub_category`, `department` | `projects` |
| `status`, `progress` | aturan sama dengan item project |
| `plan_start_date`, `plan_end_date` | rentang task project (start paling awal s.d. end paling akhir) |
| `actual_start_date`, `actual_end_date` | hari pertama item project punya actual progress; actual end = hari terakhirnya, hanya jika project sudah finished |
| `plant` | plant project; FE menaruh kartu di grup project maintenance yang terhubung |

### Item project

| Field | Tipe | Sumber |
|---|---|---|
| `id`, `project_no` | uuid, string | `projects` |
| `title` | string | `projects.description` |
| `maintenance_categories` | string[] | `projects.maintenance_categories` (kode: corrective_maintenance, goh, pm, replace_cooler, retrofit, toh) |
| `maintenance_type` | string | `package` / `compressor` / `engine` |
| `status`, `progress` | string, number | lihat Aturan data |
| `lpo_bbls`, `lpo_mmscf` | number | `projects.lpo_bbls` / `lpo_mmscf`, 0 jika null |
| `plan_*_date`, `actual_*_date` | string / null | lihat Aturan data |
| `plant` | {id, name} / null | plant project (`projects.plant_id`); dipakai untuk baris Plant |
| `compressor_system` | {id, name} / null | `compressor_system_types` dari compressor utama; `name` di-uppercase (VLP, LP, MP, HP); dipakai untuk baris System |
| `compressor` | object / null | compressor utama (`projects.maintenance_equipment_id` → `compressor_strategies`) |
| `standbys[]` | `{ compressor }` | `project_standby_equipments` → `compressor_strategies`, urut nama |

### Unit compressor (`compressor` dan `standbys[].compressor`)

| Field | Sumber |
|---|---|
| `id`, `name` | `compressor_strategies` |
| `model` | nama brand + type dari brand tag, mis. "Ariel JGT/4" |
| `ownership` | `rental` jika `compressor_strategies.category` = rental, selain itu `owned` |
| `capacity` | `max_capacity` |
| `running_hours`, `reliability` | sama dengan `GET /{working_area}/compressor-strategies/{id}` (total_running_hours, reliability, availability dari mesin dengan availability terburuk); 0 jika unit tidak ada di working area itu |

### Sisi compressor & engine (hanya di `compressor`)

| Field | compressor_part | engine_part |
|---|---|---|
| Muncul saat type | package, compressor | package, engine |
| `model` | brand + type dari brand tag | engine + type dari engine tag |
| `tag_number` | brand tag number | engine tag number |
| `ownership` | sama dengan unit | sama dengan unit |
| `execute_by` | In House / contractor part compressor (project_maintenance_parts) | In House / contractor part engine (project_maintenance_parts) |
| `running_hours` | RH mesin compressor (periodic tipe Compressor) | RH mesin engine (periodic tipe Engine) |
| `reliability` | reliability mesin compressor | reliability mesin engine |
| `availability` | availability mesin compressor | availability mesin engine |

`execute_by` = `{ in_house, contractor_id, name }`, dengan `name` berisi "In House" atau nama contractor; bernilai `null` jika pelaksana belum diisi. Sisi yang tidak sesuai type bernilai `null`.

## Contoh response

Contoh ilustratif; nilainya mengikuti mockup Gantt. Isi linked_projects dan links adalah contoh; di dev belum ada data project_dependencies.

```json
{
  "process_time": "184.32ms",
  "status": "success",
  "code": "",
  "message": "Get compressor maintenance gantt chart succeed",
  "data": {
    "projects": [
      {
        "id": "5b1f7c2e-3a41-4d8e-9a77-2f0c6d1e8b90",
        "project_no": "PRJ-CM-0012",
        "title": "Package OH",
        "maintenance_categories": ["goh", "retrofit"],
        "maintenance_type": "package",
        "status": "delay",
        "progress": 59,
        "lpo_bbls": 0,
        "lpo_mmscf": 0,
        "plan_start_date": "01-04-2026",
        "plan_end_date": "30-06-2026",
        "actual_start_date": "03-04-2026",
        "actual_end_date": null,
        "plant": { "id": "a3c9e1d4-7b62-4f0a-8e15-9d2b6c4f1a07", "name": "BCP" },
        "compressor_system": { "id": "b7a5e6be-f085-4fd5-baf5-4acce730c109", "name": "MP" },
        "compressor": {
          "compressor_part": {
            "model": "Ariel JGT/4",
            "tag_number": "C-12000-K",
            "ownership": "owned",
            "execute_by": { "in_house": true, "contractor_id": null, "name": "In House" },
            "running_hours": 22659,
            "reliability": 96.68
          },
          "engine_part": {
            "model": "Waukesha L7044GSI",
            "tag_number": "C-12000-E",
            "ownership": "owned",
            "execute_by": { "in_house": false, "contractor_id": "8d2e4f61-0c3b-4a9e-b7d5-1e6f2a9c3b48", "name": "PT. Sinar Rotasi Jaya" },
            "running_hours": 20747,
            "reliability": 96.68
          },
          "id": "ee54b95c-84f7-42da-9c32-33c0574d30f5",
          "name": "C12000",
          "model": "Ariel JGT/4",
          "ownership": "owned",
          "capacity": 4.87,
          "running_hours": 22659,
          "reliability": 96.68
        },
        "standbys": [
          {
            "compressor": {
              "id": "1c7a9e3f-5d20-4b8c-a6e1-7f3d9b2c5e14",
              "name": "C2700",
              "model": "Ariel JGK/4",
              "ownership": "owned",
              "capacity": 3.5,
              "running_hours": 15230,
              "reliability": 92.4
            }
          }
        ]
      }
    ],
    "linked_projects": [
      {
        "id": "9e4d2b7a-1c3f-4e8b-a5d6-0f2e7c9b3a14",
        "project_no": "PRJ-FP-0031",
        "title": "Flowline tie-in BCP",
        "category": "fasprod",
        "sub_category": "fasprod",
        "department": "Projects",
        "status": "on_time",
        "progress": 40,
        "plan_start_date": "01-07-2026",
        "plan_end_date": "31-08-2026",
        "actual_start_date": "02-07-2026",
        "actual_end_date": null,
        "plant": { "id": "a3c9e1d4-7b62-4f0a-8e15-9d2b6c4f1a07", "name": "BCP" }
      }
    ],
    "links": [
      {
        "predecessor_id": "5b1f7c2e-3a41-4d8e-9a77-2f0c6d1e8b90",
        "successor_id": "9e4d2b7a-1c3f-4e8b-a5d6-0f2e7c9b3a14",
        "type": "FS",
        "lag_days": 0
      }
    ]
  }
}
```

Contoh error (HTTP 400):

```json
{
  "process_time": "0.09ms",
  "status": "failed",
  "code": "",
  "message": "working_area is required (phss or pep)"
}
```

## Endpoint overview (kartu)

`GET /api/v1/compressor-strategies/gantt-chart/overview` mengisi enam kartu di atas Gantt. Parameter, validasi 400, dan project yang dihitung sama persis dengan gantt-chart, karena keduanya memakai query yang sama.

| Kartu | Field | Aturan |
|---|---|---|
| Total Units | `total_units` | unit `compressor_strategies` yang belum dihapus, `is_active = 1`, di working area itu (system → area → field.working_area); tahun dan search tidak berpengaruh |
| Maintenance Planned | `maintenance_planned` | status `not_started`: on hold, `projects.start_date` hari ini/ke depan atau kosong |
| Late Start | `late_start` | status `late_start`: on hold, `projects.start_date` sudah lewat |
| On-Going | `on_going` | status `on_time`: in progress, tidak di belakang plan |
| Delay | `delay` | status `delay`: in progress, di belakang plan |
| Completed | `completed` | status `completed`: finished |

Status project mengikuti `/projects/nwd/list` (diputuskan 2026-12-17), jadi jumlah lima kartu project selalu sama dengan jumlah bar di Gantt. Kartu Late Start ditambahkan supaya setiap status punya kartunya sendiri. Perubahan indikator milestone NWD di PR #1713 (PHI-4214) tidak memengaruhi kartu ini.

```json
{
  "process_time": "62.18ms",
  "status": "success",
  "code": "",
  "message": "Get compressor maintenance gantt overview succeed",
  "data": {
    "total_units": 48,
    "maintenance_planned": 6,
    "late_start": 2,
    "on_going": 8,
    "delay": 15,
    "completed": 15
  }
}
```

Catatan data dev: total units PEP 29 dan PHSS 53. Ada 24 unit yang rantai area/field-nya putus, sehingga tidak masuk working area mana pun.

## Asumsi & pertanyaan terbuka

Keputusan yang sudah diambil (2026-12-14): LPO hanya di level project, dan baris Plant memakai plant project. Poin di bawah masih asumsi implementasi.

- [ ] **Ownership:** tidak ada kolom ownership; dipakai `compressor_strategies.category = rental`. Di dev hanya 2 dari 106 unit yang rental, dan category juga berisi nilai lain (existing, done, phase_2). Perlu kolom ownership sendiri, per sisi compressor/engine?
- [ ] **Maintenance per sisi:** mockup menampilkan maintenance berbeda per sisi (Compressor: Retrofit, Engine: GOH), padahal data hanya punya satu daftar kategori per project.
- [ ] **Reliability per sisi:** sudah per mesin sejak 2026-12-18. compressor_part dan engine_part memakai RH, reliability, dan availability mesinnya sendiri (periodic tipe Compressor / Engine); level unit tetap mesin terburuk, sama dengan detail strategy.
- [ ] **Predecessor / successor:** menunggu fitur dependency antar project (PR2 interdependency).
- [ ] **Actual end date:** hanya diisi jika `#On Stream` sudah finished. Apakah perlu tampil lebih awal?
- [ ] **Performa:** running hours dan reliability dihitung lewat detail strategy, satu panggilan per unit. Belum diukur; cukup untuk jumlah project maintenance yang sedikit per tahun.
- [ ] **Hak akses:** endpoint tidak membatasi departemen. Apakah perlu permission khusus?

## Rilis & pengujian

Implementasi ada di [PR #1678](https://github.com/oceaninov/phantom/pull/1678), dengan dokumentasi Bruno di phi-phantom-collections #274. API ini bergantung pada [PR #1674](https://github.com/oceaninov/phantom/pull/1674) (field compressor maintenance) dan [PR #1671](https://github.com/oceaninov/phantom/pull/1671) (sub category fasprod + task `#Normally Shutdown`).

Urutan rilis:

1. Merge #1671 ke `phi-dev`.
2. Ganti base #1674 ke `phi-dev`, lalu merge.
3. Ganti base #1678 ke `phi-dev`, lalu merge.
4. Jalankan DDL `migrations-20261214-project-compressor-maintenance.sql` sebelum deploy BE.
5. Deploy BE, lalu FE.

Status pengujian (2026-12-14):

| Cek | Hasil |
|---|---|
| Build WebApi | lolos |
| Unit test parsing working area, ownership, dan aturan field + NWD | lolos (209 test) |
| Join model brand/engine untuk unit contoh di dev | sesuai |
| Uji end-to-end endpoint | belum; dev belum punya kolom baru dan project compressor_maintenance |

Skenario uji end-to-end:

- [ ] Project package dengan standby: kedua sisi terisi, standby urut nama.
- [ ] Tipe compressor: `engine_part` null; tipe engine: `compressor_part` null.
- [ ] Status completed / on_time / delay / late_start / not_started sama dengan `/projects/nwd/list` untuk project yang sama.
- [ ] Plan/actual date dari `#Normally Shutdown` dan `#On Stream`; actual end muncul setelah `#On Stream` finished.
- [ ] Project draft, canceled, atau working area lain tidak muncul.
- [ ] Parameter salah: working_area kosong, year_start kosong, rentang > 2 tahun → 400.
- [ ] Running hours dan reliability sama dengan detail compressor strategy.

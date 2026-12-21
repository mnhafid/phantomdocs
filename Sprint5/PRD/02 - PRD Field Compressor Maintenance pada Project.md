# PRD — Field Compressor Maintenance pada Project

> Source: Claude Doc [PRD — Field Compressor Maintenance pada Project](https://claude.ai/artifact/8PgEW2ZT7aHLpBNjwLSXtB#4d411391-9992) ("Penambahan informasi compressor maintenance pada project"), dated 2026-12-14.
> Copied: 2026-12-15, updated 2026-12-21, transcribed from the rendered page (the doc has no export). The text is in the original language (Bahasa Indonesia).

## Latar belakang & tujuan

Project Fasprod dengan sub category **Compressor Maintenance** perlu mencatat detail pekerjaan maintenance compressor langsung di form create/edit project. Detailnya mencakup jenis maintenance, unit compressor, unit standby, tag number, dan pelaksana pekerjaan.

Tujuan:

- Form project bisa merekam kategori dan tipe maintenance, compressor yang dikerjakan, serta compressor standby-nya.
- Tag number brand/engine dan pelaksananya (contractor atau In House) tersimpan sesuai tipe maintenance.
- Detail project menampilkan semua field ini beserta namanya, tanpa lookup tambahan di FE.
- Dropdown contractor hanya berisi contractor yang punya kontrak di departemen operasi/field yang relevan.

## Ruang lingkup

Field baru hanya berlaku untuk project dengan category `fasprod` dan sub category `compressor_maintenance`. Untuk kategori lain, field ini diabaikan saat disimpan dan bernilai `null` di detail.

**Termasuk:**

- Field baru di create project (`POST /api/v1/projects`) dan update project (`POST /api/v1/projects/{id}`).
- Field baru beserta nama referensinya di detail project (`GET /api/v1/projects/{id}`).
- Endpoint baru dropdown contractor: `GET /api/v1/projects/maintenance-contractor-options`.
- Migration DB: 3 kolom baru di `projects` dan tabel baru `project_standby_equipments` serta `project_maintenance_parts`.

**Tidak termasuk:**

- Field di list project (`/projects`, `/projects/list`) dan export.
- Endpoint opsi untuk maintenance category dan maintenance type; daftarnya tetap di FE.
- Field untuk pump dan generator: strukturnya sudah umum, tetapi menunggu master unit dan tag-nya.
- Pembatasan `contractor_id` saat save ke daftar dropdown (diputuskan 2026-12-14: tidak dibatasi).

## Field baru

Semua field opsional dan dikirim dalam object `maintenance`. Strukturnya umum untuk semua equipment (diputuskan 2026-12-17), sehingga pump dan generator bisa ditambahkan nanti. Daftar kode yang boleh dipakai bergantung pada equipment; saat ini hanya compressor (`sub_category = compressor_maintenance`) yang punya field.

| No | Field | Tipe | Compressor |
|---|---|---|---|
| 1 | `maintenance_category` | array string (multi select) | `corrective_maintenance`, `goh`, `pm`, `replace_cooler`, `retrofit`, `toh` |
| 2 | `maintenance_type` | string | `package`, `compressor`, `engine` |
| 3 | `equipment_id` | uuid | `compressor_strategies.id` |
| 4 | `standby_equipment_ids` | array uuid (multiple) | `compressor_strategies.id` |
| 5 | `parts[]` | `{ part, tag_id, contractor_id, in_house }` | part `compressor` (tag = `compressor_brand_tag_numbers.id`) dan `engine` (tag = `compressor_engine_tag_numbers.id`); pelaksana = `contractors.id` atau In House |

Label maintenance category di UI: Corrective Maintenance, GOH, PM, Replace Cooler, Retrofit, TOH. Label maintenance type: Package, Compressor, Engine.

Part yang disimpan per maintenance type (compressor):

| maintenance_type | part `compressor` | part `engine` |
|---|---|---|
| Package | disimpan | disimpan |
| Compressor | disimpan | dibuang |
| Engine | dibuang | disimpan |
| (kosong) | dibuang | dibuang |

## Aturan bisnis & validasi

Pelanggaran aturan ditolak dengan HTTP 400 dan pesan di bawah; part yang tidak sesuai tipe dibuang tanpa error.

| Aturan | Perilaku | Pesan error |
|---|---|---|
| Maintenance category tidak dikenal | 400 | `maintenance_category must be one of: corrective_maintenance, goh, pm, replace_cooler, retrofit, toh` |
| Maintenance category duplikat atau pakai label ("Replace Cooler") | diterima, dinormalisasi ke kode, urutan mengikuti daftar opsi | — |
| Maintenance type tidak dikenal | 400 | `maintenance_type must be one of: package, compressor, engine` |
| Part tidak dikenal | 400 | `parts[].part must be one of: compressor, engine` |
| Part dikirim lebih dari sekali | 400 | `parts[].part 'engine' is sent more than once` |
| Part tidak sesuai maintenance type, atau tanpa tag/contractor/in house | dibuang diam-diam | — |
| `in_house = true` dan `contractor_id` terisi | 400 | `parts[compressor].contractor_id must be empty when in_house is true` |
| Standby berisi unit utama | 400 | `standby_equipment_ids must not contain equipment_id` |
| Standby duplikat | diterima, diambil unik | — |
| Unit (utama/standby) tidak ada atau terhapus | 400 | `Equipment not found: <id>` |
| Tag tidak ada atau terhapus | 400 | `parts[engine].tag_id was not found` |
| Contractor tidak ada atau terhapus | 400 | `parts[engine].contractor_id was not found` |
| Block dikirim untuk `pump_maintenance` / `generator_maintenance` | 400 | `maintenance is not available yet for sub_category pump_maintenance` |

**Create:** block dipakai hanya untuk fasprod + sub category maintenance yang punya field (saat ini compressor_maintenance); kategori lain menyimpan semua field kosong.

**Update:**

- Block tidak dikirim (null) dan sub category tetap → nilai tersimpan dipertahankan.
- Block dikirim → seluruh nilai diganti, termasuk standby dan parts.
- Sub category diganti → semua field, standby, dan parts dihapus (unit dan part milik equipment lama).

## Spesifikasi API

### Create / update project

`POST /api/v1/projects` dan `POST /api/v1/projects/{id}` menerima object `maintenance` di body:

```json
{
  "category": "fasprod",
  "sub_category": "compressor_maintenance",
  "maintenance": {
    "maintenance_category": ["retrofit", "goh"],
    "maintenance_type": "package",
    "equipment_id": "<compressor_strategies.id>",
    "standby_equipment_ids": ["<compressor_strategies.id>"],
    "parts": [
      { "part": "compressor", "tag_id": "<compressor_brand_tag_numbers.id>", "contractor_id": null, "in_house": true },
      { "part": "engine", "tag_id": "<compressor_engine_tag_numbers.id>", "contractor_id": "<contractors.id>", "in_house": false }
    ]
  }
}
```

### Detail project

`GET /api/v1/projects/{id}` mengembalikan `maintenance` (null jika bukan fasprod + sub category maintenance yang punya field), lengkap dengan nama referensi:

```json
"maintenance": {
  "equipment_type": "compressor",
  "maintenance_category": ["goh", "retrofit"],
  "maintenance_type": "package",
  "equipment_id": "…", "equipment_name": "C12000",
  "standby_equipments": [{ "id": "…", "name": "C2700" }],
  "parts": [
    { "part": "compressor", "tag_id": "…", "tag_number": "C-12000-K", "contractor_id": null, "contractor_name": null, "in_house": true },
    { "part": "engine", "tag_id": "…", "tag_number": "C-12000-E", "contractor_id": "…", "contractor_name": "PT Delta Force", "in_house": false }
  ]
}
```

**Tag unit utama (ditambahkan 2026-12-18, [PR #1732](https://github.com/oceaninov/phantom/pull/1732)):** `maintenance.compressor` berisi tag brand dan engine unit utama (`equipment_id`) saat ini, diambil dari `compressor_strategies` join `compressor_brand_tag_numbers` / `compressor_engine_tag_numbers`. Bernilai `null` kecuali `equipment_type = compressor` dan `equipment_id` terisi. Unit standby tidak mendapat tag. Nilainya mengikuti master, sehingga bisa berbeda dari `parts[].tag_id` yang tersimpan di project.

```json
"compressor": {
  "compressor_brand_tag_number_id": "be6d81e0-1e2b-4de6-9993-3756f15039f1",
  "compressor_brand_tag_number": "Tag A 001",
  "compressor_brand_tag_number_description": "Desc Comp A 001",
  "compressor_engine_tag_number_id": "0894fd4e-843c-47f0-8855-6c0b83daad28",
  "compressor_engine_tag_number": "Tag number 003",
  "compressor_engine_tag_number_description": "Desc Add enginee Tag 003"
}
```

Response update project juga memuat object ini karena mengembalikan detail.

### Dropdown contractor maintenance

`GET /api/v1/projects/maintenance-contractor-options?search=<opsional>`

- Item pertama selalu **In House** (`id: null`, `in_house: true`); jika dipilih, FE mengirim `*_in_house = true`.
- Berikutnya: contractor (unik, urut nama) dari kontrak yang belum dihapus, status apa pun, dengan `contracts.department_id` salah satu dari OPERATION & SURFACE FACILITIES, PHSS FIELD, TANJUNG FIELD, SANGATTA FIELD, SANGA SANGA FIELD.
- Pencocokan departemen case-insensitive dan mengabaikan spasi di awal/akhir.
- `search` mencari nama atau kode contractor, case-insensitive. In House tetap muncul jika cocok dengan kata kunci.

```json
[
  { "id": null, "name": "In House", "code": null, "in_house": true },
  { "id": "3ff82097-…", "name": "PT Delta Force", "code": "233666", "in_house": false }
]
```

Sumber opsi lain untuk form: compressor dari master compressor, tag number dari master `compressor_brand_tag_numbers` / `compressor_engine_tag_numbers` (endpoint yang sudah ada).

## Model data & migration

Migration `20261217032232_AddProjectMaintenanceEquipment` menambah 3 kolom nullable di `projects` dan dua tabel baru. Migration ini menggantikan `20261214020753_AddProjectCompressorMaintenance` yang belum pernah dijalankan. Id unit dan tag tidak diberi FK karena master-nya bergantung pada equipment; validasi dilakukan di service.

**Kolom baru di `projects`:**

| Kolom | Tipe | Isi |
|---|---|---|
| `maintenance_categories` | nvarchar(200) | kode dipisah koma, mis. `goh,retrofit` |
| `maintenance_type` | nvarchar(20) | kode tipe, compressor: `package` / `compressor` / `engine` |
| `maintenance_equipment_id` | uniqueidentifier | unit utama; compressor → `compressor_strategies.id` |

**Tabel baru `project_standby_equipments`:**

| Kolom | Tipe | Catatan |
|---|---|---|
| `id` | uniqueidentifier | PK, default newid() |
| `project_id` | uniqueidentifier | FK `projects.id`, on delete cascade |
| `equipment_id` | uniqueidentifier | unit standby (tanpa FK) |
| `created_at`, `created_by` | datetime, uniqueidentifier | |

Index: unique (`project_id`, `equipment_id`) dan index `equipment_id`.

**Tabel baru `project_maintenance_parts`:**

| Kolom | Tipe | Catatan |
|---|---|---|
| `id` | uniqueidentifier | PK, default newid() |
| `project_id` | uniqueidentifier | FK `projects.id`, on delete cascade |
| `part` | nvarchar(30) | kode part, compressor: `compressor` / `engine` |
| `tag_id` | uniqueidentifier | tag part (tanpa FK) |
| `contractor_id` | uniqueidentifier | `contractors.id`; null jika In House |
| `in_house` | bit | default 0 |
| `created_at`, `created_by` | datetime, uniqueidentifier | |

Index: unique (`project_id`, `part`). Baris standby dan part dihapus fisik dan diganti seluruhnya saat update.

Kode dan master per equipment ada di `ProjectsService.MaintenanceSpecs`. Menambah pump atau generator cukup dengan satu entri spec ditambah lookup master unit dan tag-nya, tanpa migration baru.

## Asumsi & pertanyaan terbuka

Satu hal sudah diputuskan: `contractor_id` saat save tidak dibatasi ke daftar dropdown (2026-12-14). Asumsi lain di bawah dipakai di implementasi dan belum dikonfirmasi.

- [ ] **Field wajib:** semua field opsional. Apakah maintenance category, maintenance type, dan compressor wajib untuk compressor_maintenance?
- [ ] **In House:** disimpan sebagai flag boolean terpisah, bukan nilai `"in_house"` di field contractor. Apakah FE setuju?
- [ ] **Field tidak sesuai tipe:** dikosongkan diam-diam, bukan ditolak 400.
- [ ] **Update parsial:** object tidak dikirim = nilai lama dipertahankan.
- [ ] **Plant:** compressor tidak dicek berada di plant yang sama dengan project.
- [ ] **Status kontrak:** dropdown contractor memakai kontrak status apa pun (di dev 122 dari 134 kontrak OSF masih draft). Perlu dibatasi ke approved?
- [ ] **Departemen field:** di dev hanya Operation & Surface Facilities yang punya kontrak; PHSS, Tanjung, Sangatta, dan Sanga Sanga belum teruji dengan data.
- [ ] **List & export project:** perlu menampilkan field ini?

## Rilis & pengujian

Implementasi ada di [PR #1674](https://github.com/oceaninov/phantom/pull/1674), yang bergantung pada sub category fasprod dari [PR #1671](https://github.com/oceaninov/phantom/pull/1671).

Urutan rilis:

1. Merge PR #1671 ke `phi-dev`.
2. Ganti base PR #1674 ke `phi-dev`, review, lalu merge.
3. Jalankan DDL `migrations-20261217-project-maintenance-equipment.sql` (idempotent, mengisi `__EFMigrationsHistory`) sebelum deploy BE.
4. Deploy BE, lalu FE.

Status pengujian (2026-12-14):

| Cek | Hasil |
|---|---|
| Build WebApi | lolos |
| Unit test aturan field + test kategori fasprod/WLI | 62 lolos |
| Query dropdown contractor setara di dev | 6 contractor dari Operation & Surface Facilities |
| DDL di dev | belum dijalankan |
| Uji end-to-end endpoint | belum |

Skenario uji end-to-end:

- [ ] Create project compressor_maintenance tipe package dengan semua field, lalu cek detail.
- [ ] Tipe compressor: engine tag dan contractor engine kosong di detail.
- [ ] In House + contractor_id → 400.
- [ ] Standby berisi compressor utama → 400.
- [ ] Update tanpa object `compressor_maintenance` → nilai lama tetap.
- [ ] Ganti sub category ke fasprod → semua field dan standby terhapus.
- [ ] Dropdown contractor dengan dan tanpa `search`.

# Rotating Maintenance ( M035 , M036)

Source: Figma file "PHI - Latest Design", page "Field Sprint 5".
Figma layer: [Rotating Maintenance ( M035 , M036)](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=23809-21771)
Captured: 2026-12-14 with the Figma MCP. Frame order follows the canvas (top to bottom, then left to right).

## Overview (flow arrows as drawn in Figma)

![Overview](02%20-%20Rotating%20Maintenance%20%28%20M035%20%2C%20M036%29/00%20-%20Overview.png)

## Flow

The layer has 9 connector arrows. 9 arrows connect two screens. The list shows each arrow as `from → to`.

- Compressor Strategy / 01 List Code Warna → Compressor Strategy / 03 Card/C2700 Engine OH
- Compressor Strategy / 02 Compressor Management - Strategy (1 Tahun) → Compressor Strategy / 04 Compressor Management - Strategy (1 Tahun)
- Compressor Strategy / 02 Compressor Management - Strategy (1 Tahun) → Compressor Strategy / 07 Compressor Management - Strategy (1 Tahun)
- Compressor Strategy / 02 Compressor Management - Strategy (1 Tahun) → Compressor Strategy / 08 Compressor Management - Strategy (2 Tahun - Plan & Actual)
- Compressor Strategy / 04 Compressor Management - Strategy (1 Tahun) → Compressor Strategy / 05 Compressor Management - Strategy (2 Tahun)
- Compressor Strategy / 05 Compressor Management - Strategy (2 Tahun) → Compressor Strategy / 06 Compressor Management - Strategy (2 Tahun - Hover Related)
- Compressor Strategy / 05 Compressor Management - Strategy (2 Tahun) → Compressor Strategy / 10 Compressor Management - Strategy (2 Tahun - Hover Package)
- Compressor Strategy / 08 Compressor Management - Strategy (2 Tahun - Plan & Actual) → Compressor Strategy / 09 Compressor Management - Strategy (2 Tahun - Plan & Actual) — *EXAMPLE  POPOVER CONDITON*
- Compressor Strategy / 08 Compressor Management - Strategy (2 Tahun - Plan & Actual) → Compressor Strategy / 11 Compressor Management - Strategy (2 Tahun - Plan & Actual) — *EXAMPLE  POPOVER CONDITON ACTUAL & PLAN ACTIVE (Package)*

```mermaid
flowchart LR
  n1["Compressor Strategy / 01 List Code Warna"] --> n2["Compressor Strategy / 03 Card/C2700 Engine OH"]
  n3["Compressor Strategy / 02 Compressor Management - Strategy (1 Tahun)"] --> n4["Compressor Strategy / 04 Compressor Management - Strategy (1 Tahun)"]
  n3["Compressor Strategy / 02 Compressor Management - Strategy (1 Tahun)"] --> n5["Compressor Strategy / 07 Compressor Management - Strategy (1 Tahun)"]
  n3["Compressor Strategy / 02 Compressor Management - Strategy (1 Tahun)"] --> n6["Compressor Strategy / 08 Compressor Management - Strategy (2 Tahun - Plan & Actual)"]
  n4["Compressor Strategy / 04 Compressor Management - Strategy (1 Tahun)"] --> n7["Compressor Strategy / 05 Compressor Management - Strategy (2 Tahun)"]
  n7["Compressor Strategy / 05 Compressor Management - Strategy (2 Tahun)"] --> n8["Compressor Strategy / 06 Compressor Management - Strategy (2 Tahun - Hover Related)"]
  n7["Compressor Strategy / 05 Compressor Management - Strategy (2 Tahun)"] --> n9["Compressor Strategy / 10 Compressor Management - Strategy (2 Tahun - Hover Package)"]
  n6["Compressor Strategy / 08 Compressor Management - Strategy (2 Tahun - Plan & Actual)"] -- "EXAMPLE  POPOVER CONDITON" --> n10["Compressor Strategy / 09 Compressor Management - Strategy (2 Tahun - Plan & Actual)"]
  n6["Compressor Strategy / 08 Compressor Management - Strategy (2 Tahun - Plan & Actual)"] -- "EXAMPLE  POPOVER CONDITON ACTUAL & PLAN ACTIVE (Package)" --> n11["Compressor Strategy / 11 Compressor Management - Strategy (2 Tahun - Plan & Actual)"]
```

## Screens

### Compressor Strategy

Figma: [Compressor Strategy](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=23809-21772)

![CompressorStrategy](img/
RotatingMaintenance(035,N036)/Compressor%20Strategy/00%20-%20Overview.png))

**01 - List Code Warna** (509×140) · [Figma](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=23926-159501)

![[Sprint5/img/02 - Rotating Maintenance - M035, M036/CompressorStrategy/01 - List Code Warna.png|List Code Warna]]

**02 - Compressor Management - Strategy (1 Tahun)** (1764×1573) · [Figma](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=23809-22454)

![[Sprint5/img/02 - Rotating Maintenance - M035, M036/CompressorStrategy/02 - Compressor Management - Strategy - 1 Tahun.png|Compressor Management - Strategy (1 Tahun)]]

> 💬 **ardi.satia**: sesuai dengan kom sprint 4, jika pilihan single year maka [year] - [year]
> 💬 **Indana Rishi**: warna untuk data2 C2700, C1500 ini based on apa ya? gaada di legend

**03 - Card/C2700 Engine OH** (377×102) · [Figma](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=24077-98306)

![[Sprint5/img/02 - Rotating Maintenance - M035, M036/CompressorStrategy/03 - Card C2700 Engine OH.png|Card/C2700 Engine OH]]

**04 - Compressor Management - Strategy (1 Tahun)** (1764×1573) · [Figma](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=23809-22900)

![[Sprint5/img/02 - Rotating Maintenance - M035, M036/CompressorStrategy/04 - Compressor Management - Strategy - 1 Tahun.png|Compressor Management - Strategy (1 Tahun)]]

**05 - Compressor Management - Strategy (2 Tahun)** (1764×1543) · [Figma](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=23809-21773)

![[Sprint5/img/02 - Rotating Maintenance - M035, M036/CompressorStrategy/05 - Compressor Management - Strategy - 2 Tahun.png|Compressor Management - Strategy (2 Tahun)]]

**06 - Compressor Management - Strategy (2 Tahun - Hover Related)** (1764×1543) · [Figma](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=23809-23402)

![[Sprint5/img/02 - Rotating Maintenance - M035, M036/CompressorStrategy/06 - Compressor Management - Strategy - 2 Tahun - Hover Related.png|Compressor Management - Strategy (2 Tahun - Hover Related)]]

**07 - Compressor Management - Strategy (1 Tahun)** (1764×1475) · [Figma](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=23817-47482)

![[Sprint5/img/02 - Rotating Maintenance - M035, M036/CompressorStrategy/07 - Compressor Management - Strategy - 1 Tahun.png|Compressor Management - Strategy (1 Tahun)]]

**08 - Compressor Management - Strategy (2 Tahun - Plan & Actual)** (1764×1475) · [Figma](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=23809-24953)

![[Sprint5/img/02 - Rotating Maintenance - M035, M036/CompressorStrategy/08 - Compressor Management - Strategy - 2 Tahun - Plan & Actual.png|Compressor Management - Strategy (2 Tahun - Plan & Actual)]]

**09 - Compressor Management - Strategy (2 Tahun - Plan & Actual)** (1764×1475) · [Figma](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=23809-25369)

![[Sprint5/img/02 - Rotating Maintenance - M035, M036/CompressorStrategy/09 - Compressor Management - Strategy - 2 Tahun - Plan & Actual.png|Compressor Management - Strategy (2 Tahun - Plan & Actual)]]

**10 - Compressor Management - Strategy (2 Tahun - Hover Package)** (1764×1543) · [Figma](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=23809-24168)

![[Sprint5/img/02 - Rotating Maintenance - M035, M036/CompressorStrategy/10 - Compressor Management - Strategy - 2 Tahun - Hover Package.png|Compressor Management - Strategy (2 Tahun - Hover Package)]]

**11 - Compressor Management - Strategy (2 Tahun - Plan & Actual)** (1764×1475) · [Figma](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=23809-25834)

![[Sprint5/img/02 - Rotating Maintenance - M035, M036/CompressorStrategy/11 - Compressor Management - Strategy - 2 Tahun - Plan & Actual.png|Compressor Management - Strategy (2 Tahun - Plan & Actual)]]

**12 - image 368** (758×664) · [Figma](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=23984-242139)

![[Sprint5/img/02 - Rotating Maintenance - M035, M036/CompressorStrategy/12 - image 368.png|image 368]]

### Drop Down List

Figma: [Drop Down List](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=23809-26404)

![Drop Down List overview](02%20-%20Rotating%20Maintenance%20%28%20M035%20%2C%20M036%29/Drop%20Down%20List/00%20-%20Overview.png)

**01 - Dropdown - Maintenance** (368×340) · [Figma](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=23809-26522)

![[Sprint5/img/02 - Rotating Maintenance - M035, M036/Drop Down List/01 - Dropdown - Maintenance.png|Dropdown - Maintenance]]

**02 - Dropdown - Plant** (322×244) · [Figma](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=23809-26552)

![[Sprint5/img/02 - Rotating Maintenance - M035, M036/Drop Down List/02 - Dropdown - Plant.png|Dropdown - Plant]]

**03 - Frame 1171277130** (213×33) · [Figma](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=23809-26518)

![[Sprint5/img/02 - Rotating Maintenance - M035, M036/Drop Down List/03 - Frame 1171277130.png|Frame 1171277130]]

**04 - Dropdown - Ownership** (356×212) · [Figma](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=23809-26573)

![[Sprint5/img/02 - Rotating Maintenance - M035, M036/Drop Down List/04 - Dropdown - Ownership.png|Dropdown - Ownership]]

#### Detail OH

Figma: [Detail OH](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=23809-26405)

![Detail OH overview](02%20-%20Rotating%20Maintenance%20%28%20M035%20%2C%20M036%29/Drop%20Down%20List/Detail%20OH/00%20-%20Overview.png)

**01 - Dropdown - Detail OH (Compressor)** (347×212) · [Figma](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=23809-26406)

![[Sprint5/img/02 - Rotating Maintenance - M035, M036/Drop Down List/Detail OH/01 - Dropdown - Detail OH - Compressor.png|Dropdown - Detail OH (Compressor)]]

**02 - Dropdown - Detail OH (Pump)** (347×276) · [Figma](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=23809-26423)

![[Sprint5/img/02 - Rotating Maintenance - M035, M036/Drop Down List/Detail OH/02 - Dropdown - Detail OH - Pump.png|Dropdown - Detail OH (Pump)]]

**03 - Dropdown - Detail OH (Generator)** (347×276) · [Figma](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=23809-26446)

![[Sprint5/img/02 - Rotating Maintenance - M035, M036/Drop Down List/Detail OH/03 - Dropdown - Detail OH - Generator.png|Dropdown - Detail OH (Generator)]]

#### System

Figma: [System](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=23809-26469)

![System overview](02%20-%20Rotating%20Maintenance%20%28%20M035%20%2C%20M036%29/Drop%20Down%20List/System/00%20-%20Overview.png)

**01 - Dropdown - System (Compressor)** (336×276) · [Figma](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=23809-26470)

![[Sprint5/img/02 - Rotating Maintenance - M035, M036/Drop Down List/System/01 - Dropdown - System - Compressor.png|Dropdown - System (Compressor)]]

**02 - Dropdown - System (Pump)** (336×276) · [Figma](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=23809-26494)

![[Sprint5/img/02 - Rotating Maintenance - M035, M036/Drop Down List/System/02 - Dropdown - System - Pump.png|Dropdown - System (Pump)]]

### Pump Strategy

Figma: [Pump Strategy](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=23809-47054)

![Pump Strategy overview](02%20-%20Rotating%20Maintenance%20%28%20M035%20%2C%20M036%29/Pump%20Strategy/00%20-%20Overview.png)

**01 - Dev Notes** (390×273) · [Figma](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=24077-98325)

![[Sprint5/img/02 - Rotating Maintenance - M035, M036/Pump Strategy/01 - Dev Notes.png|Dev Notes]]

**02 - Pump Management - Strategy (1 Tahun)** (1764×1219) · [Figma](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=23851-92125)

![[Sprint5/img/02 - Rotating Maintenance - M035, M036/Pump Strategy/02 - Pump Management - Strategy - 1 Tahun.png|Pump Management - Strategy (1 Tahun)]]

**03 - Pump Management - Strategy (2 Tahun)** (1764×1435) · [Figma](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=23955-161705)

![[Sprint5/img/02 - Rotating Maintenance - M035, M036/Pump Strategy/03 - Pump Management - Strategy - 2 Tahun.png|Pump Management - Strategy (2 Tahun)]]

**04 - Pump Management - Strategy (2 Tahun - Hover Related)** (1764×1435) · [Figma](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=23955-162207)

![[Sprint5/img/02 - Rotating Maintenance - M035, M036/Pump Strategy/04 - Pump Management - Strategy - 2 Tahun - Hover Related.png|Pump Management - Strategy (2 Tahun - Hover Related)]]

**05 - Pump Popover - Package OH (Actual)** (620×426) · [Figma](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=24113-106421)

![[Sprint5/img/02 - Rotating Maintenance - M035, M036/Pump Strategy/05 - Pump Popover - Package OH - Actual.png|Pump Popover - Package OH (Actual)]]

**06 - Pump Popover - Package OH Pump + Gas Engine (Actual)** (620×426) · [Figma](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=24113-107314)

![[Sprint5/img/02 - Rotating Maintenance - M035, M036/Pump Strategy/06 - Pump Popover - Package OH Pump + Gas Engine - Actual.png|Pump Popover - Package OH Pump + Gas Engine (Actual)]]

**07 - Pump Popover - Package OH Pump + Diesel Engine (Actual)** (620×426) · [Figma](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=24113-107380)

![[Sprint5/img/02 - Rotating Maintenance - M035, M036/Pump Strategy/07 - Pump Popover - Package OH Pump + Diesel Engine - Actual.png|Pump Popover - Package OH Pump + Diesel Engine (Actual)]]

**08 - Pump Popover - Package OH (Plan & Actual)** (620×448) · [Figma](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=24113-107622)

![[Sprint5/img/02 - Rotating Maintenance - M035, M036/Pump Strategy/08 - Pump Popover - Package OH - Plan & Actual.png|Pump Popover - Package OH (Plan & Actual)]]

**09 - Pump Popover - Package OH Pump + Gas Engine (Plan & Actual)** (620×448) · [Figma](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=24113-107465)

![[Sprint5/img/02 - Rotating Maintenance - M035, M036/Pump Strategy/09 - Pump Popover - Package OH Pump + Gas Engine - Plan & Actual.png|Pump Popover - Package OH Pump + Gas Engine (Plan & Actual)]]

**10 - Pump Popover - Package OH Pump + Diesel Engine (Plan & Actual)** (620×448) · [Figma](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=24113-107534)

![[Sprint5/img/02 - Rotating Maintenance - M035, M036/Pump Strategy/10 - Pump Popover - Package OH Pump + Diesel Engine - Plan & Actual.png|Pump Popover - Package OH Pump + Diesel Engine (Plan & Actual)]]

### Generator Strategy

Figma: [Generator Strategy](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=23809-47055)

![Generator Strategy overview](02%20-%20Rotating%20Maintenance%20%28%20M035%20%2C%20M036%29/Generator%20Strategy/00%20-%20Overview.png)

**01 - Generator Management - Strategy (1 Tahun)** (1764×1219) · [Figma](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=23865-92827)

![[Sprint5/img/02 - Rotating Maintenance - M035, M036/Generator Strategy/01 - Generator Management - Strategy - 1 Tahun.png|Generator Management - Strategy (1 Tahun)]]

**02 - Generator Management - Strategy (2 Tahun)** (1764×1218) · [Figma](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=23865-93947)

![[Sprint5/img/02 - Rotating Maintenance - M035, M036/Generator Strategy/02 - Generator Management - Strategy - 2 Tahun.png|Generator Management - Strategy (2 Tahun)]]

**03 - Dev Notes** (390×158) · [Figma](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=23865-94945)

![[Sprint5/img/02 - Rotating Maintenance - M035, M036/Generator Strategy/03 - Dev Notes.png|Dev Notes]]

**04 - Generator Management - Strategy (2 Tahun - Hover Related)** (1764×1218) · [Figma](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=23955-164205)

![[Sprint5/img/02 - Rotating Maintenance - M035, M036/Generator Strategy/04 - Generator Management - Strategy - 2 Tahun - Hover Related.png|Generator Management - Strategy (2 Tahun - Hover Related)]]

**05 - Generator Popover - Package OH (Actual)** (620×426) · [Figma](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=24113-107047)

![[Sprint5/img/02 - Rotating Maintenance - M035, M036/Generator Strategy/05 - Generator Popover - Package OH - Actual.png|Generator Popover - Package OH (Actual)]]

**06 - Generator Popover - Package OH Generator + Gas Engine (Actual)** (620×426) · [Figma](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=24113-108003)

![[Sprint5/img/02 - Rotating Maintenance - M035, M036/Generator Strategy/06 - Generator Popover - Package OH Generator + Gas Engine - Actual.png|Generator Popover - Package OH Generator + Gas Engine (Actual)]]

**07 - Generator Popover - Package OH Generator + Diesel Engine (Actual)** (620×426) · [Figma](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=24113-108069)

![[Sprint5/img/02 - Rotating Maintenance - M035, M036/Generator Strategy/07 - Generator Popover - Package OH Generator + Diesel Engine - Actual.png|Generator Popover - Package OH Generator + Diesel Engine (Actual)]]

**01 - Generator Popover - Package OH (Plan & Actual)** (620×448) · [Figma](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=24113-108154)

![[Sprint5/img/02 - Rotating Maintenance - M035, M036/01 - Generator Popover - Package OH - Plan & Actual.png|Generator Popover - Package OH (Plan & Actual)]]

**02 - Generator Popover - Package OH Generator + Gas Engine (Plan & Actual)** (620×448) · [Figma](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=24113-108223)

![[Sprint5/img/02 - Rotating Maintenance - M035, M036/02 - Generator Popover - Package OH Generator + Gas Engine - Plan & Actual.png|Generator Popover - Package OH Generator + Gas Engine (Plan & Actual)]]

**03 - Generator Popover - Package OH Generator + Diesel Engine (Plan & Actual)** (620×448) · [Figma](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=24113-108292)

![[Sprint5/img/02 - Rotating Maintenance - M035, M036/03 - Generator Popover - Package OH Generator + Diesel Engine - Plan & Actual.png|Generator Popover - Package OH Generator + Diesel Engine (Plan & Actual)]]

## Open Figma comments on this layer

- **Nanzzz**: Simple schedule condition 1. Compressor
- **Rinaldy**: redirect ke dashboard project <working area>/ABO

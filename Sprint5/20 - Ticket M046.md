# Ticket M046

Source: Figma file "PHI - Latest Design", page "Field Sprint 5".
Figma layer: [Ticket M046](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=24351-150827)
Captured: 2026-12-14 with the Figma MCP. Updated: 2026-12-15 (new Master Data frames, new overview). Frame order follows the canvas (top to bottom, then left to right).

## Overview (flow arrows as drawn in Figma)

![[Sprint5/img/20 - Ticket M046/00 - Overview.png|Overview]]

## Flow

The layer has 21 connector arrows. 20 arrows connect two screens. The list shows each arrow as `from → to`.

- Compressor Monitoring / 02 Compressor Strategy → Compressor Monitoring / 03 Add New Plant — *Add new plant*
- Compressor Monitoring / 03 Add New Plant → Compressor Monitoring / 04 Confirm New Plant — *CONFIRM*
- Compressor Monitoring / 05 Compressor Monitoring → Compressor Monitoring / 06 Add New Compressor — *Add new COMPRESSOR*
- Compressor Monitoring / 06 Add New Compressor → Compressor Monitoring / 07 Confirm New Compressor — *CONFIRM new compressor*
- Compressor Monitoring / 08 Detail Compresor → Compressor Monitoring / 10 Update Connection -> Add, Empty State — *UPDATE Connection*
- Compressor Monitoring / 10 Update Connection -> Add, Empty State → Compressor Monitoring / 12 Update Connection -> Add Predecessor: Well
- Compressor Monitoring / 10 Update Connection -> Add, Empty State → Compressor Monitoring / 13 Update Connection -> Add Successor: Well
- Compressor Monitoring / 23 Schematic & Planning -> Compressor Strategy View → Compressor Monitoring / 27 Schematic & Planning -> Add Compressor — *ADD COMPRESSOR*
- Compressor Monitoring / 25 Compressor Added → Compressor Monitoring / 28 Update Compressor Planning — *UPDATE COMPRESSOR PLAN*
- Compressor Monitoring / 28 Update Compressor Planning → Compressor Monitoring / 30 Showcase (with chart) — *COMPRESSOR PLANNING UPDATED*
- Pump Monitoring / 02 Compressor Strategy → Pump Monitoring / 03 Add New Plant — *Add new plant*
- Pump Monitoring / 03 Add New Plant → Pump Monitoring / 04 Confirm New Plant — *CONFIRM*
- Pump Monitoring / 05 Compressor Monitoring → Pump Monitoring / 06 Add New Compressor — *Add new PUMP*
- Pump Monitoring / 06 Add New Compressor → Pump Monitoring / 07 Confirm New Compressor — *CONFIRM new PUMP*
- Pump Monitoring / 10 Update Connection -> Add, Empty State → Pump Monitoring / 12 Update Connection -> Add Predecessor: Well
- Pump Monitoring / 10 Update Connection -> Add, Empty State → Pump Monitoring / 13 Update Connection -> Add Successor: Well
- Generator Monitoring / 02 Compressor Strategy → Generator Monitoring / 03 Add New Plant — *Add new plant*
- Generator Monitoring / 03 Add New Plant → Generator Monitoring / 04 Confirm New Plant — *CONFIRM*
- Generator Monitoring / 10 Update Connection -> Add, Empty State → Generator Monitoring / 12 Update Connection -> Add Predecessor: Well
- Generator Monitoring / 10 Update Connection -> Add, Empty State → Generator Monitoring / 13 Update Connection -> Add Successor: Well
- 1 arrows have a free end (not attached to a screen): UPDATE DATA COMPRESSOR

```mermaid
flowchart LR
  n1["Compressor Monitoring / 02 Compressor Strategy"] -- "Add new plant" --> n2["Compressor Monitoring / 03 Add New Plant"]
  n2["Compressor Monitoring / 03 Add New Plant"] -- "CONFIRM" --> n3["Compressor Monitoring / 04 Confirm New Plant"]
  n4["Compressor Monitoring / 05 Compressor Monitoring"] -- "Add new COMPRESSOR" --> n5["Compressor Monitoring / 06 Add New Compressor"]
  n5["Compressor Monitoring / 06 Add New Compressor"] -- "CONFIRM new compressor" --> n6["Compressor Monitoring / 07 Confirm New Compressor"]
  n7["Compressor Monitoring / 08 Detail Compresor"] -- "UPDATE Connection" --> n8["Compressor Monitoring / 10 Update Connection -> Add, Empty State"]
  n8["Compressor Monitoring / 10 Update Connection -> Add, Empty State"] --> n9["Compressor Monitoring / 12 Update Connection -> Add Predecessor: Well"]
  n8["Compressor Monitoring / 10 Update Connection -> Add, Empty State"] --> n10["Compressor Monitoring / 13 Update Connection -> Add Successor: Well"]
  n11["Compressor Monitoring / 23 Schematic & Planning -> Compressor Strategy View"] -- "ADD COMPRESSOR" --> n12["Compressor Monitoring / 27 Schematic & Planning -> Add Compressor"]
  n13["Compressor Monitoring / 25 Compressor Added"] -- "UPDATE COMPRESSOR PLAN" --> n14["Compressor Monitoring / 28 Update Compressor Planning"]
  n14["Compressor Monitoring / 28 Update Compressor Planning"] -- "COMPRESSOR PLANNING UPDATED" --> n15["Compressor Monitoring / 30 Showcase (with chart)"]
  n16["Pump Monitoring / 02 Compressor Strategy"] -- "Add new plant" --> n17["Pump Monitoring / 03 Add New Plant"]
  n17["Pump Monitoring / 03 Add New Plant"] -- "CONFIRM" --> n18["Pump Monitoring / 04 Confirm New Plant"]
  n19["Pump Monitoring / 05 Compressor Monitoring"] -- "Add new PUMP" --> n20["Pump Monitoring / 06 Add New Compressor"]
  n20["Pump Monitoring / 06 Add New Compressor"] -- "CONFIRM new PUMP" --> n21["Pump Monitoring / 07 Confirm New Compressor"]
  n22["Pump Monitoring / 10 Update Connection -> Add, Empty State"] --> n23["Pump Monitoring / 12 Update Connection -> Add Predecessor: Well"]
  n22["Pump Monitoring / 10 Update Connection -> Add, Empty State"] --> n24["Pump Monitoring / 13 Update Connection -> Add Successor: Well"]
  n25["Generator Monitoring / 02 Compressor Strategy"] -- "Add new plant" --> n26["Generator Monitoring / 03 Add New Plant"]
  n26["Generator Monitoring / 03 Add New Plant"] -- "CONFIRM" --> n27["Generator Monitoring / 04 Confirm New Plant"]
  n28["Generator Monitoring / 10 Update Connection -> Add, Empty State"] --> n29["Generator Monitoring / 12 Update Connection -> Add Predecessor: Well"]
  n28["Generator Monitoring / 10 Update Connection -> Add, Empty State"] --> n30["Generator Monitoring / 13 Update Connection -> Add Successor: Well"]
```

## Screens

### Compressor Monitoring

Figma: [Compressor Monitoring](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=23880-61869)

![[Sprint5/img/20 - Ticket M046/Compressor Monitoring/00 - Overview.png|Compressor Monitoring overview]]

**01 - Plant Management Dashboard** (1440×1087) · [Figma](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=23880-61870)

![[Sprint5/img/20 - Ticket M046/Compressor Monitoring/01 - Plant Management Dashboard.png|Plant Management Dashboard]]

**02 - Compressor Strategy** (1440×1024) · [Figma](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=23880-62274)

![[Sprint5/img/20 - Ticket M046/Compressor Monitoring/02 - Compressor Strategy.png|Compressor Strategy]]

**03 - Add New Plant** (1440×1024) · [Figma](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=23880-62450)

![[Sprint5/img/20 - Ticket M046/Compressor Monitoring/03 - Add New Plant.png|Add New Plant]]

**04 - Confirm New Plant** (1440×1024) · [Figma](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=23880-62646)

![[Sprint5/img/20 - Ticket M046/Compressor Monitoring/04 - Confirm New Plant.png|Confirm New Plant]]

#### Update Data Compressor

Figma: [Update Data Compressor](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=23880-71623)

![[Sprint5/img/20 - Ticket M046/Compressor Monitoring/Update Data Compressor/00 - Overview.png|Update Data Compressor overview]]

**01 - Update Periodic Data Compressor** (1440×1149) · [Figma](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=24092-104791)

![[Sprint5/img/20 - Ticket M046/Compressor Monitoring/Update Data Compressor/01 - Update Periodic Data Compressor.png|Update Periodic Data Compressor]]

**02 - Update Periodic Data Enggine** (1440×1149) · [Figma](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=24092-105530)

![[Sprint5/img/20 - Ticket M046/Compressor Monitoring/Update Data Compressor/02 - Update Periodic Data Enggine.png|Update Periodic Data Enggine]]

**05 - Compressor Monitoring** (1440×974) · [Figma](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=23880-62873)

![[Sprint5/img/20 - Ticket M046/Compressor Monitoring/05 - Compressor Monitoring.png|Compressor Monitoring]]

**06 - Add New Compressor** (1440×1068) · [Figma](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=23880-63144)

![[Sprint5/img/20 - Ticket M046/Compressor Monitoring/06 - Add New Compressor.png|Add New Compressor]]

**07 - Confirm New Compressor** (1440×1068) · [Figma](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=23880-63465)

![[Sprint5/img/20 - Ticket M046/Compressor Monitoring/07 - Confirm New Compressor.png|Confirm New Compressor]]

**08 - Detail Compresor** (1440×3370) · [Figma](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=23880-63829)

![[Sprint5/img/20 - Ticket M046/Compressor Monitoring/08 - Detail Compresor.png|Detail Compresor]]

**09 - Detail Compresor** (1440×1355) · [Figma](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=23880-64509)

![[Sprint5/img/20 - Ticket M046/Compressor Monitoring/09 - Detail Compresor.png|Detail Compresor]]

**10 - Update Connection -> Add, Empty State** (1440×1080) · [Figma](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=23880-65191)

![[Sprint5/img/20 - Ticket M046/Compressor Monitoring/10 - Update Connection - Add, Empty State.png|Update Connection -> Add, Empty State]]

**11 - Add New Compressor** (1440×1068) · [Figma](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=24335-130393)

![[Sprint5/img/20 - Ticket M046/Compressor Monitoring/11 - Add New Compressor.png|Add New Compressor]]

**12 - Update Connection -> Add Predecessor: Well** (1440×1080) · [Figma](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=23880-65841)

![[Sprint5/img/20 - Ticket M046/Compressor Monitoring/12 - Update Connection - Add Predecessor Well.png|Update Connection -> Add Predecessor: Well]]

**13 - Update Connection -> Add Successor: Well** (1440×1080) · [Figma](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=23880-68378)

![[Sprint5/img/20 - Ticket M046/Compressor Monitoring/13 - Update Connection - Add Successor Well.png|Update Connection -> Add Successor: Well]]

**14 - Update Connection -> Add Predecessor: Compressor** (1440×1080) · [Figma](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=23880-66476)

![[Sprint5/img/20 - Ticket M046/Compressor Monitoring/14 - Update Connection - Add Predecessor Compressor.png|Update Connection -> Add Predecessor: Compressor]]

**15 - Update Connection -> Add Successor: Compressor** (1440×1080) · [Figma](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=23880-69013)

![[Sprint5/img/20 - Ticket M046/Compressor Monitoring/15 - Update Connection - Add Successor Compressor.png|Update Connection -> Add Successor: Compressor]]

**16 - Update Connection -> Add Predecessor: Entity** (1440×1080) · [Figma](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=23880-67110)

![[Sprint5/img/20 - Ticket M046/Compressor Monitoring/16 - Update Connection - Add Predecessor Entity.png|Update Connection -> Add Predecessor: Entity]]

**17 - Update Connection -> Add Successor: Entity** (1440×1080) · [Figma](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=23880-69647)

![[Sprint5/img/20 - Ticket M046/Compressor Monitoring/17 - Update Connection - Add Successor Entity.png|Update Connection -> Add Successor: Entity]]

**18 - Update Connection -> Add Predecessor: Others** (1440×1080) · [Figma](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=23880-67744)

![[Sprint5/img/20 - Ticket M046/Compressor Monitoring/18 - Update Connection - Add Predecessor Others.png|Update Connection -> Add Predecessor: Others]]

**19 - Update Connection -> Add Successor: Others** (1440×1080) · [Figma](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=23880-70281)

![[Sprint5/img/20 - Ticket M046/Compressor Monitoring/19 - Update Connection - Add Successor Others.png|Update Connection -> Add Successor: Others]]

**20 - Update Connection -> Connection added** (1440×1080) · [Figma](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=23880-70915)

![[Sprint5/img/20 - Ticket M046/Compressor Monitoring/20 - Update Connection - Connection added.png|Update Connection -> Connection added]]

### Compressor Monitoring

Figma: [Compressor Monitoring](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=23880-73140)

![[Sprint5/img/20 - Ticket M046/Compressor Monitoring/00 - Overview 2.png|Compressor Monitoring overview]]

**21 - Compressor Strategy** (1440×1024) · [Figma](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=23880-76944)

![[Sprint5/img/20 - Ticket M046/Compressor Monitoring/21 - Compressor Strategy.png|Compressor Strategy]]

**22 - Schematic & Planning -> Schematic View** (1440×1024) · [Figma](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=23880-73141)

![[Sprint5/img/20 - Ticket M046/Compressor Monitoring/22 - Schematic & Planning - Schematic View.png|Schematic & Planning -> Schematic View]]

**23 - Schematic & Planning -> Compressor Strategy View** (1440×1024) · [Figma](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=23880-73824)

![[Sprint5/img/20 - Ticket M046/Compressor Monitoring/23 - Schematic & Planning - Compressor Strategy View.png|Schematic & Planning -> Compressor Strategy View]]

**24 - Upload LTP** (1440×1024) · [Figma](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=23880-75380)

![[Sprint5/img/20 - Ticket M046/Compressor Monitoring/24 - Upload LTP.png|Upload LTP]]

**25 - Compressor Added** (1440×1024) · [Figma](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=23880-75894)

![[Sprint5/img/20 - Ticket M046/Compressor Monitoring/25 - Compressor Added.png|Compressor Added]]

**26 - Schematic & Planning -> Schematic View (Table)** (1440×1024) · [Figma](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=23880-73705)

![[Sprint5/img/20 - Ticket M046/Compressor Monitoring/26 - Schematic & Planning - Schematic View - Table.png|Schematic & Planning -> Schematic View (Table)]]

**27 - Schematic & Planning -> Add Compressor** (1440×1024) · [Figma](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=23880-74336)

![[Sprint5/img/20 - Ticket M046/Compressor Monitoring/27 - Schematic & Planning - Add Compressor.png|Schematic & Planning -> Add Compressor]]

**28 - Update Compressor Planning** (1440×1024) · [Figma](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=23880-76406)

![[Sprint5/img/20 - Ticket M046/Compressor Monitoring/28 - Update Compressor Planning.png|Update Compressor Planning]]

**29 - image 277** (777×379) · [Figma](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=23880-76943)

![[Sprint5/img/20 - Ticket M046/Compressor Monitoring/29 - image 277.png|image 277]]

**30 - Showcase (with chart)** (1440×1024) · [Figma](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=23880-74868)

![[Sprint5/img/20 - Ticket M046/Compressor Monitoring/30 - Showcase - with chart.png|Showcase (with chart)]]

### Pump Monitoring

Figma: [Pump Monitoring](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=23880-91199)

![[Sprint5/img/20 - Ticket M046/Pump Monitoring/00 - Overview.png|Pump Monitoring overview]]

**01 - Plant Management Dashboard** (1440×1087) · [Figma](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=23880-91200)

![[Sprint5/img/20 - Ticket M046/Pump Monitoring/01 - Plant Management Dashboard.png|Plant Management Dashboard]]

**02 - Compressor Strategy** (1440×1024) · [Figma](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=23880-91604)

![[Sprint5/img/20 - Ticket M046/Pump Monitoring/02 - Compressor Strategy.png|Compressor Strategy]]

**03 - Add New Plant** (1440×1024) · [Figma](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=23880-91771)

![[Sprint5/img/20 - Ticket M046/Pump Monitoring/03 - Add New Plant.png|Add New Plant]]

**04 - Confirm New Plant** (1440×1024) · [Figma](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=23880-91958)

![[Sprint5/img/20 - Ticket M046/Pump Monitoring/04 - Confirm New Plant.png|Confirm New Plant]]

#### Update Data Compressor

Figma: [Update Data Compressor](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=23880-99571)

![[Sprint5/img/20 - Ticket M046/Pump Monitoring/Update Data Compressor/00 - Overview.png|Update Data Compressor overview]]

**01 - Update Periodic Data Compressor** (1440×1149) · [Figma](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=24092-107201)

![[Sprint5/img/20 - Ticket M046/Pump Monitoring/Update Data Compressor/01 - Update Periodic Data Compressor.png|Update Periodic Data Compressor]]

**02 - Update Periodic Data Enggine** (1440×1149) · [Figma](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=24092-107940)

![[Sprint5/img/20 - Ticket M046/Pump Monitoring/Update Data Compressor/02 - Update Periodic Data Enggine.png|Update Periodic Data Enggine]]

**05 - Compressor Monitoring** (1440×974) · [Figma](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=23880-92176)

![[Sprint5/img/20 - Ticket M046/Pump Monitoring/05 - Compressor Monitoring.png|Compressor Monitoring]]

**06 - Add New Compressor** (1440×1068) · [Figma](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=23880-92447)

![[Sprint5/img/20 - Ticket M046/Pump Monitoring/06 - Add New Compressor.png|Add New Compressor]]

**07 - Confirm New Compressor** (1440×1068) · [Figma](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=23880-92770)

![[Sprint5/img/20 - Ticket M046/Pump Monitoring/07 - Confirm New Compressor.png|Confirm New Compressor]]

**08 - Detail Pump** (1440×3370) · [Figma](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=23880-101082)

![[Sprint5/img/20 - Ticket M046/Pump Monitoring/08 - Detail Pump.png|Detail Pump]]

**09 - More Info -> Snapshot** (1440×1355) · [Figma](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=23880-101762)

![[Sprint5/img/20 - Ticket M046/Pump Monitoring/09 - More Info - Snapshot.png|More Info -> Snapshot]]

**10 - Update Connection -> Add, Empty State** (1440×1080) · [Figma](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=23880-93140)

![[Sprint5/img/20 - Ticket M046/Pump Monitoring/10 - Update Connection - Add, Empty State.png|Update Connection -> Add, Empty State]]

**11 - Add New Compressor** (1440×1068) · [Figma](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=24364-140708)

![[Sprint5/img/20 - Ticket M046/Pump Monitoring/11 - Add New Compressor.png|Add New Compressor]]

**12 - Update Connection -> Add Predecessor: Well** (1440×1080) · [Figma](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=23880-93789)

![[Sprint5/img/20 - Ticket M046/Pump Monitoring/12 - Update Connection - Add Predecessor Well.png|Update Connection -> Add Predecessor: Well]]

**13 - Update Connection -> Add Successor: Well** (1440×1080) · [Figma](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=23880-96326)

![[Sprint5/img/20 - Ticket M046/Pump Monitoring/13 - Update Connection - Add Successor Well.png|Update Connection -> Add Successor: Well]]

**14 - Update Connection -> Add Predecessor: Compressor** (1440×1080) · [Figma](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=23880-94424)

![[Sprint5/img/20 - Ticket M046/Pump Monitoring/14 - Update Connection - Add Predecessor Compressor.png|Update Connection -> Add Predecessor: Compressor]]

**15 - Update Connection -> Add Successor: Compressor** (1440×1080) · [Figma](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=23880-96961)

![[Sprint5/img/20 - Ticket M046/Pump Monitoring/15 - Update Connection - Add Successor Compressor.png|Update Connection -> Add Successor: Compressor]]

**16 - Update Connection -> Add Predecessor: Entity** (1440×1080) · [Figma](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=23880-95058)

![[Sprint5/img/20 - Ticket M046/Pump Monitoring/16 - Update Connection - Add Predecessor Entity.png|Update Connection -> Add Predecessor: Entity]]

**17 - Update Connection -> Add Successor: Entity** (1440×1080) · [Figma](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=23880-97595)

![[Sprint5/img/20 - Ticket M046/Pump Monitoring/17 - Update Connection - Add Successor Entity.png|Update Connection -> Add Successor: Entity]]

**18 - Update Connection -> Add Predecessor: Others** (1440×1080) · [Figma](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=23880-95692)

![[Sprint5/img/20 - Ticket M046/Pump Monitoring/18 - Update Connection - Add Predecessor Others.png|Update Connection -> Add Predecessor: Others]]

**19 - Update Connection -> Add Successor: Others** (1440×1080) · [Figma](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=23880-98229)

![[Sprint5/img/20 - Ticket M046/Pump Monitoring/19 - Update Connection - Add Successor Others.png|Update Connection -> Add Successor: Others]]

**20 - Update Connection -> Connection added** (1440×1080) · [Figma](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=23880-98863)

![[Sprint5/img/20 - Ticket M046/Pump Monitoring/20 - Update Connection - Connection added.png|Update Connection -> Connection added]]

### Pump Monitoring

Figma: [Pump Monitoring](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=23880-102444)

![[Sprint5/img/20 - Ticket M046/Pump Monitoring/00 - Overview 2.png|Pump Monitoring overview]]

**21 - Compressor Strategy** (1440×1024) · [Figma](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=23880-104386)

![[Sprint5/img/20 - Ticket M046/Pump Monitoring/21 - Compressor Strategy.png|Compressor Strategy]]

**22 - Pump-Schematic** (1764×1400) · [Figma](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=23880-102962)

![[Sprint5/img/20 - Ticket M046/Pump Monitoring/22 - Pump-Schematic.png|Pump-Schematic]]

**23 - Pump-Strategy** (1764×1400) · [Figma](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=23880-102445)

![[Sprint5/img/20 - Ticket M046/Pump Monitoring/23 - Pump-Strategy.png|Pump-Strategy]]

**24 - Pump-Update-Planning** (1764×1400) · [Figma](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=23880-103849)

![[Sprint5/img/20 - Ticket M046/Pump Monitoring/24 - Pump-Update-Planning.png|Pump-Update-Planning]]

### Generator Monitoring

Figma: [Generator Monitoring](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=24092-110190)

![[Sprint5/img/20 - Ticket M046/Generator Monitoring/00 - Overview.png|Generator Monitoring overview]]

**01 - Plant Management Dashboard** (1440×1087) · [Figma](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=24092-110191)

![[Sprint5/img/20 - Ticket M046/Generator Monitoring/01 - Plant Management Dashboard.png|Plant Management Dashboard]]

**02 - Compressor Strategy** (1440×1024) · [Figma](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=24092-110595)

![[Sprint5/img/20 - Ticket M046/Generator Monitoring/02 - Compressor Strategy.png|Compressor Strategy]]

**03 - Add New Plant** (1440×1024) · [Figma](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=24092-110753)

![[Sprint5/img/20 - Ticket M046/Generator Monitoring/03 - Add New Plant.png|Add New Plant]]

**04 - Confirm New Plant** (1440×1024) · [Figma](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=24092-110931)

![[Sprint5/img/20 - Ticket M046/Generator Monitoring/04 - Confirm New Plant.png|Confirm New Plant]]

#### Update Data Compressor

Figma: [Update Data Compressor](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=24092-119959)

![[Sprint5/img/20 - Ticket M046/Generator Monitoring/Update Data Compressor/00 - Overview.png|Update Data Compressor overview]]

**01 - Update Periodic Data Compressor** (1440×1149) · [Figma](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=24092-119960)

![[Sprint5/img/20 - Ticket M046/Generator Monitoring/Update Data Compressor/01 - Update Periodic Data Compressor.png|Update Periodic Data Compressor]]

**02 - Update Periodic Data Enggine** (1440×1149) · [Figma](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=24092-120699)

![[Sprint5/img/20 - Ticket M046/Generator Monitoring/Update Data Compressor/02 - Update Periodic Data Enggine.png|Update Periodic Data Enggine]]

**03 - Last Maintenance & Parts** (736×455) · [Figma](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=24092-121438)

![[Sprint5/img/20 - Ticket M046/Generator Monitoring/Update Data Compressor/03 - Last Maintenance & Parts.png|Last Maintenance & Parts]]

**05 - Compressor Monitoring** (1440×974) · [Figma](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=24092-111140)

![[Sprint5/img/20 - Ticket M046/Generator Monitoring/05 - Compressor Monitoring.png|Compressor Monitoring]]

**06 - Add New Compressor** (1440×1068) · [Figma](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=24092-111411)

![[Sprint5/img/20 - Ticket M046/Generator Monitoring/06 - Add New Compressor.png|Add New Compressor]]

**07 - Confirm New Compressor** (1440×1068) · [Figma](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=24092-111734)

![[Sprint5/img/20 - Ticket M046/Generator Monitoring/07 - Confirm New Compressor.png|Confirm New Compressor]]

**08 - Detail Compresor** (1440×3370) · [Figma](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=24092-112102)

![[Sprint5/img/20 - Ticket M046/Generator Monitoring/08 - Detail Compresor.png|Detail Compresor]]

**09 - More Info -> Snapshot** (1440×1355) · [Figma](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=24092-112814)

![[Sprint5/img/20 - Ticket M046/Generator Monitoring/09 - More Info - Snapshot.png|More Info -> Snapshot]]

**10 - Update Connection -> Add, Empty State** (1440×1080) · [Figma](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=24092-113528)

![[Sprint5/img/20 - Ticket M046/Generator Monitoring/10 - Update Connection - Add, Empty State.png|Update Connection -> Add, Empty State]]

**11 - Add New Compressor** (1440×1068) · [Figma](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=24364-157291)

![[Sprint5/img/20 - Ticket M046/Generator Monitoring/11 - Add New Compressor.png|Add New Compressor]]

**12 - Update Connection -> Add Predecessor: Well** (1440×1080) · [Figma](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=24092-114177)

![[Sprint5/img/20 - Ticket M046/Generator Monitoring/12 - Update Connection - Add Predecessor Well.png|Update Connection -> Add Predecessor: Well]]

**13 - Update Connection -> Add Successor: Well** (1440×1080) · [Figma](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=24092-116714)

![[Sprint5/img/20 - Ticket M046/Generator Monitoring/13 - Update Connection - Add Successor Well.png|Update Connection -> Add Successor: Well]]

**14 - Update Connection -> Add Predecessor: Compressor** (1440×1080) · [Figma](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=24092-114812)

![[Sprint5/img/20 - Ticket M046/Generator Monitoring/14 - Update Connection - Add Predecessor Compressor.png|Update Connection -> Add Predecessor: Compressor]]

**15 - Update Connection -> Add Successor: Compressor** (1440×1080) · [Figma](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=24092-117349)

![[Sprint5/img/20 - Ticket M046/Generator Monitoring/15 - Update Connection - Add Successor Compressor.png|Update Connection -> Add Successor: Compressor]]

**16 - Update Connection -> Add Predecessor: Entity** (1440×1080) · [Figma](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=24092-115446)

![[Sprint5/img/20 - Ticket M046/Generator Monitoring/16 - Update Connection - Add Predecessor Entity.png|Update Connection -> Add Predecessor: Entity]]

**17 - Update Connection -> Add Successor: Entity** (1440×1080) · [Figma](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=24092-117983)

![[Sprint5/img/20 - Ticket M046/Generator Monitoring/17 - Update Connection - Add Successor Entity.png|Update Connection -> Add Successor: Entity]]

**18 - Update Connection -> Add Predecessor: Others** (1440×1080) · [Figma](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=24092-116080)

![[Sprint5/img/20 - Ticket M046/Generator Monitoring/18 - Update Connection - Add Predecessor Others.png|Update Connection -> Add Predecessor: Others]]

**19 - Update Connection -> Add Successor: Others** (1440×1080) · [Figma](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=24092-118617)

![[Sprint5/img/20 - Ticket M046/Generator Monitoring/19 - Update Connection - Add Successor Others.png|Update Connection -> Add Successor: Others]]

**20 - Update Connection -> Connection added** (1440×1080) · [Figma](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=24092-119251)

![[Sprint5/img/20 - Ticket M046/Generator Monitoring/20 - Update Connection - Connection added.png|Update Connection -> Connection added]]

### Generator Strategy

Figma: [Generator Strategy](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=24092-121519)

![[Sprint5/img/20 - Ticket M046/Generator Strategy/00 - Overview.png|Generator Strategy overview]]

**01 - Compressor Strategy** (1440×1024) · [Figma](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=24092-122693)

![[Sprint5/img/20 - Ticket M046/Generator Strategy/01 - Compressor Strategy.png|Compressor Strategy]]

**02 - Pump-Strategy** (1764×1400) · [Figma](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=24092-122851)

![[Sprint5/img/20 - Ticket M046/Generator Strategy/02 - Pump-Strategy.png|Pump-Strategy]]

**03 - Generator-Schematic** (1764×1400) · [Figma](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=24092-121520)

![[Sprint5/img/20 - Ticket M046/Generator Strategy/03 - Generator-Schematic.png|Generator-Schematic]]

**04 - Generator-Update-Planning** (1764×1400) · [Figma](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=24092-122156)

![[Sprint5/img/20 - Ticket M046/Generator Strategy/04 - Generator-Update-Planning.png|Generator-Update-Planning]]

### Master Data (loose frames)

These frames are not in a section. Text labels on the canvas group them. The order follows the labels (top to bottom, then left to right).

**Preview / All groups closed** (264×1375) · [Figma](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=24335-132020)

![[Sprint5/img/20 - Ticket M046/Master Data/00 - Preview All groups closed.png|Preview / All groups closed]]

#### Compressor Manufacture

**01 - Compressor Management** (1764×1254) · [Figma](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=24619-157207)

![[Sprint5/img/20 - Ticket M046/Master Data/Compressor Manufacture/01 - Compressor Management.png|Compressor Management]]

**02 - Compressor Management** (1764×1254) · [Figma](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=24619-158998)

![[Sprint5/img/20 - Ticket M046/Master Data/Compressor Manufacture/02 - Compressor Management.png|Compressor Management]]

**03 - Compressor Management** (1764×1254) · [Figma](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=24619-160056)

![[Sprint5/img/20 - Ticket M046/Master Data/Compressor Manufacture/03 - Compressor Management.png|Compressor Management]]

**04 - Compressor Management** (1764×1254) · [Figma](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=24619-160592)

![[Sprint5/img/20 - Ticket M046/Master Data/Compressor Manufacture/04 - Compressor Management.png|Compressor Management]]

**05 - Compressor Management** (1764×1254) · [Figma](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=24619-160867)

![[Sprint5/img/20 - Ticket M046/Master Data/Compressor Manufacture/05 - Compressor Management.png|Compressor Management]]

**06 - Compressor Management** (1764×1254) · [Figma](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=24619-161274)

![[Sprint5/img/20 - Ticket M046/Master Data/Compressor Manufacture/06 - Compressor Management.png|Compressor Management]]

**07 - Compressor Management** (1764×1254) · [Figma](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=24642-162129)

![[Sprint5/img/20 - Ticket M046/Master Data/Compressor Manufacture/07 - Compressor Management.png|Compressor Management]]

**08 - Compressor Management** (1764×1254) · [Figma](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=24642-165808)

![[Sprint5/img/20 - Ticket M046/Master Data/Compressor Manufacture/08 - Compressor Management.png|Compressor Management]]

#### Engine Manufacture

**01 - Compressor Management** (1764×1254) · [Figma](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=24619-157385)

![[Sprint5/img/20 - Ticket M046/Master Data/Engine Manufacture/01 - Compressor Management.png|Compressor Management]]

**02 - Compressor Management** (1764×1254) · [Figma](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=24619-159689)

![[Sprint5/img/20 - Ticket M046/Master Data/Engine Manufacture/02 - Compressor Management.png|Compressor Management]]

**03 - Compressor Management** (1764×1254) · [Figma](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=24642-162664)

![[Sprint5/img/20 - Ticket M046/Master Data/Engine Manufacture/03 - Compressor Management.png|Compressor Management]]

**04 - Compressor Management** (1764×1254) · [Figma](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=24642-164398)

![[Sprint5/img/20 - Ticket M046/Master Data/Engine Manufacture/04 - Compressor Management.png|Compressor Management]]

**05 - Compressor Management** (1764×1254) · [Figma](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=24642-164673)

![[Sprint5/img/20 - Ticket M046/Master Data/Engine Manufacture/05 - Compressor Management.png|Compressor Management]]

**06 - Compressor Management** (1764×1254) · [Figma](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=24642-165031)

![[Sprint5/img/20 - Ticket M046/Master Data/Engine Manufacture/06 - Compressor Management.png|Compressor Management]]

**07 - Compressor Management** (1764×1254) · [Figma](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=24642-165382)

![[Sprint5/img/20 - Ticket M046/Master Data/Engine Manufacture/07 - Compressor Management.png|Compressor Management]]

**08 - Compressor Management** (1764×1254) · [Figma](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=24695-167034)

![[Sprint5/img/20 - Ticket M046/Master Data/Engine Manufacture/08 - Compressor Management.png|Compressor Management]]

#### Pump Manufacture

**01 - Pump Management** (1764×1254) · [Figma](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=24552-146709)

![[Sprint5/img/20 - Ticket M046/Master Data/Pump Manufacture/01 - Pump Management.png|Pump Management]]

**02 - Pump Management** (1764×1254) · [Figma](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=24552-150203)

![[Sprint5/img/20 - Ticket M046/Master Data/Pump Manufacture/02 - Pump Management.png|Pump Management]]

**03 - Pump Management** (1764×1254) · [Figma](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=24695-167683)

![[Sprint5/img/20 - Ticket M046/Master Data/Pump Manufacture/03 - Pump Management.png|Pump Management]]

**04 - Pump Management** (1764×1254) · [Figma](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=24695-167924)

![[Sprint5/img/20 - Ticket M046/Master Data/Pump Manufacture/04 - Pump Management.png|Pump Management]]

**05 - Pump Management** (1764×1254) · [Figma](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=24695-168199)

![[Sprint5/img/20 - Ticket M046/Master Data/Pump Manufacture/05 - Pump Management.png|Pump Management]]

**06 - Pump Management** (1764×1254) · [Figma](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=24695-168557)

![[Sprint5/img/20 - Ticket M046/Master Data/Pump Manufacture/06 - Pump Management.png|Pump Management]]

**07 - Pump Management** (1764×1254) · [Figma](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=24695-168926)

![[Sprint5/img/20 - Ticket M046/Master Data/Pump Manufacture/07 - Pump Management.png|Pump Management]]

**08 - Pump Management** (1764×1254) · [Figma](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=24695-169352)

![[Sprint5/img/20 - Ticket M046/Master Data/Pump Manufacture/08 - Pump Management.png|Pump Management]]

#### Prime Mover Manufacture (Pump)

**01 - Pump Management** (1764×1254) · [Figma](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=24552-149864)

![[Sprint5/img/20 - Ticket M046/Master Data/Prime Mover Manufacture - Pump/01 - Pump Management.png|Pump Management]]

**02 - Pump Management** (1764×1254) · [Figma](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=24552-150769)

![[Sprint5/img/20 - Ticket M046/Master Data/Prime Mover Manufacture - Pump/02 - Pump Management.png|Pump Management]]

**03 - Pump Management** (1764×1254) · [Figma](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=24552-151151)

![[Sprint5/img/20 - Ticket M046/Master Data/Prime Mover Manufacture - Pump/03 - Pump Management.png|Pump Management]]

**04 - Pump Management** (1764×1254) · [Figma](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=24695-169978)

![[Sprint5/img/20 - Ticket M046/Master Data/Prime Mover Manufacture - Pump/04 - Pump Management.png|Pump Management]]

**05 - Pump Management** (1764×1254) · [Figma](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=24695-170219)

![[Sprint5/img/20 - Ticket M046/Master Data/Prime Mover Manufacture - Pump/05 - Pump Management.png|Pump Management]]

**06 - Pump Management** (1764×1254) · [Figma](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=24695-170494)

![[Sprint5/img/20 - Ticket M046/Master Data/Prime Mover Manufacture - Pump/06 - Pump Management.png|Pump Management]]

**07 - Pump Management** (1764×1254) · [Figma](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=24695-170791)

![[Sprint5/img/20 - Ticket M046/Master Data/Prime Mover Manufacture - Pump/07 - Pump Management.png|Pump Management]]

**08 - Pump Management** (1764×1254) · [Figma](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=24710-171482)

![[Sprint5/img/20 - Ticket M046/Master Data/Prime Mover Manufacture - Pump/08 - Pump Management.png|Pump Management]]

**09 - Pump Management** (1764×1254) · [Figma](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=24710-171909)

![[Sprint5/img/20 - Ticket M046/Master Data/Prime Mover Manufacture - Pump/09 - Pump Management.png|Pump Management]]

#### Generator Manufacture

**01 - Generator Management** (1764×1254) · [Figma](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=24552-151579)

![[Sprint5/img/20 - Ticket M046/Master Data/Generator Manufacture/01 - Generator Management.png|Generator Management]]

**02 - Generator Management** (1764×1254) · [Figma](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=24552-155695)

![[Sprint5/img/20 - Ticket M046/Master Data/Generator Manufacture/02 - Generator Management.png|Generator Management]]

**03 - Generator Management** (1764×1254) · [Figma](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=24710-172535)

![[Sprint5/img/20 - Ticket M046/Master Data/Generator Manufacture/03 - Generator Management.png|Generator Management]]

**04 - Generator Management** (1764×1254) · [Figma](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=24721-172776)

![[Sprint5/img/20 - Ticket M046/Master Data/Generator Manufacture/04 - Generator Management.png|Generator Management]]

**05 - Generator Management** (1764×1254) · [Figma](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=24721-173051)

![[Sprint5/img/20 - Ticket M046/Master Data/Generator Manufacture/05 - Generator Management.png|Generator Management]]

**06 - Generator Management** (1764×1254) · [Figma](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=24721-173348)

![[Sprint5/img/20 - Ticket M046/Master Data/Generator Manufacture/06 - Generator Management.png|Generator Management]]

**07 - Generator Management** (1764×1254) · [Figma](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=24721-173693)

![[Sprint5/img/20 - Ticket M046/Master Data/Generator Manufacture/07 - Generator Management.png|Generator Management]]

**08 - Generator Management** (1764×1254) · [Figma](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=24721-174119)

![[Sprint5/img/20 - Ticket M046/Master Data/Generator Manufacture/08 - Generator Management.png|Generator Management]]

#### Prime Mover Manufacture (Generator)

**01 - Generator Management** (1764×1254) · [Figma](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=24552-151757)

![[Sprint5/img/20 - Ticket M046/Master Data/Prime Mover Manufacture - Generator/01 - Generator Management.png|Generator Management]]

**02 - Generator Management** (1764×1254) · [Figma](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=24552-156052)

![[Sprint5/img/20 - Ticket M046/Master Data/Prime Mover Manufacture - Generator/02 - Generator Management.png|Generator Management]]

**03 - Generator Management** (1764×1254) · [Figma](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=24552-156434)

![[Sprint5/img/20 - Ticket M046/Master Data/Prime Mover Manufacture - Generator/03 - Generator Management.png|Generator Management]]

**04 - Generator Management** (1764×1254) · [Figma](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=24721-175083)

![[Sprint5/img/20 - Ticket M046/Master Data/Prime Mover Manufacture - Generator/04 - Generator Management.png|Generator Management]]

**05 - Generator Management** (1764×1254) · [Figma](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=24721-175324)

![[Sprint5/img/20 - Ticket M046/Master Data/Prime Mover Manufacture - Generator/05 - Generator Management.png|Generator Management]]

**06 - Generator Management** (1764×1254) · [Figma](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=24721-175599)

![[Sprint5/img/20 - Ticket M046/Master Data/Prime Mover Manufacture - Generator/06 - Generator Management.png|Generator Management]]

**07 - Generator Management** (1764×1254) · [Figma](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=24721-175904)

![[Sprint5/img/20 - Ticket M046/Master Data/Prime Mover Manufacture - Generator/07 - Generator Management.png|Generator Management]]

**08 - Generator Management** (1764×1254) · [Figma](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=24721-176255)

![[Sprint5/img/20 - Ticket M046/Master Data/Prime Mover Manufacture - Generator/08 - Generator Management.png|Generator Management]]

**09 - Generator Management** (1764×1254) · [Figma](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=24721-176681)

![[Sprint5/img/20 - Ticket M046/Master Data/Prime Mover Manufacture - Generator/09 - Generator Management.png|Generator Management]]

#### Compressor & Engine Tag Number

**01 - Compressor Tag Number** (1764×1254) · [Figma](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=24552-156870)

![[Sprint5/img/20 - Ticket M046/Master Data/Compressor & Engine Tag Number/01 - Compressor Tag Number.png|Compressor Tag Number]]

**02 - Compressor Tag Number** (1764×1254) · [Figma](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=24721-177399)

![[Sprint5/img/20 - Ticket M046/Master Data/Compressor & Engine Tag Number/02 - Compressor Tag Number.png|Compressor Tag Number]]

**03 - Compressor Tag Number** (1764×1254) · [Figma](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=24721-177866)

![[Sprint5/img/20 - Ticket M046/Master Data/Compressor & Engine Tag Number/03 - Compressor Tag Number.png|Compressor Tag Number]]

**04 - Compressor Tag Number** (1764×1254) · [Figma](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=24721-178413)

![[Sprint5/img/20 - Ticket M046/Master Data/Compressor & Engine Tag Number/04 - Compressor Tag Number.png|Compressor Tag Number]]

#### Pump & Prime Mover Tag Number

**01 - Pump Tag Number** (1764×1254) · [Figma](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=24721-178832)

![[Sprint5/img/20 - Ticket M046/Master Data/Pump & Prime Mover Tag Number/01 - Pump Tag Number.png|Pump Tag Number]]

**02 - Pump Tag Number** (1764×1254) · [Figma](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=24721-179199)

![[Sprint5/img/20 - Ticket M046/Master Data/Pump & Prime Mover Tag Number/02 - Pump Tag Number.png|Pump Tag Number]]

**03 - Pump Tag Number** (1764×1254) · [Figma](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=24721-179790)

![[Sprint5/img/20 - Ticket M046/Master Data/Pump & Prime Mover Tag Number/03 - Pump Tag Number.png|Pump Tag Number]]

**04 - Pump Tag Number** (1764×1254) · [Figma](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=24721-180157)

![[Sprint5/img/20 - Ticket M046/Master Data/Pump & Prime Mover Tag Number/04 - Pump Tag Number.png|Pump Tag Number]]

#### Generator & Prime Mover Tag Number

**01 - Generator Tag Number** (1764×1254) · [Figma](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=24721-180601)

![[Sprint5/img/20 - Ticket M046/Master Data/Generator & Prime Mover Tag Number/01 - Generator Tag Number.png|Generator Tag Number]]

**02 - Generator Tag Number** (1764×1254) · [Figma](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=24721-180968)

![[Sprint5/img/20 - Ticket M046/Master Data/Generator & Prime Mover Tag Number/02 - Generator Tag Number.png|Generator Tag Number]]

**03 - Generator Tag Number** (1764×1254) · [Figma](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=24721-181387)

![[Sprint5/img/20 - Ticket M046/Master Data/Generator & Prime Mover Tag Number/03 - Generator Tag Number.png|Generator Tag Number]]

**04 - Generator Tag Number** (1764×1254) · [Figma](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=24721-182142)

![[Sprint5/img/20 - Ticket M046/Master Data/Generator & Prime Mover Tag Number/04 - Generator Tag Number.png|Generator Tag Number]]

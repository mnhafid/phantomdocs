# EUR & CumProd Analysis ( Ticket M027 & M030 )

Source: Figma file "PHI - Latest Design", page "Field Sprint 5".
Figma layer: [EUR & CumProd Analysis ( Ticket M027 & M030 )](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=23827-244350)
Captured: 2026-12-14 with the Figma MCP. Frame order follows the canvas (top to bottom, then left to right).

## Overview (flow arrows as drawn in Figma)

![Overview](05%20-%20EUR%20%26%20CumProd%20Analysis%20%28%20Ticket%20M027%20%26%20M030%20%29/00%20-%20Overview.png)

## Flow

The layer has 33 connector arrows. 27 arrows connect two screens. The list shows each arrow as `from → to`.

- 10 SSDP Warning -> Create WO → 02 SSDP Warning -> Create WO
- 08 Approval EUR Update (Manager) → 15 Approve / Reject Update EUR ( Manager )
- 13 Waiting Approval Update EUR → 08 Approval EUR Update (Manager)
- 16 Approve / Reject Update EUR ( Manager ) → 09 Approval EUR Update (Manager)
- 10 SSDP Warning -> Create WO → 11 Update EUR
- 11 Update EUR → 12 Update EUR
- 12 Update EUR → 13 Waiting Approval Update EUR
- 13 Waiting Approval Update EUR → 14 Approval EUR Update (Manager)
- 11 Update EUR → 20 Submition History
- Warning update cumprod ( 3 Month ) (Ticket 476 ) / 01 EUR & CumProd Monitoring Detail Sumur → 11 Update EUR
- 17 Approval EUR Update (Manager) → 18 Waiting Approval EUR Update
- 19 Waiting Approval EUR Update → 14 Approval EUR Update (Manager) — *Notification Update EUR TO Manager*
- 21 Dark-themed Geospatial Dashboard → 15 Approve / Reject Update EUR ( Manager )
- 15 Approve / Reject Update EUR ( Manager ) → 16 Approve / Reject Update EUR ( Manager )
- 19 Waiting Approval EUR Update → 21 Dark-themed Geospatial Dashboard
- 15 Approve / Reject Update EUR ( Manager ) → 22 Rejected Updtae EUR ( By Manager )
- 20 Submition History → 25 Submition History
- 19 Waiting Approval EUR Update → 28 Waiting Approval EUR Update
- 23 Approval EUR Update (Manager) → 24 Rejected Updtae EUR ( By Manager )
- 22 Rejected Updtae EUR ( By Manager ) → 27 Approval EUR Update (Manager)
- 25 Submition History → 26 Submition History
- 28 Waiting Approval EUR Update → 34 Waiting Approval EUR Update
- 28 Waiting Approval EUR Update → 29 Waiting Approval EUR Update
- 29 Waiting Approval EUR Update → 30 Waiting Approval EUR Update
- 29 Waiting Approval EUR Update → 32 Waiting Approval EUR Update
- 29 Waiting Approval EUR Update → 31 Waiting Approval EUR Update
- 34 Waiting Approval EUR Update → 35 Waiting Approval EUR Update
- 6 arrows have a free end (not attached to a screen): Connector line

```mermaid
flowchart LR
  n1["10 SSDP Warning -> Create WO"] --> n2["02 SSDP Warning -> Create WO"]
  n3["08 Approval EUR Update (Manager)"] --> n4["15 Approve / Reject Update EUR ( Manager )"]
  n5["13 Waiting Approval Update EUR"] --> n3["08 Approval EUR Update (Manager)"]
  n6["16 Approve / Reject Update EUR ( Manager )"] --> n7["09 Approval EUR Update (Manager)"]
  n1["10 SSDP Warning -> Create WO"] --> n8["11 Update EUR"]
  n8["11 Update EUR"] --> n9["12 Update EUR"]
  n9["12 Update EUR"] --> n5["13 Waiting Approval Update EUR"]
  n5["13 Waiting Approval Update EUR"] --> n10["14 Approval EUR Update (Manager)"]
  n8["11 Update EUR"] --> n11["20 Submition History"]
  n12["Warning update cumprod ( 3 Month ) (Ticket 476 ) / 01 EUR & CumProd Monitoring Detail Sumur"] --> n8["11 Update EUR"]
  n13["17 Approval EUR Update (Manager)"] --> n14["18 Waiting Approval EUR Update"]
  n15["19 Waiting Approval EUR Update"] -- "Notification Update EUR TO Manager" --> n10["14 Approval EUR Update (Manager)"]
  n16["21 Dark-themed Geospatial Dashboard"] --> n4["15 Approve / Reject Update EUR ( Manager )"]
  n4["15 Approve / Reject Update EUR ( Manager )"] --> n6["16 Approve / Reject Update EUR ( Manager )"]
  n15["19 Waiting Approval EUR Update"] --> n16["21 Dark-themed Geospatial Dashboard"]
  n4["15 Approve / Reject Update EUR ( Manager )"] --> n17["22 Rejected Updtae EUR ( By Manager )"]
  n11["20 Submition History"] --> n18["25 Submition History"]
  n15["19 Waiting Approval EUR Update"] --> n19["28 Waiting Approval EUR Update"]
  n20["23 Approval EUR Update (Manager)"] --> n21["24 Rejected Updtae EUR ( By Manager )"]
  n17["22 Rejected Updtae EUR ( By Manager )"] --> n22["27 Approval EUR Update (Manager)"]
  n18["25 Submition History"] --> n23["26 Submition History"]
  n19["28 Waiting Approval EUR Update"] --> n24["34 Waiting Approval EUR Update"]
  n19["28 Waiting Approval EUR Update"] --> n25["29 Waiting Approval EUR Update"]
  n25["29 Waiting Approval EUR Update"] --> n26["30 Waiting Approval EUR Update"]
  n25["29 Waiting Approval EUR Update"] --> n27["32 Waiting Approval EUR Update"]
  n25["29 Waiting Approval EUR Update"] --> n28["31 Waiting Approval EUR Update"]
  n24["34 Waiting Approval EUR Update"] --> n29["35 Waiting Approval EUR Update"]
```

## Screens

**01 - Project Monitoring** (1862×247) · [Figma](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=23827-268542)

![Project Monitoring](05%20-%20EUR%20%26%20CumProd%20Analysis%20%28%20Ticket%20M027%20%26%20M030%20%29/01%20-%20Project%20Monitoring.png)

**02 - SSDP Warning -> Create WO** (1764×1368) · [Figma](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=23827-245876)

![[Sprint5/img/05 - EUR & CumProd Analysis - Ticket M027 & M030/02 - SSDP Warning - Create WO.png|SSDP Warning -> Create WO]]

**03 - SSDP Warning -> Create WO** (1764×1368) · [Figma](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=23827-246539)

![SSDP Warning -> Create WO](05%20-%20EUR%20%26%20CumProd%20Analysis%20%28%20Ticket%20M027%20%26%20M030%20%29/03%20-%20SSDP%20Warning%20-%20Create%20WO.png)

**04 - SSDP Warning -> Create WO** (1764×1368) · [Figma](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=23827-247206)

![SSDP Warning -> Create WO](05%20-%20EUR%20%26%20CumProd%20Analysis%20%28%20Ticket%20M027%20%26%20M030%20%29/04%20-%20SSDP%20Warning%20-%20Create%20WO.png)

**05 - Project Monitoring** (2638×247) · [Figma](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=23827-268540)

![Project Monitoring](05%20-%20EUR%20%26%20CumProd%20Analysis%20%28%20Ticket%20M027%20%26%20M030%20%29/05%20-%20Project%20Monitoring.png)

**06 - Dashboard EUR** (1440×1024) · [Figma](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=23827-253497)

![[Sprint5/img/05 - EUR & CumProd Analysis - Ticket M027 & M030/06 - Dashboard EUR.png|Dashboard EUR]]

**07 - EUR & CumProd Monitoring** (1764×1020) · [Figma](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=23827-244351)

![[Sprint5/img/05 - EUR & CumProd Analysis - Ticket M027 & M030/07 - EUR & CumProd Monitoring.png|EUR & CumProd Monitoring]]

**08 - Approval EUR Update (Manager)** (1940×1485) · [Figma](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=23827-247879)

![[Sprint5/img/05 - EUR & CumProd Analysis - Ticket M027 & M030/08 - Approval EUR Update - Manager.png|Approval EUR Update (Manager)]]

**09 - Approval EUR Update (Manager)** (1940×1485) · [Figma](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=23827-257279)

![Approval EUR Update (Manager)](05%20-%20EUR%20%26%20CumProd%20Analysis%20%28%20Ticket%20M027%20%26%20M030%20%29/09%20-%20Approval%20EUR%20Update%20%28Manager%29.png)

**10 - SSDP Warning -> Create WO** (1764×1368) · [Figma](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=23827-245385)

![SSDP Warning -> Create WO](05%20-%20EUR%20%26%20CumProd%20Analysis%20%28%20Ticket%20M027%20%26%20M030%20%29/10%20-%20SSDP%20Warning%20-%20Create%20WO.png)

**11 - Update EUR** (1940×1514) · [Figma](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=23827-248399)

![[Sprint5/img/05 - EUR & CumProd Analysis - Ticket M027 & M030/11 - Update EUR.png|Update EUR]]

**12 - Update EUR** (1940×1514) · [Figma](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=23827-249104)

![[Sprint5/img/05 - EUR & CumProd Analysis - Ticket M027 & M030/12 - Update EUR.png|Update EUR]]

**13 - Waiting Approval Update EUR** (1940×1485) · [Figma](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=23827-251912)

![Waiting Approval Update EUR](05%20-%20EUR%20%26%20CumProd%20Analysis%20%28%20Ticket%20M027%20%26%20M030%20%29/13%20-%20Waiting%20Approval%20Update%20EUR.png)

**14 - Approval EUR Update (Manager)** (1940×1485) · [Figma](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=23827-256813)

![[Sprint5/img/05 - EUR & CumProd Analysis - Ticket M027 & M030/14 - Approval EUR Update - Manager.png|Approval EUR Update (Manager)]]

**15 - Approve / Reject Update EUR ( Manager )** (1940×1485) · [Figma](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=23827-249587)

![[Sprint5/img/05 - EUR & CumProd Analysis - Ticket M027 & M030/15 - Approve Reject Update EUR - Manager.png|Approve / Reject Update EUR ( Manager )]]

**16 - Approve / Reject Update EUR ( Manager )** (1940×1485) · [Figma](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=23827-250422)

![Approve / Reject Update EUR ( Manager )](05%20-%20EUR%20%26%20CumProd%20Analysis%20%28%20Ticket%20M027%20%26%20M030%20%29/16%20-%20Approve%20Reject%20Update%20EUR%20%28%20Manager%20%29.png)

**17 - Approval EUR Update (Manager)** (1940×1485) · [Figma](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=23827-257796)

![[Sprint5/img/05 - EUR & CumProd Analysis - Ticket M027 & M030/17 - Approval EUR Update - Manager.png|Approval EUR Update (Manager)]]

**18 - Waiting Approval EUR Update** (1940×1485) · [Figma](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=23827-253888)

![[Sprint5/img/05 - EUR & CumProd Analysis - Ticket M027 & M030/18 - Waiting Approval EUR Update.png|Waiting Approval EUR Update]]

**19 - Waiting Approval EUR Update** (1940×1485) · [Figma](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=23827-256349)

![Waiting Approval EUR Update](05%20-%20EUR%20%26%20CumProd%20Analysis%20%28%20Ticket%20M027%20%26%20M030%20%29/19%20-%20Waiting%20Approval%20EUR%20Update.png)

**20 - Submition History** (1940×1514) · [Figma](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=23827-255735)

![[Sprint5/img/05 - EUR & CumProd Analysis - Ticket M027 & M030/20 - Submition History.png|Submition History]]

**21 - Dark-themed Geospatial Dashboard** (1440×1739) · [Figma](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=23827-252745)

![Dark-themed Geospatial Dashboard](05%20-%20EUR%20%26%20CumProd%20Analysis%20%28%20Ticket%20M027%20%26%20M030%20%29/21%20-%20Dark-themed%20Geospatial%20Dashboard.png)

**22 - Rejected Updtae EUR ( By Manager )** (1940×1485) · [Figma](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=23827-251169)

![Rejected Updtae EUR ( By Manager )](05%20-%20EUR%20%26%20CumProd%20Analysis%20%28%20Ticket%20M027%20%26%20M030%20%29/22%20-%20Rejected%20Updtae%20EUR%20%28%20By%20Manager%20%29.png)

**23 - Approval EUR Update (Manager)** (1940×1485) · [Figma](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=23827-259505)

![Approval EUR Update (Manager)](05%20-%20EUR%20%26%20CumProd%20Analysis%20%28%20Ticket%20M027%20%26%20M030%20%29/23%20-%20Approval%20EUR%20Update%20%28Manager%29.png)

**24 - Rejected Updtae EUR ( By Manager )** (1940×1485) · [Figma](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=23827-258264)

![[Sprint5/img/05 - EUR & CumProd Analysis - Ticket M027 & M030/24 - Rejected Updtae EUR - By Manager.png|Rejected Updtae EUR ( By Manager )]]

**25 - Submition History** (1940×1514) · [Figma](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=23827-254904)

![Submition History](05%20-%20EUR%20%26%20CumProd%20Analysis%20%28%20Ticket%20M027%20%26%20M030%20%29/25%20-%20Submition%20History.png)

**26 - Submition History** (1940×1514) · [Figma](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=23827-259970)

![[Sprint5/img/05 - EUR & CumProd Analysis - Ticket M027 & M030/26 - Submition History.png|Submition History]]

**27 - Approval EUR Update (Manager)** (1940×1485) · [Figma](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=23827-258989)

![Approval EUR Update (Manager)](05%20-%20EUR%20%26%20CumProd%20Analysis%20%28%20Ticket%20M027%20%26%20M030%20%29/27%20-%20Approval%20EUR%20Update%20%28Manager%29.png)

**28 - Waiting Approval EUR Update** (1940×1485) · [Figma](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=23827-264237)

![Waiting Approval EUR Update](05%20-%20EUR%20%26%20CumProd%20Analysis%20%28%20Ticket%20M027%20%26%20M030%20%29/28%20-%20Waiting%20Approval%20EUR%20Update.png)

**29 - Waiting Approval EUR Update** (1940×1485) · [Figma](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=23827-260669)

![Waiting Approval EUR Update](05%20-%20EUR%20%26%20CumProd%20Analysis%20%28%20Ticket%20M027%20%26%20M030%20%29/29%20-%20Waiting%20Approval%20EUR%20Update.png)

**30 - Waiting Approval EUR Update** (1940×1485) · [Figma](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=23827-266225)

![[Sprint5/img/05 - EUR & CumProd Analysis - Ticket M027 & M030/30 - Waiting Approval EUR Update.png|Waiting Approval EUR Update]]

### Warning update cumprod ( 3 Month ) (Ticket 476 )

Figma: [Warning update cumprod ( 3 Month ) (Ticket 476 )](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=23827-267229)

![Warning update cumprod ( 3 Month ) (Ticket 476 ) overview](05%20-%20EUR%20%26%20CumProd%20Analysis%20%28%20Ticket%20M027%20%26%20M030%20%29/Warning%20update%20cumprod%20%28%203%20Month%20%29%20%28Ticket%20476%20%29/00%20-%20Overview.png)

**01 - EUR & CumProd Monitoring Detail Sumur** (1940×1514) · [Figma](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=23827-267230)

![EUR & CumProd Monitoring Detail Sumur](05%20-%20EUR%20%26%20CumProd%20Analysis%20%28%20Ticket%20M027%20%26%20M030%20%29/Warning%20update%20cumprod%20%28%203%20Month%20%29%20%28Ticket%20476%20%29/01%20-%20EUR%20%26%20CumProd%20Monitoring%20Detail%20Sumur.png)

**02 - EUR & CumProd Monitoring Detail Sumur** (1940×1514) · [Figma](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=23827-267666)

![EUR & CumProd Monitoring Detail Sumur](05%20-%20EUR%20%26%20CumProd%20Analysis%20%28%20Ticket%20M027%20%26%20M030%20%29/Warning%20update%20cumprod%20%28%203%20Month%20%29%20%28Ticket%20476%20%29/02%20-%20EUR%20%26%20CumProd%20Monitoring%20Detail%20Sumur.png)

**03 - EUR & CumProd Monitoring Detail Sumur** (1940×1514) · [Figma](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=23827-268102)

![[Sprint5/img/05 - EUR & CumProd Analysis - Ticket M027 & M030/Warning update cumprod - 3 Month - Ticket 476/03 - EUR & CumProd Monitoring Detail Sumur.png|EUR & CumProd Monitoring Detail Sumur]]

**31 - Waiting Approval EUR Update** (1940×1485) · [Figma](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=23827-263499)

![Waiting Approval EUR Update](05%20-%20EUR%20%26%20CumProd%20Analysis%20%28%20Ticket%20M027%20%26%20M030%20%29/31%20-%20Waiting%20Approval%20EUR%20Update.png)

**32 - Waiting Approval EUR Update** (1940×1485) · [Figma](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=23827-261387)

![Waiting Approval EUR Update](05%20-%20EUR%20%26%20CumProd%20Analysis%20%28%20Ticket%20M027%20%26%20M030%20%29/32%20-%20Waiting%20Approval%20EUR%20Update.png)

**33 - Waiting Approval EUR Update** (1940×1485) · [Figma](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=23827-262105)

![Waiting Approval EUR Update](05%20-%20EUR%20%26%20CumProd%20Analysis%20%28%20Ticket%20M027%20%26%20M030%20%29/33%20-%20Waiting%20Approval%20EUR%20Update.png)

**34 - Waiting Approval EUR Update** (1940×1485) · [Figma](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=23827-264849)

![Waiting Approval EUR Update](05%20-%20EUR%20%26%20CumProd%20Analysis%20%28%20Ticket%20M027%20%26%20M030%20%29/34%20-%20Waiting%20Approval%20EUR%20Update.png)

**35 - Waiting Approval EUR Update** (1940×1485) · [Figma](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=23827-265535)

![Waiting Approval EUR Update](05%20-%20EUR%20%26%20CumProd%20Analysis%20%28%20Ticket%20M027%20%26%20M030%20%29/35%20-%20Waiting%20Approval%20EUR%20Update.png)

**36 - Waiting Approval EUR Update** (1940×1485) · [Figma](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=23827-262775)

![Waiting Approval EUR Update](05%20-%20EUR%20%26%20CumProd%20Analysis%20%28%20Ticket%20M027%20%26%20M030%20%29/36%20-%20Waiting%20Approval%20EUR%20Update.png)

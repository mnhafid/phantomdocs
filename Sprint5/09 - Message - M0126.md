# Message - M0126

Source: Figma file "PHI - Latest Design", page "Field Sprint 5".
Figma layer: [Message - M0126](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=23961-229483)
Captured: 2026-12-14 with the Figma MCP. Frame order follows the canvas (top to bottom, then left to right).

## Overview (flow arrows as drawn in Figma)

![[Sprint5/img/09 - Message - M0126/00 - Overview.png|Overview]]

## Flow

The layer has 12 connector arrows. 10 arrows connect two screens. The list shows each arrow as `from → to`.

- 01 Dashboard  → 02 Dashboard 
- 02 Dashboard  → 03 Dashboard 
- 03 Dashboard  → 04 Dashboard 
- 01 Dashboard  → 16 Dashboard 
- 16 Dashboard  → 17 Dashboard 
- 17 Dashboard  → 18 Dashboard 
- 23 Dashboard  → 24 Dashboard 
- 24 Dashboard  → 25 Dashboard 
- 25 Dashboard  → 26 Dashboard 
- 26 Dashboard  → 28 Notification On Susanto / Approval — *If Type Approval*
- 2 arrows have a free end (not attached to a screen): Connector line, If Type Review

```mermaid
flowchart LR
  n1["01 Dashboard "] --> n2["02 Dashboard "]
  n2["02 Dashboard "] --> n3["03 Dashboard "]
  n3["03 Dashboard "] --> n4["04 Dashboard "]
  n1["01 Dashboard "] --> n5["16 Dashboard "]
  n5["16 Dashboard "] --> n6["17 Dashboard "]
  n6["17 Dashboard "] --> n7["18 Dashboard "]
  n8["23 Dashboard "] --> n9["24 Dashboard "]
  n9["24 Dashboard "] --> n10["25 Dashboard "]
  n10["25 Dashboard "] --> n11["26 Dashboard "]
  n11["26 Dashboard "] -- "If Type Approval" --> n12["28 Notification On Susanto / Approval"]
```

## Screens

**01 - Dashboard ** (1440×1821) · [Figma](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=23961-229484)

![[Sprint5/img/09 - Message - M0126/01 - Dashboard.png|Dashboard ]]

**02 - Dashboard ** (1440×1821) · [Figma](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=23961-232271)

![[Sprint5/img/09 - Message - M0126/02 - Dashboard.png|Dashboard ]]

**03 - Dashboard ** (1440×1821) · [Figma](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=23961-234459)

![[Sprint5/img/09 - Message - M0126/03 - Dashboard.png|Dashboard ]]

**04 - Dashboard ** (1440×1821) · [Figma](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=23961-232800)

![[Sprint5/img/09 - Message - M0126/04 - Dashboard.png|Dashboard ]]

**05 - Requestor** (1764×1095) · [Figma](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=24378-320809)

![[Sprint5/img/09 - Message - M0126/05 - Requestor.png|Requestor]]

**06 - Requestor** (1764×1095) · [Figma](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=24388-321982)

![[Sprint5/img/09 - Message - M0126/06 - Requestor.png|Requestor]]

> 💬 **Rinaldy**: unread topic

**07 - Dev Notes** (390×284) · [Figma](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=24304-234985)

![[Sprint5/img/09 - Message - M0126/07 - Dev Notes.png|Dev Notes]]

**08 - Detail Work Order** (1764×1254) · [Figma](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=23961-235028)

![[Sprint5/img/09 - Message - M0126/08 - Detail Work Order.png|Detail Work Order]]

**09 - Vendor ** (1440×1038) · [Figma](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=23961-235982)

![[Sprint5/img/09 - Message - M0126/09 - Vendor.png|Vendor ]]

**10 - Dev Notes** (390×284) · [Figma](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=24304-234991)

![[Sprint5/img/09 - Message - M0126/10 - Dev Notes.png|Dev Notes]]

**11 - View Only** (1764×1254) · [Figma](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=23961-235201)

![[Sprint5/img/09 - Message - M0126/11 - View Only.png|View Only]]

**12 - PIC** (1764×968) · [Figma](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=23961-235368)

![[Sprint5/img/09 - Message - M0126/12 - PIC.png|PIC]]

**13 - SPK Monitoring** (1440×998) · [Figma](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=23961-236196)

![[Sprint5/img/09 - Message - M0126/13 - SPK Monitoring.png|SPK Monitoring]]

**14 - Dev Notes** (390×284) · [Figma](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=24378-321977)

![[Sprint5/img/09 - Message - M0126/14 - Dev Notes.png|Dev Notes]]

**15 - Dashboard ** (1440×1821) · [Figma](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=23961-236437)

![[Sprint5/img/09 - Message - M0126/15 - Dashboard.png|Dashboard ]]

**16 - Dashboard ** (1440×1821) · [Figma](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=23961-231713)

![[Sprint5/img/09 - Message - M0126/16 - Dashboard.png|Dashboard ]]

**17 - Dashboard ** (1440×1821) · [Figma](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=23961-233385)

![[Sprint5/img/09 - Message - M0126/17 - Dashboard.png|Dashboard ]]

**18 - Dashboard ** (1440×1821) · [Figma](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=23961-233920)

![[Sprint5/img/09 - Message - M0126/18 - Dashboard.png|Dashboard ]]

**19 - Contract Details - Details Per Contract** (1764×1650) · [Figma](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=23961-235602)

![[Sprint5/img/09 - Message - M0126/19 - Contract Details - Details Per Contract.png|Contract Details - Details Per Contract]]

**20 - Dropdown/list bank** (189×78) · [Figma](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=23964-241231)

![[Sprint5/img/09 - Message - M0126/20 - Dropdown list bank.png|Dropdown/list bank]]

**21 - Dropdown/list bank** (189×78) · [Figma](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=23964-241242)

![[Sprint5/img/09 - Message - M0126/21 - Dropdown list bank.png|Dropdown/list bank]]

**22 - Dev Notes** (390×284) · [Figma](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=24304-248548)

![[Sprint5/img/09 - Message - M0126/22 - Dev Notes.png|Dev Notes]]

**23 - Dashboard ** (1440×1821) · [Figma](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=23961-230013)

![[Sprint5/img/09 - Message - M0126/23 - Dashboard.png|Dashboard ]]

**24 - Dashboard ** (1440×1821) · [Figma](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=23961-230568)

![[Sprint5/img/09 - Message - M0126/24 - Dashboard.png|Dashboard ]]

**25 - Dashboard ** (1440×1821) · [Figma](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=23961-231152)

![[Sprint5/img/09 - Message - M0126/25 - Dashboard.png|Dashboard ]]

**26 - Dashboard ** (1440×1821) · [Figma](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=23964-241310)

![[Sprint5/img/09 - Message - M0126/26 - Dashboard.png|Dashboard ]]

**27 - Tender Monitoring - Tender Details** (1764×1013) · [Figma](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=23961-235881)

![[Sprint5/img/09 - Message - M0126/27 - Tender Monitoring - Tender Details.png|Tender Monitoring - Tender Details]]

**28 - Notification On Susanto / Approval** (440×600) · [Figma](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=24304-234390)

![[Sprint5/img/09 - Message - M0126/28 - Notification On Susanto Approval.png|Notification On Susanto / Approval]]

**29 - Notification On Susanto / Review** (440×600) · [Figma](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=24304-234428)

![[Sprint5/img/09 - Message - M0126/29 - Notification On Susanto Review.png|Notification On Susanto / Review]]

**30 - Progress Approval - Approval Detail** (1764×1075) · [Figma](https://www.figma.com/design/usSi3zXbPKJf1snvAFEyLl/PHI---Latest-Design?node-id=23961-236321)

![[Sprint5/img/09 - Message - M0126/30 - Progress Approval - Approval Detail.png|Progress Approval - Approval Detail]]

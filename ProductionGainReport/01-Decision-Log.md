# Production Gain Report: decision log and knowledge

This file records:
- each decision (with date and source),
- each open question that blocks a ticket,
- each change to these docs,
- each fact we found in the code or the database.

Write a new entry at the bottom of each section. Do not change old entries. If a decision changes, write a new entry that names the old one.

**Words used in this file:**
- **Gain (monthly):** the increase of production in one month compared with the month before. Only positive values count (R-16).
- **SOT / OPS:** daily oil values from Input Target (`production_sot_ops_values`). Gas = `prod_gas`.
- **Partial month:** a month of the range that the range does not fully cover (for example 1–15 Nov in `01-09-2026` – `15-11-2026`).
- **Spec:** the tab "Prod Gain Report v2" in the Google Doc "PRD Phantom Fase 2" (`02` §1). R-n = a rule there.

---

## 1. Decisions and open questions

| ID | Date | Decision / question | Source | Status | Ticket |
|---|---|---|---|---|---|
| Q1 | 30 Nov | Partial month: compare with the **same days one month earlier** (code now) or with the **full month before** (QA)? | PHI-3110 retest 27 Nov | **Open** (PO) | PG-T01 |
| D1 | 27 Nov | A 1-day range keeps the label BBLS / MMSCF. The spec R-7 follows Figma. | QA note on PHI-3120 ("keputusan tim") | Decided | PG-T02 #1 |
| Q2 | 30 Nov | Changing the tab Zona 9 → PHSS / PEP: keep the range (R-6) or reset to the default (dev)? | PHI-3120 #2 | **Open** (PO) | PG-T02 |
| Q3 | 30 Nov | Area chip: title "<Area> Production Summary" (spec V1) or keep "<Tab> Production Summary" (dev, Figma)? | PHI-3120 #3 | **Open** (PO) | PG-T02 |
| Q4 | 30 Nov | Est. Revenue badge: "vs. Previous period" (R-12) or "vs. Selected Period" (dev, Figma)? | PHI-3120 #4 | **Open** (PO) | PG-T02 |
| Q5 | 30 Nov | Bulk Upload Start Date: reject ISO `yyyy-mm-dd` (R-27, BE change) or accept it (dev, spec update)? | PHI-3120 #5 | **Open** (PO) | PG-T02 |

---

## 2. Changes to these docs

| Date | File | Change |
|---|---|---|
| 30 Nov | all | Folder made in the WorkOrder format (user: "for QA ticket production gain ticket check gdocs write folder docs use format WorkOrder"). Files: `01`, `02`, `03`, `07`. |
| 30 Nov | `07` | PG-T01 (PHI-3110) with the dev DB numbers for both rules; PG-T02 (PHI-3120, 5 points); PG-T03–T07 closed tickets. |
| 30 Nov | `02` | Spec rules R-1–R-32, scenarios S1–S16 (short form), spec open questions 1–18. |
| 30 Nov | `03` | Endpoints on `phi-dev` (`/api/v1/production-gain-report/{working_area}/…`). |
| 30 Nov | `07` PG-T01 | User: "check gdocs is decision already exist there". Whole doc searched: no partial-month decision; Data Flow §4c sketch = partial last month vs full month before (QA rule). Q1 stays open. |

---

## 3. Knowledge from the code and the database

- 30 Nov, code (`phi-dev`): `MonthlyGains` in `ProductionGainReportService.InputTarget.cs` compares a partial month with the same days one month earlier; a range that reaches a month end compares with the full month before. Commits `792bf31c` and `09c269b5` (Yosia, 26 Nov). The comment says "decided by PO"; no written source found.
- 30 Nov, code: the switch daily / monthly is `Granularity(range)`: ≤ 31 days = daily (`DailyMaxDays`), else monthly.
- 30 Nov, code: SOT days come from `production_sot_ops_values` with `status = submitted` and a not-deleted input (`production_sot_ops_input_id` → `production_sot_ops_inputs.deleted_at IS NULL`), filtered by `working_area` (`phss`, `pep`; Zona 9 = both).
- 30 Nov, dev DB: Zona 9 gas (MMSCF): Aug 1,091.993; Sep 1,061.450; Oct 5,899.751; Oct 1–15 545.358; Nov 1–15 10,556.797. SOT data exists after today (to 31 Dec 2026, and test rows in 2099).
- 30 Nov, dev API (as `phi.PO`): `zone9/summary` `01-09-2026` – `15-11-2026` → gas 14,849.74, oil 0. This equals the "same days" rule exactly.

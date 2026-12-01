# Production Gain Report: knowledge (spec summary)

## 1. Sources

- Spec: Google Doc "PRD Phantom Fase 2", tab **"Prod Gain Report v2"** (`tab=t.z4eruugdtyca`), id `1g_vkah0cJ9ftP4zgRZmNIi14nBtegGcacsy6LBxOeVk`. Read on 30 Nov.
- Jira Stories: PHI-2514 – PHI-2532 (filters, summary, Top 10), PHI-2813 – PHI-2829 (Gain Report Table, Est. Revenue). Notion 258, 51.
- Backend PRs named in the spec: #1459 (production-report summary / top-wells / chart), #1462 (area / field chips), #1463 (LPO pattern for input, upload, submissions, ICP / gas price).
- Figma: "PHI - Latest Design", node `18534-24029`. The numbers in the design are examples (design "today" = 16-11-2026). QA compares formulas, not values.

## 2. Rules (short form of the spec R-1 – R-32)

**Filter and units**
- R-1 [BE] Input: `start_date`, `end_date` (`dd-MM-yyyy`, ISO also accepted, inclusive), `working_area` = `zone9` | `phss` | `pep`, `area` (PHSS) or `field` (PEP) by name. No preset parameter.
- R-2 [FE] Presets count back from today, today included: 1D; 1W = 7 days; 1M = 30 days; 1Y = 365 days; 5Y = 1826 days. (LPO uses 1M = 31 days, spec open question 4.)
- R-3 [FE] Default preset = 1Y (design V2).
- R-4 [FE] Date picker: no future dates; picker turns presets off; `start_date > end_date` is rejected (R-29).
- R-5 [FE] One Time Range for all parts except Input Manual / Bulk Upload. Log History has its own submit-date filter.
- R-6 [FE] Changing the range does not reset the tab, chips, toggles, or Top 10 filters. Table paging goes to page 1. Changing the tab resets the chip to All. (PHI-3120 #2: dev resets the range on a tab change.)
- R-7 [FE] 1-day range = labels BOPD / MMSCFD; other ranges BBLS / MMSCF. The backend always sends volume. (**Decided 27 Nov: spec follows Figma, keep BBLS / MMSCF**, `01` D1.)

**Production Summary**
- R-8 Two cards: Oil (target, OPS, SOT) and Gas (target, Production, Sales); RKAP / WPNB toggle; badge vs target; chip vs previous period; View trend.
- R-9 Badge vs target = (actual − target) / target × 100, 2 decimals. No target → "-" and "N/A".
- R-10 Target in range = Σ (monthly rate × days of the range in that month).
- R-11 Actual in range = Σ daily **submitted** values from Input Target in the range. No source → "-", not 0.
- R-12 vs Previous period: first row of the card (OPS / Production) vs the previous period with the same number of days. Text "vs. Previous period". (PHI-3120 #4: dev says "vs. Selected Period".)
- R-13 Achievement = actual / target × 100; "Above target" ≥ 100%; bar = min(%, 120) / 120.

**Chart**
- R-14 Bars OPS / SOT (oil) or Production / Sales (gas) + target lines. ≤ 31 days daily, > 31 days monthly. No data = null (gap).
- R-15 Stock Oil & ACTL = BACKLOG.

**Est. Revenue Gain and trend**
- R-16 Monthly gain: `gain_oil_m = max(0, SOT_m − SOT_(m−1))`; `gain_gas_m = max(0, GasProduction_m − GasProduction_(m−1))`. The first month uses the month before the range. A decrease = 0. **No rule for a partial month** (PHI-3110, `01` Q1).
- R-17 Revenue = gain × ICP (oil) or gas price, average locked price of the month's days (`lpo_conversion_rates`). Card chips "ICP avg" / "Gas avg".
- R-18 Modal View trend: monthly points from the start month to the end month (1Y = 13 points; first and last are partial). KPI Total, Average per day (= Total / real days), Peak, Revenue Gain.
- R-19 Daily Breakdown: one row per day, daily gain = max(0, today − day before); max 366 rows on screen; export has all rows + Total.

**Top 10 Well**
- R-20 Gain per well = production in range − production in the previous period (`well_history_phss` / `pep`). Only gain > 0. Fewer than 10 → show what exists.
- R-21 Tiles by share; colors rank 1–3 / 4–7 / 8–10.
- R-22 Top 10 Field / Area filter is separate; a top chip change resets it.

**Gain Report Table**
- R-23 Columns: Activity, Well/Source, Field, Area, Plant, Start Date, Start / End Time, Duration, Oil Gain, Gas Gain, Gross, Water Cut, Remarks. Server paging, search, sort, filter.
- R-24 A row counts when its Start Date is in the range. One row = one date.
- R-25 Input Manual: required fields; at least one of Oil / Gas Gain; all numbers ≥ 0; End Time after Start Time (00:00 = midnight end); Continue adds the next day.
- R-26 Bulk Upload: template sheet "Gain Report", `.xlsx`, ≤ 5 MB, ≤ 500 rows; preview All / Valid / Error; "Import <N> Row(s)" imports valid rows only.
- R-27 Row checks collect all errors; date must be `dd/mm/yyyy` ("Use dd/mm/yyyy, for example 10/11/2026."). (PHI-3120 #5: dev accepts ISO.)
- R-28 Log History: one entry per submit; detail per Field; export `gain-log-history.xlsx`.

**General**
- R-29 400 code 01 for bad dates, `start_date > end_date`, bad `working_area`; `error_data` for the FE dialog.
- R-30 No data is not an error ("-", 0 + "N/A", gaps, empty states).
- R-31 "Today" = server date.
- R-32 Number format: dot thousands, comma decimals, 2 decimals.

## 3. Scenarios in the spec (S1 – S16)

| ID | Scenario | Rules |
|---|---|---|
| S1 | Default 1Y on open | R-2, R-3, R-5 |
| S2 | 1D uses rate labels | R-2, R-7 (changed by D1) |
| S3 | Picker blocks future dates; forced bad range → 400 | R-4, R-29 |
| S4 | Badge vs target | R-8 – R-11 |
| S5 | No target → "-", "N/A" | R-9, R-30 |
| S6 | Achievement above / below | R-13 |
| S7 | 1Y trend: 13 points, Feb +500 BBLS, $35,000 | R-16 – R-18 |
| S8 | Daily Breakdown > 366 days | R-19 |
| S9 | Top 10 only positive gain | R-20, R-21 |
| S10 | Top 10 filter separate from the chip | R-6, R-22 |
| S11 | Input Manual across midnight | R-24, R-25 |
| S12 | Input Manual without gain values | R-25 |
| S13 | Bulk Upload with one bad row | R-26, R-27 |
| S14 | Bulk Upload over 500 rows | R-26 |
| S15 | Export Log History | R-7, R-28 |
| S16 | Range without data | R-30 |

## 4. Open questions in the spec (1 – 18, short form)

1. Two meanings of "gain" (vs target, increase, manual entries); table not summed into the card.
2. Definition of OPS / SOT.
3. Source of targets / actuals (Input Target backend).
4. 1M = 30 or 31 days (proposal: 31, same as LPO).
5. Default preset 1Y or 1M (proposal: 1Y).
6. "vs. Previous period" metric (proposal: first row of the card).
7. Monthly gain from SOT or OPS; "positive only" = 0 for a decrease (proposal).
8. Daily gain = day-to-day difference (proposal).
9. Top 10 colors 1–3 / 4–7 / 8–10 or 1–4 / 5–7 / 8–10.
10. Top 10 by volume or daily rate (proposal: rate).
11. Activity column missing in the form and template.
12. LPO Level 1–3 columns not in the Gain contract.
13. Plant list source.
14. Meaning of Gross / Water Cut.
15. ICP / gas price source and unit.
16. Duplicate check with a unique index (see PHI-3125).
17. Who can input; approval needed?
18. 500 rows / 5 MB enough?

The spec does **not** list the partial-month rule of R-16 as an open question. It is `01` Q1.

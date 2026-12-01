# Production Gain Report: endpoints

Source: `src-be/WebApi/Services/ProductionGainReport/ProductionGainReportEndpoint.cs` on `phi-dev` (30 Nov).
Base: `/api/v1/production-gain-report/{working_area}` with `working_area` = `zone9` | `phss` | `pep`.
Common query (R-1): `start_date`, `end_date` (`dd-MM-yyyy` or ISO, inclusive), `area` (PHSS) or `field` (PEP). Bad dates or `start_date > end_date` → 400 code 01 (R-29).

| # | Method + path | Page part | Spec rules | QA tickets |
|---|---|---|---|---|
| 1 | `GET /summary` | Card Oil / Gas Production Gain, Est. Revenue | R-8, R-12, R-16, R-17 | PHI-3110 (PG-T01), PHI-3120 #4 |
| 2 | `GET /top-wells` | Top 10 Well treemaps | R-20 – R-22 | PHI-3127 (PG-T07) |
| 3 | `GET /production-summary` | Production Summary cards + achievement | R-8 – R-13 | – |
| 4 | `GET /production-chart/{product}` | Oil & Gas Production Chart | R-14 | – |
| 5 | `GET /trend/{product}` | Modal View trend (oil, gas, revenue) | R-16 – R-18 | PHI-3110 (PG-T01) |
| 6 | `GET /trend/{product}/export` | Trend export | R-18 | – |
| 7 | `GET /trend/{product}/daily-breakdown` | Daily Breakdown | R-19 | – |
| 8 | `GET /entries` | Gain Report Table (paged, search, sort) | R-23, R-24 | – |
| 9 | `GET /locations` | Field / Area / Plant options | R-25 | PHI-3109 (PG-T03) |
| 10 | `POST /entries` | Input Manual | R-25 | – |
| 11 | `GET /bulk/template` | Bulk Upload template | R-26 | – |
| 12 | `POST /bulk/validate` | Bulk Upload preview | R-26, R-27 | PHI-3120 #5 (PG-T02), PHI-3126 (PG-T06) |
| 13 | `POST /bulk/import` | Bulk Upload import (valid rows only) | R-26 | PHI-3125 (PG-T05) |
| 14 | `GET /submissions` | Log History list | R-28 | – |
| 15 | `GET /submissions/export-options` | Log History export options | R-28 | – |
| 16 | `GET /submissions/{id}` | Log History detail | R-28 | – |
| 17 | `POST /submissions/export` | Log History export | R-28 | – |

Notes:
- #1 and #5 use the same monthly gain (`MonthlyGains`) when the range is > 31 days. A change for Q1 changes both, and the Est. Revenue (gain × average price of the month's days in the range, R-17).
- Presets (R-2) are FE only; no preset parameter (PHI-3121, PG-T04).

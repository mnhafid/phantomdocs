# Production Gain Report: tickets (QA bugs)

Made on 30 Nov from the QA bug tickets in Jira and the spec tab "Prod Gain Report v2" of the Google Doc "PRD Phantom Fase 2" (see `02-Knowledge.md` §1).
Scope:
- Only the business logic: rules, formulas, checks, and results.
- Not here: FE layout and release steps.

How to use this file:
- One ticket = one QA bug (or one group of points in one bug).
- Each ticket has: the report, what we checked (dev DB + code), the cause, and "Done when".
- Put the Jira key in the "Jira" column. Update the "Status" column when work moves.

Status words: **Done** (merged on `phi-dev` / closed in Jira), **PR #nnnn** (PR open), **Staged** (code staged, not committed), **To do**, **Blocked** (needs a decision first).

Common rules (from the spec, `02` §2):
- One Time Range (`start_date`, `end_date`, `dd-MM-yyyy`, both ends inclusive) for all parts of the page (R-1, R-5).
- Range ≤ 31 days = daily points; > 31 days = monthly points (`ProductionGainReportService.Granularity`, `DailyMaxDays = 31`).
- Gain = only positive increase; a month with a decrease = 0 (R-16).
- Owner of the backend code: Yosia (`ProductionGainReport*`).

---

## 1. Ticket list

| ID | Title | Jira | Owner | Status |
|---|---|---|---|---|
| PG-T01 | Monthly gain for a partial month (Est. Revenue, View trend, card) | [PHI-3110](https://digiitphi.atlassian.net/browse/PHI-3110) | BE Yosia | **Blocked**: PO decision Q1 (`01` §1). Code follows "same days" (`792bf31c`, `09c269b5`); QA expects "full month before" |
| PG-T02 | 5 differences spec vs Figma / dev | [PHI-3120](https://digiitphi.atlassian.net/browse/PHI-3120) | PO Naya | **Blocked**: PO decision per point (Q2–Q6). Point 1 decided: the spec follows Figma |
| PG-T03 | PHSS area chip shows PEP areas and double names | [PHI-3109](https://digiitphi.atlassian.net/browse/PHI-3109) | – | Done (Jira, not rechecked) |
| PG-T04 | Presets 1D / 1W / 1M / 1Y / 5Y not as spec R-2 (LPO + Gain) | [PHI-3121](https://digiitphi.atlassian.net/browse/PHI-3121) | – | Done (Jira, not rechecked) |
| PG-T05 | Same Bulk Upload imported again saves duplicate entries | [PHI-3125](https://digiitphi.atlassian.net/browse/PHI-3125) | – | Done (Jira, not rechecked) |
| PG-T06 | Import button disabled when the file has error rows | [PHI-3126](https://digiitphi.atlassian.net/browse/PHI-3126) | FE | Done (Jira, not rechecked) |
| PG-T07 | Top Wells sends wells with gain ≤ 0 | [PHI-3127](https://digiitphi.atlassian.net/browse/PHI-3127) | BE | Done (Jira, not rechecked) |

---

## 2. Tickets

### PG-T01: Monthly gain for a partial month (PHI-3110)

**Report ([PHI-3110](https://digiitphi.atlassian.net/browse/PHI-3110), High, Dev In Progress, BE Yosia):**
- 25 Nov: Zona 9, `01-09-2026` – `15-11-2026`: card Gas Production Gain = 21,305.545 MMSCF. November was counted in full (1–30 Nov), also the days after `end_date` and after today. Expected (spec R-11): only the days in the range.
- 27 Nov retest (NOK): the API now gives **14,849.74**. QA expects **9,495.347** and cannot explain 14,849.74.

**Checked (dev DB + `phi-dev`, 30 Nov):**
- API `GET /api/v1/production-gain-report/zone9/summary?start_date=01-09-2026&end_date=15-11-2026` → `gas_gain.value = 14849.74`, `oil_gain.value = 0`.
- Code `ProductionGainReportService.InputTarget.cs` `MonthlyGains` (commits `792bf31c` and `09c269b5`, Yosia, 26 Nov):
  - For each month of the range: `now` = Σ of the month's days **inside** the range.
  - `before` = Σ of the **same days one month earlier** (Nov 1–15 vs Oct 1–15). A range that reaches the end of a month compares with the full month before (Nov 1–30 vs Oct 1–31).
  - Gain = `max(0, now − before)`. Days after `end_date` do not count (this part of the report is fixed).
  - The code comment says the partial-month rule was "decided by PO". We found no record of that decision in the spec.
- Dev DB, `production_sot_ops_values` (submitted, input not deleted, `phss` + `pep`), `prod_gas`:

| Window | Gas (MMSCF) |
|---|---|
| Aug 2026 (full) | 1,091.993 |
| Sep 2026 (full) | 1,061.450 |
| Oct 2026 (full) | 5,899.751 |
| Oct 1–15 | 545.358 |
| Nov 1–15 | 10,556.797 |

- The two rules give:

| Month | Rule in the code (same days) | QA rule (full month before) |
|---|---|---|
| Sep vs Aug | max(0, 1,061.450 − 1,091.993) = 0 | 0 |
| Oct vs Sep | 5,899.751 − 1,061.450 = 4,838.301 | 4,838.301 |
| Nov 1–15 | 10,556.797 − 545.358 = 10,011.439 | 10,556.797 − 5,899.751 = 4,657.046 |
| **Total** | **14,849.74** (= API) | **9,495.347** (= QA) |

**Cause:** not a code error. The API is correct for its rule. QA and the code use different rules for a partial month.

**Spec text:**
- R-11: actual = Σ daily values **in the range**. Both rules follow this.
- R-16: `gain_m = max(0, SOT_m − SOT_(m−1))`; "the first month of the range uses the month before (outside the range)". It does not say what `SOT_(m−1)` is when month `m` is partial. Read literally, `SOT_(m−1)` = the full month before → QA rule.
- R-18: "Nov 2025 and Nov 2026 partial" but no rule for the comparison.

**Search of the whole Google Doc (30 Nov, all tabs, ~4.4M characters; comments not included):**
- No written decision for a partial month. No "same days" / "hari yang sama" / "tanggal yang sama" rule for gain. No PO note that names PHI-3110 or Yosia.
- "Parsial" appears only in R-18 ("Nov 2025 dan Nov 2026 parsial") and in the V1 target note ("target untuk range parsial dihitung prorata per hari", targets only, not gain).
- Spec open question 7 asks only SOT vs OPS and "positive only". It does not ask about a partial month.
- **Data Flow §4c (query sketch for the monthly gain)** is the only text that shows the calculation: it groups `production_actuals` by **calendar month** with `prod_date >= DATEADD(month, -1, @month_of_start) AND prod_date <= @end`, then `gain = month − LAG(month)`. This means:
  - the last month counts only up to `end_date` and is compared with the **full** month before (= QA rule, 9,495.347);
  - the first month of the range counts from day 1 of that month, also the days before `start_date`. Neither the code nor QA does this.
- So the spec text (R-16 + §4c) leans to the QA rule. The "decided by PO" comment in the code has no source in the doc.

**Decision needed (Q1 in `01`):** for a partial month, compare with
1. the same days one month earlier (code now; Nov 1–15 vs Oct 1–15), or
2. the full month before (QA; Nov 1–15 vs Oct 1–31).

Note: rule 2 gives a lower gain for a partial current month (half a month vs a full month), so a short last month nearly always shows 0. Rule 1 compares like with like.

**Done when:**
- The PO picks a rule, and the spec R-16 has the sentence for a partial month.
- With rule 1: QA updates the expected value (14,849.74) and the test `@phantomWebGainReport-010`. No code change.
- With rule 2: Yosia changes `MonthlyGains` (`before` = full month `m−1` for every month) and the unit tests; QA retests 9,495.347.

### PG-T02: 5 differences spec vs Figma / dev (PHI-3120)

**Report ([PHI-3120](https://digiitphi.atlassian.net/browse/PHI-3120), Low, To Do, PO Naya):** QA test status "Passed with note". The data is correct; only the behavior is not as the spec. Waiting for the PO per point.

| # | Point | Spec | Dev now | Who changes |
|---|---|---|---|---|
| 1 | Unit for a 1-day range | R-7: BOPD / MMSCFD | BBLS / MMSCF | **Decided (team):** spec follows Figma (update R-7) |
| 2 | Change tab Zona 9 → PHSS / PEP | R-6: range stays | Range goes back to the default | PO (Q2): FE fix or spec update |
| 3 | Title after an area chip | Spec V1: "Mutiara Production Summary" | "PHSS Production Summary" | PO (Q3): FE fix or spec update |
| 4 | Est. Revenue badge text | R-12: "vs. Previous period" | "vs. Selected Period" | PO (Q4): FE fix or spec update |
| 5 | Bulk Upload Start Date `2015-11-20` (ISO) | R-27: error "Use dd/mm/yyyy, for example 10/11/2026." | Accepted as VALID | PO (Q5): **BE** change in `POST …/bulk/validate` if the spec stays |

**Done when:** each point has a PO decision in `01`, and the spec or the code is changed.

### PG-T03 to PG-T07 (closed)

Closed in Jira on 27 Nov (PHI-3121, PHI-3125, PHI-3126, PHI-3127) and 30 Nov (PHI-3109). Not rechecked on dev in this file. Recheck only when QA opens them again.

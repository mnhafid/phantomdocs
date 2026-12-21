# 11 — Fix: the WO Modification Comparison shows each Action Plan field with display values

- **Ticket / PR:** WO-T63 (no Jira), phantom PR [#1738](https://github.com/oceaninov/phantom/pull/1738), branch `fix/WO-T63-modification-display` (commit `6cdff396`). Bruno: [#294](https://github.com/oceaninov/phi-phantom-collections/pull/294) (stacked on #275).
- **Recorded:** 21 Dec 2026
- **Status:** PR open. Work Order + Action Plan tests 681 / 681; full suite 7496, only the 27 known baseline failures. Curl on a local WebApi with the dev DB passed 21 Dec (WOs `0003/WO/OSF/2026`, `0325/WO/PO/2026`).

## Why

FE spec #15 (Notion "Work Order — API Spec (FE)"): `before` and `after` are display strings formatted by the backend. The Action Plan came as one row per key with the raw JSON the FE sent (ids), so the FE could not show "Gas 10 → 100". `request_to` showed a title-cased code ("Po").

## Changes

- `GET /work-order/{working_area}/{id}/modifications`:
    - One row per Action Plan field: `action_plan.{key}.{field}`; a nested object adds its name (`action_plan.choke_adjustment.choke.gas`). Label: "Choke Adjustment - Gas".
    - Values: dates "08 Dec 2026"; ids as names (well, compressor, contract no, bean setting, well test type); codes in words; true / false as Yes / No. An id with no name keeps the stored value.
    - `request_to`: the department name from `work_order.request_to` (`po` → "Production Operations").
- `GET .../histories`: no change.

## FE note

- Same response shape. The Action Plan rows are now one per field, so the summary cards count each changed field.
- No FE code change when the FE lists `fields[]` as it gets them. If the FE parsed the Action Plan JSON from `before` / `after`, remove that code.

## Data / migration

None. Read time only; old snapshots show the new rows at once.

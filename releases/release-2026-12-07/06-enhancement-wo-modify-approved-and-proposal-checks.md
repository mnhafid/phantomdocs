# 06 — Enhancement: Modify of an approved WO; plan checks when the Senior proposes

- **Ticket / PR:** WO-T61 (no Jira), TD65, phantom PR [#1682](https://github.com/oceaninov/phantom/pull/1682), branch `feat/wo-t57-ap-follows-wo` (commit `a95ce913`). Bruno: [#275](https://github.com/oceaninov/phi-phantom-collections/pull/275) (`a1096e5`).
- **Recorded:** 15 Dec 2026
- **Status:** PR open. Full test suite 7032, only the 27 known baseline failures. Curl on a local WebApi with the dev DB passed 15 Dec (31 requests, WOs `0323`–`0325`).

## Why

Scenario judge, 15 Dec: a WO whose disposition is refused by the WO-T60 re-check stayed `approved` with no way out. A date-only Modify and the WHC / SRP / ESP rules failed only at the Manager's approve. User 15 Dec: "Option A", "yes doit".

## Changes

- `PUT /work-order/{area}/{id}` (Modify): also accepts an `approved` WO at Level 1 / 2, from the Layer 1 user of the Level's flow (others: 403). The Level's process opens again and the normal review follows. A reject by the Level's Manager returns the WO to `approved` with the old values.
- WO detail `actions` on an `approved` WO: `modify` for the Layer 1 user of the Level's flow.
- Modify proposal: a Modify without an Action Plan key whose plan body changes (new WO dates) gets the plan checks at once. The WHC rules (PHSS, PEP) and the SRP / ESP rules (PEP) run at once. Same messages as before; only the moment changes.
- Old message "Only a work order in waiting_approval can be modified" is now "Only a work order in waiting_approval or approved can be modified".

## FE note

- Show the Modify button on an `approved` WO when `actions` has `modify`. Same Modify form and endpoint.
- After a Manager reject of that proposal, the WO is `approved` again: show `disposition` / `modify` from `actions`.

## Data / migration

None.

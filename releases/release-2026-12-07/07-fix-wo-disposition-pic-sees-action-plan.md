# 07 — Fix: the disposition PIC of a Work Order sees its Action Plan

- **Ticket / PR:** WO-T62 (no Jira), phantom PR [#1695](https://github.com/oceaninov/phantom/pull/1695), branch `fix/WO-T62-disposition-pic-sees-plan` (commit `216bfaca`).
- **Recorded:** 15 Dec 2026
- **Status:** PR open. Action Plan + Work Order tests 681 / 681; full suite 7104, only the 27 known baseline failures. Curl on a local WebApi with the dev DB passed 15 Dec (full Test #7.3, WO `0328/WO/PO/2026`, 37 requests; run in the PR comment).

## Why

Curl Test #7.3 on dev, 15 Dec: the OSF PIC (the disposition PIC) finishes the WO project and updates the Action Plan in the Finish Project pop-up, but the update gave 400 "Action plan not found". A plan that needs approval is visible only to its PICs (PHI-2442), and the WO disposition did not make the disposition PIC one of them.

## Changes

- Action Plan list, detail and update (PHSS and PEP): a disposition PIC of the plan's WO now sees the plan. The view permission (153 / 155) still applies.
- Other users do not change: a requestor PIC or an approver of the WO who is not a PIC of the plan still gets "not found".

## FE note

- No request or response change. The Finish Project pop-up can call the plan update for the disposition PIC; it no longer gets "not found".

## Data / migration

None. Old WOs work at once (the rule reads `work_order_pics`).

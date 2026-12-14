# 04 — Enhancement: Create Work Order makes the Action Plan; update of a Work Order Action Plan

- **Ticket / PR:** WO-T56 (no Jira), phantom PR [#1672](https://github.com/oceaninov/phantom/pull/1672), branch `feat/action-plan-update`
- **Recorded:** 14 Dec 2026
- **Status:** PR open (commit 8e346b91), not built or tested; migration not run on dev

## Why

User 12–14 Dec: an Action Plan comes from a Work Order or from a well. A WO Action Plan is made with the WO (when the WO needs one), waits for the WO approval, and is updated at Finish Project (PHI-3705) with the actual results.

## Changes

- New column `phss_action_plan.source` / `pep_action_plan.source` (`work_order` | `well`, default `well`). List and detail give `source`.
- `POST /work-order/{phss|pep}` (Create): one optional Action Plan key makes the AP in the same save: draft, `source = work_order`, `approval_status = waiting_approval`, WO number. Response: `action_plan_source`, `action_plan_id`.
- `POST /well-surveilence/action-plans/{phss|pep}/submit` with `draft_id` of a WO draft: 400 until the WO is approved (or later); then the normal approval. TD48 auto-approve removed.
- New `POST /well-surveilence/action-plans/{phss|pep}/{id}/update`: only `source = work_order`; no new approval; type, well, WO number, AL activity type / method locked; `pic_id` / `pic_ids` ignored; empty notes kept; 400 in `modify_in_approval` / `reject_in_approval`. Response adds `changed_fields`.
- Returned WO (Update Draft / Create with `id`): the key updates the linked AP.
- Final WO reject (changed 14 Dec): the AP gets `record_state = rejected` + `approval_status = rejected`, keeps the WO number and the WO link, and is final (update / submit → 400). List and detail return `record_state`.
- `waiting_approval` shows status `routing` (the `status=routing` filter does not change).
- Bruno: [phi-phantom-collections PR #272](https://github.com/oceaninov/phi-phantom-collections/pull/272) (on `feat/work-order`).
- Docs: `WorkOrder/04-Endpoint-Figma-Screens.md` section 17, `03` section 3.4, `07` WO-T56.

## Deploy steps

1. Run migration `20261212090000_AddActionPlanSource` (adds `source`, then sets `work_order` on APs linked by `work_orders.action_plan_id`).
   The UPDATEs run in `EXEC(N'...')`, so an idempotent script works (as `20261125063501_AddExecutionPicIdsToActionPlans`).
2. No Retina, no config.

## Verification

```bash
# WO Create with an Action Plan key → action_plan_id in the response
curl -s -X POST "$BASE/api/v1/work-order/phss" -H "Authorization: Bearer $TOKEN" \
  --form-string title=Test --form-string description=Test --form-string urgency_level=important \
  --form-string request_to=po --form-string field_id=$FIELD_ID --form-string start_date=01-01-2027 --form-string end_date=15-01-2027 \
  --form-string 'well_test={"well_id":"'$WELL_ID'","well_test":{"well_test_action":"schedule","contract_id":"'$CONTRACT_ID'","well_test_type":"production_test"}}' \
  | jq '.data | {wo_number, status, action_plan_source, action_plan_id}'

# Update the WO Action Plan
curl -s -X POST "$BASE/api/v1/well-surveilence/action-plans/phss/$AP_ID/update" -H "Authorization: Bearer $TOKEN" \
  -H 'Content-Type: application/json' \
  -d '{"action_plan_type":"well_test","well_id":"'$WELL_ID'","start_date":"05-01-2027","end_date":"12-01-2027","well_test":{"well_test_action":"schedule","contract_id":"'$CONTRACT_ID'","well_test_type":"production_test"}}' \
  | jq '.data'
# Expected: approval_status "waiting_approval", changed_fields ["start_date","end_date"]

# Submit before the WO is approved → 400
curl -s -X POST "$BASE/api/v1/well-surveilence/action-plans/phss/submit" -H "Authorization: Bearer $TOKEN" \
  -H 'Content-Type: application/json' -d '{"draft_id":"'$AP_ID'","action_plan_type":"well_test","well_id":"'$WELL_ID'","start_date":"05-01-2027","end_date":"12-01-2027","pic_ids":["'$PIC_ID'"],"well_test":{"well_test_action":"schedule","contract_id":"'$CONTRACT_ID'","well_test_type":"production_test"}}' | jq '.message'
```

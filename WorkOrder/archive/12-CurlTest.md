# Work Order: curl test of PR #1548 (26 Nov 2026)

- Branch `feat/work-order-approval-l0`, commit `b1993794` (includes `3bab64db`: the 2 fixes found by the first run on 26 Nov — a parallel approve gave 500, now 409; project category `other` had no task-name rule, so a WO project could not get a schedule). Local WebApi (`http://127.0.0.1:5099`, shown as `{{base_url}}`) on the **dev DB**.
- Quartz in RAM for the run (a local change to `ProjectReminderSetup.cs`, not staged, reverted after), so the shared `QRTZ_*` tables were not touched.
- Login: mock auth (`mock_auth_sessions`) with the `phi.wo.*` test users (`06` §4.5). Tokens are not written here.
- Migrations `AddProjectWorkType` and `AddWorkOrderRowVersion` applied on dev with `make db-update` (26 Nov).
- The notification template seed (`seed_work_order_notification_templates.sql`, 15 templates) is run on dev (26 Nov); section H reads the rows.
- Result: **65 / 69 pass**. F2–F5 failed with 500: SQL `Execution Timeout Expired` (30 s) on the shared dev DB during that minute, not a code error (no blocking session found after). Section F was run again 3 times on its own: each time one approve got 200, the other 409, and the WO moved one layer only (3 / 3 pass). The first run of the day (before the seed) also passed F.
- Test data kept on dev: the 5 routes below, WOs "Curl A/B/C/D1/D2/F 0918" and project CURL-0918-A.

| # | Case | User | HTTP | Expected | Result |
|---|---|---|---|---|---|
| S1 | create route wo_approve_level_0 (WO PO approve L0 (curl 0918)) | `phi.wo.po.pic` | 200 | 200 | Pass |
| S2 | create route wo_reject_level_0 (WO PO reject L0 (curl 0918)) | `phi.wo.po.pic` | 200 | 200 | Pass |
| S3 | create route wo_approve_level_1 (WO OSF approve L1 (curl 0918)) | `phi.wo.osf.pic` | 200 | 200 | Pass |
| S4 | create route wo_reject_level_1 (WO OSF reject L1 (curl 0918)) | `phi.wo.osf.pic` | 200 | 200 | Pass |
| S5 | create route wo_approve_level_2 (WO Project approve L2 (curl 0918)) | `phi.wo.prj.pic` | 200 | 200 | Pass |
| A1 | create WO "Curl A 0918" | `phi.wo.po.pic` | 200 | 200 | Pass |
| A2 | target Senior cannot see it before Level 0 is done | `phi.wo.osf.senior` | 404 | 404 | Pass |
| A3 | Layer 2 Manager approves at Layer 1 (not the current step) | `phi.wo.po.manager` | 403 | 403 | Pass |
| A4 | Layer 1 Senior approves | `phi.wo.po.senior` | 200 | 200 | Pass |
| A5 | Layer 2 Manager approves → Level 1, flow picked automatically | `phi.wo.po.manager` | 200 | 200 | Pass |
| A6 | details as the target Senior (actions) | `phi.wo.osf.senior` | 200 | 200 | Pass |
| A7 | approvers of Level 1 (auto-copied) | `phi.wo.osf.senior` | 200 | 200 | Pass |
| A8 | my approval list (work_order type) | `phi.wo.osf.senior` | 200 | 200 | Pass |
| A9 | set approval flow again (already automatic) | `phi.wo.osf.senior` | 400 | 400 | Pass |
| A10 | target Senior modifies (proposal) | `phi.wo.osf.senior` | 200 | 200 | Pass |
| A11 | target Manager approves the change → requestor Manager | `phi.wo.osf.manager` | 200 | 200 | Pass |
| A12 | requestor Manager approves the change → Approved with the proposal | `phi.wo.po.manager` | 200 | 200 | Pass |
| A13 | details: title changed, actions transfer + disposition | `phi.wo.osf.senior` | 200 | 200 | Pass |
| A14 | transfer options | `phi.wo.osf.senior` | 200 | 200 | Pass |
| A15 | transfer to Project → Level 2, flow picked automatically | `phi.wo.osf.senior` | 200 | 200 | Pass |
| A16 | second transfer is refused | `phi.wo.osf.senior` | 400 | 400 | Pass |
| A17 | Level 2 Senior approves | `phi.wo.prj.senior` | 200 | 200 | Pass |
| A18 | disposition ABI/NBD by Project is refused (only OSF) | `phi.wo.prj.senior` | 400 | 400 | Pass |
| A19 | disposition ABO Routine | `phi.wo.prj.senior` | 200 | 200 | Pass |
| A20 | project prefill (category other, work_type routine) | `phi.wo.prj.pic` | 200 | 200 | Pass |
| A21 | history (requestor) | `phi.wo.po.pic` | 200 | 200 | Pass |
| B1 | create WO "Curl B 0918" | `phi.wo.po.pic` | 200 | 200 | Pass |
| B2 | Senior rejects → reject round | `phi.wo.po.senior` | 200 | 200 | Pass |
| B3 | a user not on the reject level decides | `phi.wo.po.manager` | 403 | 403 | Pass |
| B4 | reject level 1 cancels → back to the Senior | `phi.wo.po.senior2` | 200 | 200 | Pass |
| B5 | Senior rejects again | `phi.wo.po.senior` | 200 | 200 | Pass |
| B6 | reject level 1 confirms | `phi.wo.po.senior2` | 200 | 200 | Pass |
| B7 | reject level 2 confirms → Rejected | `phi.wo.po.manager` | 200 | 200 | Pass |
| B8 | approve a rejected WO | `phi.wo.po.senior` | 400 | 400 | Pass |
| C1 | create WO "Curl C 0918" | `phi.wo.po.pic` | 200 | 200 | Pass |
| C2 | Senior approves | `phi.wo.po.senior` | 200 | 200 | Pass |
| C3 | Manager approves → Level 1 | `phi.wo.po.manager` | 200 | 200 | Pass |
| C4 | reject without remarks | `phi.wo.osf.senior` | 400 | 400 | Pass |
| C5 | target Senior rejects → reject round | `phi.wo.osf.senior` | 200 | 200 | Pass |
| C6 | reject route user confirms → Rejected | `phi.wo.osf.manager` | 200 | 200 | Pass |
| D1 | create WO "Curl D1 0918" | `phi.wo.po.pic` | 200 | 200 | Pass |
| D2 | create WO "Curl D2 0918" | `phi.wo.po.pic` | 200 | 200 | Pass |
| D3 | Senior modifies the end date (proposal) | `phi.wo.po.senior` | 200 | 200 | Pass |
| D4 | Manager rejects the change → back to Layer 1, old end date | `phi.wo.po.manager` | 200 | 200 | Pass |
| D5 | details: end date unchanged | `phi.wo.po.pic` | 200 | 200 | Pass |
| D6 | bulk approve (2 WOs + 1 unknown id) | `phi.wo.po.senior` | 200 | 200 | Pass |
| D7 | users by permission 276, department Production Operations | `phi.wo.po.pic` | 200 | 200 | Pass |
| D8 | view-only guest of the target department | `phi.wo.osf.guest` | 200 | 200 | Pass |
| D9 | approvers of a WO the caller cannot see | `phi.wo.osf.guest` | 404 | 404 | Pass |
| E0 | project prefill for WO A | `phi.wo.prj.pic` | 200 | 200 | Pass |
| E1 | project for a WO that has no disposition yet is refused | `phi.wo.prj.pic` | 400 | 400 | Pass |
| E2 | create the project of WO A (category other, work_type routine, no WBS) | `phi.wo.prj.pic` | 201 | 201 | Pass |
| E3 | project detail returns work_order_id and work_type | `phi.wo.prj.pic` | 200 | 200 | Pass |
| E4 | WO status while the project is a draft | `phi.wo.po.pic` | 200 | 200 | Pass |
| E4b | add a one-task simple schedule (submit needs a task) | `phi.wo.prj.pic` | 201 | 201 | Pass |
| E5 | submit the project | `phi.wo.prj.pic` | 200 | 200 | Pass |
| E6 | WO status after submit → project_approval | `phi.wo.po.pic` | 200 | 200 | Pass |
| E7 | project approver approves | `phi.wo.prj.manager` | 200 | 200 | Pass |
| E8 | WO status after the project approval → on_going | `phi.wo.po.pic` | 200 | 200 | Pass |
| E9 | WO history has project_status_changed rows | `phi.wo.po.pic` | 200 | 200 | Pass |
| F1 | create WO "Curl F 0918" | `phi.wo.po.pic` | 200 | 200 | Pass |
| F2 | Senior approve #1 (sent at the same time) | `phi.wo.po.senior` | 500 | (200, 400, 409) | FAIL |
| F3 | Senior approve #2 (sent at the same time) | `phi.wo.po.senior` | 500 | (200, 400, 409) | FAIL |
| F4 | exactly one approve wins, the other gets 409 (or 400 when it came after) | `-` | 500/500 | 200 + 409/400 | FAIL FAIL codes ['500', '500'] |
| F5 | WO moved one layer only (Layer 2) | `phi.wo.po.pic` | 500 | 200 | FAIL |
| G1 | WO number uses the default format 0000/WO/PO/yyyy | `phi.wo.po.pic` | 200 | 200 | Pass |
| H1 | WO A: submit, Level 0, target, change, transfer, disposition | `SQL` | 16 | 10 pairs | Pass |
| H2 | WO B: reject round, cancel, final reject | `SQL` | 9 | 3 pairs | Pass |
| H3 | WO D1: change refused by the Manager | `SQL` | 7 | 2 pairs | Pass |

## Requests and responses

### Setup: approval routes (TD34)

#### S1 create route wo_approve_level_0 (WO PO approve L0 (curl 0918))
User `phi.wo.po.pic` · expected HTTP 200 · got **200** · Pass

```bash
curl -X POST "{{base_url}}/api/v1/approval-routes" -H "Authorization: Bearer <token of phi.wo.po.pic>" -H "Content-Type: application/json" -d '{"title": "WO PO approve L0 (curl 0918)", "description": "Curl test 26 Nov (wo_approve_level_0)", "category": "wo_approve_level_0", "approvers": [{"level": 1, "sla_days": 2, "users": [{"id": "0b000000-0000-0000-0000-000000000602"}]}, {"level": 2, "sla_days": 1, "users": [{"id": "0b000000-0000-0000-0000-000000000604"}]}]}'
```

```json
{
  "process_time": "1879.58ms",
  "status": "success",
  "code": "00",
  "message": "Create approval route succeed"
}
```

Route id: `87acd375-d296-401c-8e1f-ad6fa034693c`

#### S2 create route wo_reject_level_0 (WO PO reject L0 (curl 0918))
User `phi.wo.po.pic` · expected HTTP 200 · got **200** · Pass

```bash
curl -X POST "{{base_url}}/api/v1/approval-routes" -H "Authorization: Bearer <token of phi.wo.po.pic>" -H "Content-Type: application/json" -d '{"title": "WO PO reject L0 (curl 0918)", "description": "Curl test 26 Nov (wo_reject_level_0)", "category": "wo_reject_level_0", "approvers": [{"level": 1, "sla_days": 1, "users": [{"id": "0b000000-0000-0000-0000-000000000603"}]}, {"level": 2, "sla_days": 1, "users": [{"id": "0b000000-0000-0000-0000-000000000604"}]}]}'
```

```json
{
  "process_time": "646.20ms",
  "status": "success",
  "code": "00",
  "message": "Create approval route succeed"
}
```

Route id: `debeb4e9-b275-4a7d-be46-9514255b0479`

#### S3 create route wo_approve_level_1 (WO OSF approve L1 (curl 0918))
User `phi.wo.osf.pic` · expected HTTP 200 · got **200** · Pass

```bash
curl -X POST "{{base_url}}/api/v1/approval-routes" -H "Authorization: Bearer <token of phi.wo.osf.pic>" -H "Content-Type: application/json" -d '{"title": "WO OSF approve L1 (curl 0918)", "description": "Curl test 26 Nov (wo_approve_level_1)", "category": "wo_approve_level_1", "approvers": [{"level": 1, "sla_days": 2, "users": [{"id": "0b000000-0000-0000-0000-000000000606"}]}, {"level": 2, "sla_days": 1, "users": [{"id": "0b000000-0000-0000-0000-000000000607"}]}]}'
```

```json
{
  "process_time": "691.74ms",
  "status": "success",
  "code": "00",
  "message": "Create approval route succeed"
}
```

Route id: `89ca5408-76c9-4ba5-80bc-e8d961515e77`

#### S4 create route wo_reject_level_1 (WO OSF reject L1 (curl 0918))
User `phi.wo.osf.pic` · expected HTTP 200 · got **200** · Pass

```bash
curl -X POST "{{base_url}}/api/v1/approval-routes" -H "Authorization: Bearer <token of phi.wo.osf.pic>" -H "Content-Type: application/json" -d '{"title": "WO OSF reject L1 (curl 0918)", "description": "Curl test 26 Nov (wo_reject_level_1)", "category": "wo_reject_level_1", "approvers": [{"level": 1, "sla_days": 1, "users": [{"id": "0b000000-0000-0000-0000-000000000607"}]}]}'
```

```json
{
  "process_time": "667.94ms",
  "status": "success",
  "code": "00",
  "message": "Create approval route succeed"
}
```

Route id: `8bcfe964-9b13-4812-82ad-0d636b05fd28`

#### S5 create route wo_approve_level_2 (WO Project approve L2 (curl 0918))
User `phi.wo.prj.pic` · expected HTTP 200 · got **200** · Pass

```bash
curl -X POST "{{base_url}}/api/v1/approval-routes" -H "Authorization: Bearer <token of phi.wo.prj.pic>" -H "Content-Type: application/json" -d '{"title": "WO Project approve L2 (curl 0918)", "description": "Curl test 26 Nov (wo_approve_level_2)", "category": "wo_approve_level_2", "approvers": [{"level": 1, "sla_days": 2, "users": [{"id": "0b000000-0000-0000-0000-000000000609"}]}, {"level": 2, "sla_days": 1, "users": [{"id": "0b000000-0000-0000-0000-000000000610"}]}]}'
```

```json
{
  "process_time": "872.60ms",
  "status": "success",
  "code": "00",
  "message": "Create approval route succeed"
}
```

Route id: `36bc07b2-e7bd-4fd1-a43e-0fb468ecea74`

### A. Happy flow: Level 0 → Level 1 (auto flow) → Modify → Transfer → Level 2 (auto flow) → Disposition → prefill

#### A1 create WO "Curl A 0918"
User `phi.wo.po.pic` · expected HTTP 200 · got **200** · Pass

```bash
curl -X POST "{{base_url}}/api/v1/work-order/phss" -H "Authorization: Bearer <token of phi.wo.po.pic>" --form-string 'title=Curl A 0918' --form-string 'description=Curl test PR #1548' --form-string 'urgency_level=important' --form-string 'request_to=osf' --form-string 'field_id=8248bb0c-a37c-423c-9ce6-36c592f79906' --form-string 'start_date=01-12-2026' --form-string 'end_date=15-12-2026' --form-string 'approval_route_id=87acd375-d296-401c-8e1f-ad6fa034693c' --form-string 'budget_type=["abo_routine"]'
```

```json
{
  "data": {
    "id": "170fefb6-e2bc-4a91-b799-aeae013a3b45",
    "wo_number": "0048/WO/PO/2026",
    "status": "waiting_approval",
    "current_level": 0,
    "current_layer": 1,
    "created_date": "26-11-2026",
    "attachment_count": 0
  },
  "process_time": "3865.88ms",
  "status": "success",
  "code": "00",
  "message": "Create work order succeed"
}
```

#### A2 target Senior cannot see it before Level 0 is done
User `phi.wo.osf.senior` · expected HTTP 404 · got **404** · Pass

```bash
curl -X GET "{{base_url}}/api/v1/work-order/170fefb6-e2bc-4a91-b799-aeae013a3b45" -H "Authorization: Bearer <token of phi.wo.osf.senior>"
```

```json
{
  "error_data": {
    "title": "Failed",
    "description": "Work order not found",
    "icon": "https://storage.googleapis.com/phi-dev-bucket/assets/failed-icon.png",
    "primary_text": "OK",
    "secondary_text": "",
    "primary_link": "",
    "secondary_link": "",
    "dismissed_link": ""
  },
  "process_time": "490.89ms",
  "status": "failed",
  "code": "01",
  "message": "Work order not found"
}
```

#### A3 Layer 2 Manager approves at Layer 1 (not the current step)
User `phi.wo.po.manager` · expected HTTP 403 · got **403** · Pass

```bash
curl -X POST "{{base_url}}/api/v1/work-order/170fefb6-e2bc-4a91-b799-aeae013a3b45/approve" -H "Authorization: Bearer <token of phi.wo.po.manager>" -H "Content-Type: application/json" -d '{}'
```

```json
{
  "error_data": {
    "title": "Failed",
    "description": "You are not an approver of the current step of this work order",
    "icon": "https://storage.googleapis.com/phi-dev-bucket/assets/failed-icon.png",
    "primary_text": "OK",
    "secondary_text": "",
    "primary_link": "",
    "secondary_link": "",
    "dismissed_link": ""
  },
  "process_time": "516.40ms",
  "status": "failed",
  "code": "01",
  "message": "You are not an approver of the current step of this work order"
}
```

#### A4 Layer 1 Senior approves
User `phi.wo.po.senior` · expected HTTP 200 · got **200** · Pass

```bash
curl -X POST "{{base_url}}/api/v1/work-order/170fefb6-e2bc-4a91-b799-aeae013a3b45/approve" -H "Authorization: Bearer <token of phi.wo.po.senior>" -H "Content-Type: application/json" -d '{"remarks": "OK Senior"}'
```

```json
{
  "data": {
    "id": "170fefb6-e2bc-4a91-b799-aeae013a3b45",
    "wo_number": "0048/WO/PO/2026",
    "status": "waiting_approval",
    "current_level": 0,
    "current_layer": 2
  },
  "process_time": "2203.85ms",
  "status": "success",
  "code": "00",
  "message": "Approve work order succeed"
}
```

#### A5 Layer 2 Manager approves → Level 1, flow picked automatically
User `phi.wo.po.manager` · expected HTTP 200 · got **200** · Pass

```bash
curl -X POST "{{base_url}}/api/v1/work-order/170fefb6-e2bc-4a91-b799-aeae013a3b45/approve" -H "Authorization: Bearer <token of phi.wo.po.manager>" -H "Content-Type: application/json" -d '{"remarks": "OK Manager"}'
```

```json
{
  "data": {
    "id": "170fefb6-e2bc-4a91-b799-aeae013a3b45",
    "wo_number": "0048/WO/PO/2026",
    "status": "waiting_approval",
    "current_level": 1,
    "current_layer": 1
  },
  "process_time": "2821.91ms",
  "status": "success",
  "code": "00",
  "message": "Approve work order succeed"
}
```

#### A6 details as the target Senior (actions)
User `phi.wo.osf.senior` · expected HTTP 200 · got **200** · Pass

```bash
curl -X GET "{{base_url}}/api/v1/work-order/170fefb6-e2bc-4a91-b799-aeae013a3b45" -H "Authorization: Bearer <token of phi.wo.osf.senior>"
```

```json
{
  "data": {
    "id": "170fefb6-e2bc-4a91-b799-aeae013a3b45",
    "wo_number": "0048/WO/PO/2026",
    "title": "Curl A 0918",
    "description": "Curl test PR #1548",
    "urgency_level": "important",
    "requestor_department": "Production Operations",
    "request_to": "osf",
    "request_to_department": "Operation & Surface Facilities",
    "function": null,
    "category": null,
    "type_service": null,
    "schedule_kind": "project",
    "field_id": "8248bb0c-a37c-423c-9ce6-36c592f79906",
    "area_id": null,
    "location": null,
    "start_date": "01-12-2026",
    "end_date": "15-12-2026",
    "wbs": [],
    "rkap_id": null,
    "budget_type": "abo_routine",
    "production_impact": {
      "production_gain_gas": null,
      "production_gain_oil": null,
      "loss_avoidance_gas": null,
      "loss_avoidance_oil": null,
      "lpo_potential_gas": null,
      "lpo_potential_oil": null
    },
    "status": "waiting_approval",
    "current_level": 1,
    "current_layer": 1,
    "no_reject": false,
    "transferred_to_department": null,
    "transferred_sub_department": null,
    "disposition_work_type": null,
    "created_by": "0b000000-0000-0000-0000-000000000601",
    "created_date": "26-11-2026 09:19",
    "submitted_date": "26-11-2026 09:19",
    "approve_date": null,
    "pics": [],
    "attachments": [],
    "steps": [
      {
        "user_id": "0b000000-0000-0000-0000-000000000602",
        "full_name": "WO PO Senior",
        "position": "SENIOR",
        "level": 0,
        "layer": 1,
        "sla_days": null
      },
      {
        "user_id": "0b000000-0000-0000-0000-000000000604",
        "full_name": "WO PO Manager",
        "position": "MANAGER",
        "level": 0,
        "layer": 2,
        "sla_days": null
      },
      {
        "user_id": "0b000000-0000-0000-0000-000000000606",
        "full_name": "WO OSF Senior",
        "position": "SENIOR",
        "level": 1,
        "layer": 1,
        "sla_days": 2
      },
      {
        "user_id": "0b000000-0000-0000-0000-000000000607",
        "full_name": "WO OSF Manager",
        "position": "MANAGER",
        "level": 1,
        "layer": 2,
        "sla_days": 1
      }
    ],
    "actions": [
      "approve",
      "modify",
      "reject"
    ]
  },
  "process_time": "2316.74ms",
  "status": "success",
  "code": "00",
  "message": "Get work order detail succeed"
}
```

#### A7 approvers of Level 1 (auto-copied)
User `phi.wo.osf.senior` · expected HTTP 200 · got **200** · Pass

```bash
curl -X GET "{{base_url}}/api/v1/work-order/170fefb6-e2bc-4a91-b799-aeae013a3b45/approvers?level=1" -H "Authorization: Bearer <token of phi.wo.osf.senior>"
```

```json
{
  "data": [
    {
      "user_id": "0b000000-0000-0000-0000-000000000606",
      "full_name": "WO OSF Senior",
      "position": "SENIOR",
      "level": 1,
      "layer": 1,
      "sla_days": 2
    },
    {
      "user_id": "0b000000-0000-0000-0000-000000000607",
      "full_name": "WO OSF Manager",
      "position": "MANAGER",
      "level": 1,
      "layer": 2,
      "sla_days": 1
    }
  ],
  "process_time": "809.41ms",
  "status": "success",
  "code": "00",
  "message": "Get work order step approvers succeed"
}
```

#### A8 my approval list (work_order type)
User `phi.wo.osf.senior` · expected HTTP 200 · got **200** · Pass

```bash
curl -X GET "{{base_url}}/api/v1/my-approval-list?approval_type=work_order" -H "Authorization: Bearer <token of phi.wo.osf.senior>"
```

```json
{
  "data": {
    "project_approval": {
      "on_track": [],
      "near_due": [],
      "delayed": []
    },
    "contract_approval": {
      "on_track": [],
      "near_due": [],
      "delayed": []
    },
    "spk_approval": {
      "on_track": [],
      "near_due": [],
      "delayed": []
    },
    "spk_boq_progress_approval": {
      "on_track": [],
      "near_due": [],
      "delayed": []
    },
    "project_rebaseline_approval": {
      "on_track": [],
      "near_due": [],
      "delayed": []
    },
    "eur_update_approval": {
      "on_track": [],
      "near_due": [],
      "delayed": []
    },
    "action_plan_review": {
      "on_track": [],
      "near_due": [],
      "delayed": []
    },
    "action_plan_approval": {
      "on_track": [],
      "near_due": [],
      "delayed": []
    },
    "work_order_approval": {
      "on_track": [
        {
          "work_order_id": "170fefb6-e2bc-4a91-b799-aeae013a3b45",
          "wo_number": "0048/WO/PO/2026",
          "title": "Curl A 0918",
          "urgency_level": "important",
          "requestor_department": "Production Operations",
          "status": "waiting_approval",
          "current_level": 1,
          "current_layer": 1,
          "due_date": "30-11-2026",
          "days_overdue": 0
        }
      ],
      "near_due": [],
      "delayed": []
    }
  },
  "process_time": "683.57ms",
  "status": "success",
  "code": "",
  "message": "Get my approval list succeed"
}
```

#### A9 set approval flow again (already automatic)
User `phi.wo.osf.senior` · expected HTTP 400 · got **400** · Pass

```bash
curl -X POST "{{base_url}}/api/v1/work-order/170fefb6-e2bc-4a91-b799-aeae013a3b45/approval-flow" -H "Authorization: Bearer <token of phi.wo.osf.senior>" -H "Content-Type: application/json" -d '{}'
```

```json
{
  "error_data": {
    "title": "Failed",
    "description": "Level 1 already has an approval flow",
    "icon": "https://storage.googleapis.com/phi-dev-bucket/assets/failed-icon.png",
    "primary_text": "OK",
    "secondary_text": "",
    "primary_link": "",
    "secondary_link": "",
    "dismissed_link": ""
  },
  "process_time": "401.21ms",
  "status": "failed",
  "code": "01",
  "message": "Level 1 already has an approval flow"
}
```

#### A10 target Senior modifies (proposal)
User `phi.wo.osf.senior` · expected HTTP 200 · got **200** · Pass

```bash
curl -X POST "{{base_url}}/api/v1/work-order/170fefb6-e2bc-4a91-b799-aeae013a3b45/modify" -H "Authorization: Bearer <token of phi.wo.osf.senior>" --form-string 'title=Curl A 0918 (changed by OSF)' --form-string 'remarks=change title'
```

```json
{
  "data": {
    "id": "170fefb6-e2bc-4a91-b799-aeae013a3b45",
    "wo_number": "0048/WO/PO/2026",
    "status": "modification_review",
    "current_level": 1,
    "current_layer": 2
  },
  "process_time": "2098.93ms",
  "status": "success",
  "code": "00",
  "message": "Modify work order succeed"
}
```

#### A11 target Manager approves the change → requestor Manager
User `phi.wo.osf.manager` · expected HTTP 200 · got **200** · Pass

```bash
curl -X POST "{{base_url}}/api/v1/work-order/170fefb6-e2bc-4a91-b799-aeae013a3b45/modification/decision" -H "Authorization: Bearer <token of phi.wo.osf.manager>" -H "Content-Type: application/json" -d '{"decision": "approve"}'
```

```json
{
  "data": {
    "id": "170fefb6-e2bc-4a91-b799-aeae013a3b45",
    "wo_number": "0048/WO/PO/2026",
    "status": "modification_review",
    "current_level": 0,
    "current_layer": 2
  },
  "process_time": "2235.89ms",
  "status": "success",
  "code": "00",
  "message": "Decide work order modification succeed"
}
```

#### A12 requestor Manager approves the change → Approved with the proposal
User `phi.wo.po.manager` · expected HTTP 200 · got **200** · Pass

```bash
curl -X POST "{{base_url}}/api/v1/work-order/170fefb6-e2bc-4a91-b799-aeae013a3b45/modification/decision" -H "Authorization: Bearer <token of phi.wo.po.manager>" -H "Content-Type: application/json" -d '{"decision": "approve", "remarks": "OK"}'
```

```json
{
  "data": {
    "id": "170fefb6-e2bc-4a91-b799-aeae013a3b45",
    "wo_number": "0048/WO/PO/2026",
    "status": "approved",
    "current_level": 1,
    "current_layer": 1
  },
  "process_time": "1541.82ms",
  "status": "success",
  "code": "00",
  "message": "Decide work order modification succeed"
}
```

#### A13 details: title changed, actions transfer + disposition
User `phi.wo.osf.senior` · expected HTTP 200 · got **200** · Pass

```bash
curl -X GET "{{base_url}}/api/v1/work-order/170fefb6-e2bc-4a91-b799-aeae013a3b45" -H "Authorization: Bearer <token of phi.wo.osf.senior>"
```

```json
{
  "data": {
    "id": "170fefb6-e2bc-4a91-b799-aeae013a3b45",
    "wo_number": "0048/WO/PO/2026",
    "title": "Curl A 0918 (changed by OSF)",
    "description": "Curl test PR #1548",
    "urgency_level": "important",
    "requestor_department": "Production Operations",
    "request_to": "osf",
    "request_to_department": "Operation & Surface Facilities",
    "function": null,
    "category": null,
    "type_service": null,
    "schedule_kind": "project",
    "field_id": "8248bb0c-a37c-423c-9ce6-36c592f79906",
    "area_id": null,
    "location": null,
    "start_date": "01-12-2026",
    "end_date": "15-12-2026",
    "wbs": [],
    "rkap_id": null,
    "budget_type": "abo_routine",
    "production_impact": {
      "production_gain_gas": null,
      "production_gain_oil": null,
      "loss_avoidance_gas": null,
      "loss_avoidance_oil": null,
      "lpo_potential_gas": null,
      "lpo_potential_oil": null
    },
    "status": "approved",
    "current_level": 1,
    "current_layer": 1,
    "no_reject": false,
    "transferred_to_department": null,
    "transferred_sub_department": null,
    "disposition_work_type": null,
    "created_by": "0b000000-0000-0000-0000-000000000601",
    "created_date": "26-11-2026 09:19",
    "submitted_date": "26-11-2026 09:19",
    "approve_date": "26-11-2026 09:19",
    "pics": [],
    "attachments": [],
    "steps": [
      {
        "user_id": "0b000000-0000-0000-0000-000000000604",
        "full_name": "WO PO Manager",
        "position": "MANAGER",
        "level": 0,
        "layer": 2,
        "sla_days": null
      },
      {
        "user_id": "0b000000-0000-0000-0000-000000000606",
        "full_name": "WO OSF Senior",
        "position": "SENIOR",
        "level": 1,
        "layer": 1,
        "sla_days": 2
      },
      {
        "user_id": "0b000000-0000-0000-0000-000000000607",
        "full_name": "WO OSF Manager",
        "position": "MANAGER",
        "level": 1,
        "layer": 2,
        "sla_days": 1
      }
    ],
    "actions": [
      "transfer",
      "disposition"
    ]
  },
  "process_time": "841.61ms",
  "status": "success",
  "code": "00",
  "message": "Get work order detail succeed"
}
```

#### A14 transfer options
User `phi.wo.osf.senior` · expected HTTP 200 · got **200** · Pass

```bash
curl -X GET "{{base_url}}/api/v1/work-order/170fefb6-e2bc-4a91-b799-aeae013a3b45/transfer-options" -H "Authorization: Bearer <token of phi.wo.osf.senior>"
```

```json
{
  "data": {
    "departments": [],
    "sub_units": []
  },
  "process_time": "888.58ms",
  "status": "success",
  "code": "00",
  "message": "Get work order transfer options succeed"
}
```

#### A15 transfer to Project → Level 2, flow picked automatically
User `phi.wo.osf.senior` · expected HTTP 200 · got **200** · Pass

```bash
curl -X POST "{{base_url}}/api/v1/work-order/170fefb6-e2bc-4a91-b799-aeae013a3b45/transfer" -H "Authorization: Bearer <token of phi.wo.osf.senior>" -H "Content-Type: application/json" -d '{"department": "Project", "sub_unit": "PE", "pic_ids": ["0b000000-0000-0000-0000-000000000608"], "notes": "Project scope"}'
```

```json
{
  "data": {
    "id": "170fefb6-e2bc-4a91-b799-aeae013a3b45",
    "wo_number": "0048/WO/PO/2026",
    "status": "waiting_approval",
    "current_level": 2,
    "current_layer": 1
  },
  "process_time": "4837.21ms",
  "status": "success",
  "code": "00",
  "message": "Transfer work order succeed"
}
```

#### A16 second transfer is refused
User `phi.wo.osf.senior` · expected HTTP 400 · got **400** · Pass

```bash
curl -X POST "{{base_url}}/api/v1/work-order/170fefb6-e2bc-4a91-b799-aeae013a3b45/transfer" -H "Authorization: Bearer <token of phi.wo.osf.senior>" -H "Content-Type: application/json" -d '{"department": "Project"}'
```

```json
{
  "error_data": {
    "title": "Failed",
    "description": "Only a work order Approved at Level 1, not transferred before, can be transferred",
    "icon": "https://storage.googleapis.com/phi-dev-bucket/assets/failed-icon.png",
    "primary_text": "OK",
    "secondary_text": "",
    "primary_link": "",
    "secondary_link": "",
    "dismissed_link": ""
  },
  "process_time": "232.26ms",
  "status": "failed",
  "code": "01",
  "message": "Only a work order Approved at Level 1, not transferred before, can be transferred"
}
```

#### A17 Level 2 Senior approves
User `phi.wo.prj.senior` · expected HTTP 200 · got **200** · Pass

```bash
curl -X POST "{{base_url}}/api/v1/work-order/170fefb6-e2bc-4a91-b799-aeae013a3b45/approve" -H "Authorization: Bearer <token of phi.wo.prj.senior>" -H "Content-Type: application/json" -d '{}'
```

```json
{
  "data": {
    "id": "170fefb6-e2bc-4a91-b799-aeae013a3b45",
    "wo_number": "0048/WO/PO/2026",
    "status": "approved",
    "current_level": 2,
    "current_layer": 1
  },
  "process_time": "1687.32ms",
  "status": "success",
  "code": "00",
  "message": "Approve work order succeed"
}
```

#### A18 disposition ABI/NBD by Project is refused (only OSF)
User `phi.wo.prj.senior` · expected HTTP 400 · got **400** · Pass

```bash
curl -X POST "{{base_url}}/api/v1/work-order/170fefb6-e2bc-4a91-b799-aeae013a3b45/disposition" -H "Authorization: Bearer <token of phi.wo.prj.senior>" -H "Content-Type: application/json" -d '{"work_type": "abinbd", "pic_ids": ["0b000000-0000-0000-0000-000000000608"]}'
```

```json
{
  "error_data": {
    "title": "Failed",
    "description": "work_type abinbd is only for Operation & Surface Facilities, Operations & Surface Facilities",
    "icon": "https://storage.googleapis.com/phi-dev-bucket/assets/failed-icon.png",
    "primary_text": "OK",
    "secondary_text": "",
    "primary_link": "",
    "secondary_link": "",
    "dismissed_link": ""
  },
  "process_time": "383.31ms",
  "status": "failed",
  "code": "01",
  "message": "work_type abinbd is only for Operation & Surface Facilities, Operations & Surface Facilities"
}
```

#### A19 disposition ABO Routine
User `phi.wo.prj.senior` · expected HTTP 200 · got **200** · Pass

```bash
curl -X POST "{{base_url}}/api/v1/work-order/170fefb6-e2bc-4a91-b799-aeae013a3b45/disposition" -H "Authorization: Bearer <token of phi.wo.prj.senior>" -H "Content-Type: application/json" -d '{"work_type": "abo_routine", "pic_ids": ["0b000000-0000-0000-0000-000000000608"], "notes": "routine work"}'
```

```json
{
  "data": {
    "id": "170fefb6-e2bc-4a91-b799-aeae013a3b45",
    "wo_number": "0048/WO/PO/2026",
    "status": "project_preparation",
    "current_level": 2,
    "current_layer": 1
  },
  "process_time": "1300.81ms",
  "status": "success",
  "code": "00",
  "message": "Create work order disposition succeed"
}
```

#### A20 project prefill (category other, work_type routine)
User `phi.wo.prj.pic` · expected HTTP 200 · got **200** · Pass

```bash
curl -X GET "{{base_url}}/api/v1/work-order/170fefb6-e2bc-4a91-b799-aeae013a3b45/project-prefill" -H "Authorization: Bearer <token of phi.wo.prj.pic>"
```

```json
{
  "data": {
    "work_order_id": "170fefb6-e2bc-4a91-b799-aeae013a3b45",
    "project_number": "0048/WO/PO/2026",
    "description": "Curl A 0918 (changed by OSF)",
    "category": "other",
    "work_type": "routine",
    "field_id": "8248bb0c-a37c-423c-9ce6-36c592f79906",
    "area_id": null,
    "rkap_id": null,
    "wbs": [],
    "department": "Project",
    "schedule_kind": "project",
    "disposition_work_type": "abo_routine",
    "pic_ids": [
      "0B000000-0000-0000-0000-000000000608"
    ],
    "start_date": "01-12-2026",
    "end_date": "15-12-2026"
  },
  "process_time": "497.01ms",
  "status": "success",
  "code": "00",
  "message": "Get work order project prefill succeed"
}
```

#### A21 history (requestor)
User `phi.wo.po.pic` · expected HTTP 200 · got **200** · Pass

```bash
curl -X GET "{{base_url}}/api/v1/work-order/170fefb6-e2bc-4a91-b799-aeae013a3b45/histories" -H "Authorization: Bearer <token of phi.wo.po.pic>"
```

```json
{
  "data": {
    "cycles": [
      {
        "cycle": 1,
        "current": false,
        "steps": [
          {
            "level": 0,
            "layer": 1,
            "status": "approved",
            "actor": "WO PO Senior",
            "received_at": "26-11-2026 09:19",
            "action_at": "26-11-2026 09:19",
            "duration": "0h 0m",
            "remarks": "OK Senior"
          },
          {
            "level": 0,
            "layer": 2,
            "status": "approved",
            "actor": "WO PO Manager",
            "received_at": "26-11-2026 09:19",
            "action_at": "26-11-2026 09:19",
            "duration": "0h 0m",
            "remarks": "OK Manager"
          },
          {
            "level": 1,
            "layer": 1,
            "status": "modified",
            "actor": "WO OSF Senior",
            "received_at": "26-11-2026 09:19",
            "action_at": "26-11-2026 09:19",
            "duration": "0h 0m",
            "remarks": "change title"
          }
        ]
      },
      {
        "cycle": 2,
        "current": true,
        "steps": [
          {
            "level": 1,
            "layer": 2,
            "status": "modification_accepted",
            "actor": "WO OSF Manager",
            "received_at": "26-11-2026 09:19",
            "action_at": "26-11-2026 09:19",
            "duration": "0h 0m",
            "remarks": ""
          },
          {
            "level": 0,
            "layer": 2,
            "status": "modification_accepted",
            "actor": "WO PO Manager",
            "received_at": "26-11-2026 09:19",
            "action_at": "26-11-2026 09:19",
            "duration": "0h 0m",
            "remarks": "OK"
          },
          {
            "level": 1,
            "layer": 1,
            "status": "transferred",
            "actor": "WO OSF Senior",
            "received_at": "26-11-2026 09:19",
            "action_at": "26-11-2026 09:19",
            "duration": "0h 0m",
            "remarks": "Project scope"
          },
          {
            "level": 2,
            "layer": 1,
            "status": "approved",
            "actor": "WO Project Senior",
            "received_at": "26-11-2026 09:19",
            "action_at": "26-11-2026 09:19",
            "duration": "0h 0m",
            "remarks": ""
          }
        ]
      }
    ],
    "events": [
      {
        "action": "submitted",
        "from_status": "draft",
        "to_status": "waiting_approval",
        "level": 0,
        "layer": 1,
        "actor": "WO PO PIC",
        "created_at": "26-11-2026 09:19",
        "notes": ""
      },
      {
        "action": "approved",
        "from_status": "waiting_approval",
        "to_status": "waiting_approval",
        "level": 0,
        "layer": 1,
        "actor": "WO PO Senior",
        "created_at": "26-11-2026 09:19",
        "notes": "OK Senior"
      },
      {
        "action": "approved",
        "from_status": "waiting_approval",
        "to_status": "waiting_approval",
        "level": 0,
        "layer": 2,
        "actor": "WO PO Manager",
        "created_at": "26-11-2026 09:19",
        "notes": "OK Manager"
      },
      {
        "action": "approval_flow_set",
        "from_status": "waiting_approval",
        "to_status": "waiting_approval",
        "level": 1,
        "layer": 1,
        "actor": "WO PO Manager",
        "created_at": "26-11-2026 09:19",
        "notes": "89ca5408-76c9-4ba5-80bc-e8d961515e77"
      },
      {
        "action": "modified",
        "from_status": "waiting_approval",
        "to_status": "modification_review",
        "level": 1,
        "layer": 1,
        "actor": "WO OSF Senior",
        "created_at": "26-11-2026 09:19",
        "notes": "change title",
        "changes": [
          {
            "field": "title",
            "before": "Curl A 0918",
            "after": "Curl A 0918 (changed by OSF)"
          }
        ]
      },
      {
        "action": "modification_accepted",
        "from_status": "modification_review",
        "to_status": "modification_review",
        "level": 1,
        "layer": 2,
        "actor": "WO OSF Manager",
        "created_at": "26-11-2026 09:19",
        "notes": ""
      },
      {
        "action": "modification_accepted",
        "from_status": "modification_review",
        "to_status": "approved",
        "level": 0,
        "layer": 2,
        "actor": "WO PO Manager",
        "created_at": "26-11-2026 09:19",
        "notes": "OK"
      },
      {
        "action": "approval_flow_set",
        "from_status": "waiting_approval",
        "to_status": "waiting_approval",
        "level": 2,
        "layer": 1,
        "actor": "WO OSF Senior",
        "created_at": "26-11-2026 09:19",
        "notes": "36bc07b2-e7bd-4fd1-a43e-0fb468ecea74"
      },
      {
        "action": "transferred",
        "from_status": "approved",
        "to_status": "waiting_approval",
        "level": 1,
        "layer": 1,
        "actor": "WO OSF Senior",
        "created_at": "26-11-2026 09:19",
        "notes": "Project scope"
      },
      {
        "action": "approved",
        "from_status": "waiting_approval",
        "to_status": "approved",
        "level": 2,
        "layer": 1,
        "actor": "WO Project Senior",
        "created_at": "26-11-2026 09:19",
        "notes": ""
      },
      {
        "action": "disposed",
        "from_status": "approved",
        "to_status": "project_preparation",
        "level": 2,
        "layer": 1,
        "actor": "WO Project Senior",
        "created_at": "26-11-2026 09:19",
        "notes": "routine work"
      }
    ]
  },
  "process_time": "646.61ms",
  "status": "success",
  "code": "00",
  "message": "Get work order histories succeed"
}
```

### B. Level 0 reject round (wo_reject_level_0): cancel, then confirm by every level

#### B1 create WO "Curl B 0918"
User `phi.wo.po.pic` · expected HTTP 200 · got **200** · Pass

```bash
curl -X POST "{{base_url}}/api/v1/work-order/phss" -H "Authorization: Bearer <token of phi.wo.po.pic>" --form-string 'title=Curl B 0918' --form-string 'description=Curl test PR #1548' --form-string 'urgency_level=important' --form-string 'request_to=osf' --form-string 'field_id=8248bb0c-a37c-423c-9ce6-36c592f79906' --form-string 'start_date=01-12-2026' --form-string 'end_date=15-12-2026' --form-string 'approval_route_id=87acd375-d296-401c-8e1f-ad6fa034693c' --form-string 'budget_type=["abo_routine"]'
```

```json
{
  "data": {
    "id": "5ccbff0c-e2e1-45b1-ba03-bce669db5f93",
    "wo_number": "0049/WO/PO/2026",
    "status": "waiting_approval",
    "current_level": 0,
    "current_layer": 1,
    "created_date": "26-11-2026",
    "attachment_count": 0
  },
  "process_time": "3467.26ms",
  "status": "success",
  "code": "00",
  "message": "Create work order succeed"
}
```

#### B2 Senior rejects → reject round
User `phi.wo.po.senior` · expected HTTP 200 · got **200** · Pass

```bash
curl -X POST "{{base_url}}/api/v1/work-order/5ccbff0c-e2e1-45b1-ba03-bce669db5f93/reject" -H "Authorization: Bearer <token of phi.wo.po.senior>" -H "Content-Type: application/json" -d '{"remarks": "Out of budget"}'
```

```json
{
  "data": {
    "id": "5ccbff0c-e2e1-45b1-ba03-bce669db5f93",
    "wo_number": "0049/WO/PO/2026",
    "status": "rejection_review",
    "current_level": 0,
    "current_layer": 1
  },
  "process_time": "2202.69ms",
  "status": "success",
  "code": "00",
  "message": "Reject work order succeed"
}
```

#### B3 a user not on the reject level decides
User `phi.wo.po.manager` · expected HTTP 403 · got **403** · Pass

```bash
curl -X POST "{{base_url}}/api/v1/work-order/5ccbff0c-e2e1-45b1-ba03-bce669db5f93/rejection/decision" -H "Authorization: Bearer <token of phi.wo.po.manager>" -H "Content-Type: application/json" -d '{"decision": "confirm"}'
```

```json
{
  "error_data": {
    "title": "Failed",
    "description": "You are not an approver of the current step of this work order",
    "icon": "https://storage.googleapis.com/phi-dev-bucket/assets/failed-icon.png",
    "primary_text": "OK",
    "secondary_text": "",
    "primary_link": "",
    "secondary_link": "",
    "dismissed_link": ""
  },
  "process_time": "260.33ms",
  "status": "failed",
  "code": "01",
  "message": "You are not an approver of the current step of this work order"
}
```

#### B4 reject level 1 cancels → back to the Senior
User `phi.wo.po.senior2` · expected HTTP 200 · got **200** · Pass

```bash
curl -X POST "{{base_url}}/api/v1/work-order/5ccbff0c-e2e1-45b1-ba03-bce669db5f93/rejection/decision" -H "Authorization: Bearer <token of phi.wo.po.senior2>" -H "Content-Type: application/json" -d '{"decision": "cancel", "remarks": "keep it"}'
```

```json
{
  "data": {
    "id": "5ccbff0c-e2e1-45b1-ba03-bce669db5f93",
    "wo_number": "0049/WO/PO/2026",
    "status": "waiting_approval",
    "current_level": 0,
    "current_layer": 1
  },
  "process_time": "1821.60ms",
  "status": "success",
  "code": "00",
  "message": "Decide work order rejection succeed"
}
```

#### B5 Senior rejects again
User `phi.wo.po.senior` · expected HTTP 200 · got **200** · Pass

```bash
curl -X POST "{{base_url}}/api/v1/work-order/5ccbff0c-e2e1-45b1-ba03-bce669db5f93/reject" -H "Authorization: Bearer <token of phi.wo.po.senior>" -H "Content-Type: application/json" -d '{"remarks": "Out of budget (2)"}'
```

```json
{
  "data": {
    "id": "5ccbff0c-e2e1-45b1-ba03-bce669db5f93",
    "wo_number": "0049/WO/PO/2026",
    "status": "rejection_review",
    "current_level": 0,
    "current_layer": 1
  },
  "process_time": "2695.00ms",
  "status": "success",
  "code": "00",
  "message": "Reject work order succeed"
}
```

#### B6 reject level 1 confirms
User `phi.wo.po.senior2` · expected HTTP 200 · got **200** · Pass

```bash
curl -X POST "{{base_url}}/api/v1/work-order/5ccbff0c-e2e1-45b1-ba03-bce669db5f93/rejection/decision" -H "Authorization: Bearer <token of phi.wo.po.senior2>" -H "Content-Type: application/json" -d '{"decision": "confirm"}'
```

```json
{
  "data": {
    "id": "5ccbff0c-e2e1-45b1-ba03-bce669db5f93",
    "wo_number": "0049/WO/PO/2026",
    "status": "rejection_review",
    "current_level": 0,
    "current_layer": 2
  },
  "process_time": "3273.63ms",
  "status": "success",
  "code": "00",
  "message": "Decide work order rejection succeed"
}
```

#### B7 reject level 2 confirms → Rejected
User `phi.wo.po.manager` · expected HTTP 200 · got **200** · Pass

```bash
curl -X POST "{{base_url}}/api/v1/work-order/5ccbff0c-e2e1-45b1-ba03-bce669db5f93/rejection/decision" -H "Authorization: Bearer <token of phi.wo.po.manager>" -H "Content-Type: application/json" -d '{"decision": "confirm"}'
```

```json
{
  "data": {
    "id": "5ccbff0c-e2e1-45b1-ba03-bce669db5f93",
    "wo_number": "0049/WO/PO/2026",
    "status": "rejected",
    "current_level": 0,
    "current_layer": 2
  },
  "process_time": "1891.28ms",
  "status": "success",
  "code": "00",
  "message": "Decide work order rejection succeed"
}
```

#### B8 approve a rejected WO
User `phi.wo.po.senior` · expected HTTP 400 · got **400** · Pass

```bash
curl -X POST "{{base_url}}/api/v1/work-order/5ccbff0c-e2e1-45b1-ba03-bce669db5f93/approve" -H "Authorization: Bearer <token of phi.wo.po.senior>" -H "Content-Type: application/json" -d '{}'
```

```json
{
  "error_data": {
    "title": "Failed",
    "description": "Only a work order in waiting_approval can be approved or rejected; this work order is rejected",
    "icon": "https://storage.googleapis.com/phi-dev-bucket/assets/failed-icon.png",
    "primary_text": "OK",
    "secondary_text": "",
    "primary_link": "",
    "secondary_link": "",
    "dismissed_link": ""
  },
  "process_time": "313.43ms",
  "status": "failed",
  "code": "01",
  "message": "Only a work order in waiting_approval can be approved or rejected; this work order is rejected"
}
```

### C. Level 1 reject round (wo_reject_level_1 of the target department)

#### C1 create WO "Curl C 0918"
User `phi.wo.po.pic` · expected HTTP 200 · got **200** · Pass

```bash
curl -X POST "{{base_url}}/api/v1/work-order/phss" -H "Authorization: Bearer <token of phi.wo.po.pic>" --form-string 'title=Curl C 0918' --form-string 'description=Curl test PR #1548' --form-string 'urgency_level=important' --form-string 'request_to=osf' --form-string 'field_id=8248bb0c-a37c-423c-9ce6-36c592f79906' --form-string 'start_date=01-12-2026' --form-string 'end_date=15-12-2026' --form-string 'approval_route_id=87acd375-d296-401c-8e1f-ad6fa034693c' --form-string 'budget_type=["abo_routine"]'
```

```json
{
  "data": {
    "id": "39a62ed5-06e1-41be-80bc-8fb5c242383b",
    "wo_number": "0050/WO/PO/2026",
    "status": "waiting_approval",
    "current_level": 0,
    "current_layer": 1,
    "created_date": "26-11-2026",
    "attachment_count": 0
  },
  "process_time": "4420.55ms",
  "status": "success",
  "code": "00",
  "message": "Create work order succeed"
}
```

#### C2 Senior approves
User `phi.wo.po.senior` · expected HTTP 200 · got **200** · Pass

```bash
curl -X POST "{{base_url}}/api/v1/work-order/39a62ed5-06e1-41be-80bc-8fb5c242383b/approve" -H "Authorization: Bearer <token of phi.wo.po.senior>" -H "Content-Type: application/json" -d '{}'
```

```json
{
  "data": {
    "id": "39a62ed5-06e1-41be-80bc-8fb5c242383b",
    "wo_number": "0050/WO/PO/2026",
    "status": "waiting_approval",
    "current_level": 0,
    "current_layer": 2
  },
  "process_time": "1878.13ms",
  "status": "success",
  "code": "00",
  "message": "Approve work order succeed"
}
```

#### C3 Manager approves → Level 1
User `phi.wo.po.manager` · expected HTTP 200 · got **200** · Pass

```bash
curl -X POST "{{base_url}}/api/v1/work-order/39a62ed5-06e1-41be-80bc-8fb5c242383b/approve" -H "Authorization: Bearer <token of phi.wo.po.manager>" -H "Content-Type: application/json" -d '{}'
```

```json
{
  "data": {
    "id": "39a62ed5-06e1-41be-80bc-8fb5c242383b",
    "wo_number": "0050/WO/PO/2026",
    "status": "waiting_approval",
    "current_level": 1,
    "current_layer": 1
  },
  "process_time": "4183.78ms",
  "status": "success",
  "code": "00",
  "message": "Approve work order succeed"
}
```

#### C4 reject without remarks
User `phi.wo.osf.senior` · expected HTTP 400 · got **400** · Pass

```bash
curl -X POST "{{base_url}}/api/v1/work-order/39a62ed5-06e1-41be-80bc-8fb5c242383b/reject" -H "Authorization: Bearer <token of phi.wo.osf.senior>" -H "Content-Type: application/json" -d '{}'
```

```json
{
  "error_data": {
    "title": "Failed",
    "description": "remarks is required",
    "icon": "https://storage.googleapis.com/phi-dev-bucket/assets/failed-icon.png",
    "primary_text": "OK",
    "secondary_text": "",
    "primary_link": "",
    "secondary_link": "",
    "dismissed_link": ""
  },
  "process_time": "1.38ms",
  "status": "failed",
  "code": "01",
  "message": "remarks is required"
}
```

#### C5 target Senior rejects → reject round
User `phi.wo.osf.senior` · expected HTTP 200 · got **200** · Pass

```bash
curl -X POST "{{base_url}}/api/v1/work-order/39a62ed5-06e1-41be-80bc-8fb5c242383b/reject" -H "Authorization: Bearer <token of phi.wo.osf.senior>" -H "Content-Type: application/json" -d '{"remarks": "Not our scope"}'
```

```json
{
  "data": {
    "id": "39a62ed5-06e1-41be-80bc-8fb5c242383b",
    "wo_number": "0050/WO/PO/2026",
    "status": "rejection_review",
    "current_level": 1,
    "current_layer": 1
  },
  "process_time": "4908.82ms",
  "status": "success",
  "code": "00",
  "message": "Reject work order succeed"
}
```

#### C6 reject route user confirms → Rejected
User `phi.wo.osf.manager` · expected HTTP 200 · got **200** · Pass

```bash
curl -X POST "{{base_url}}/api/v1/work-order/39a62ed5-06e1-41be-80bc-8fb5c242383b/rejection/decision" -H "Authorization: Bearer <token of phi.wo.osf.manager>" -H "Content-Type: application/json" -d '{"decision": "confirm"}'
```

```json
{
  "data": {
    "id": "39a62ed5-06e1-41be-80bc-8fb5c242383b",
    "wo_number": "0050/WO/PO/2026",
    "status": "rejected",
    "current_level": 1,
    "current_layer": 1
  },
  "process_time": "2051.37ms",
  "status": "success",
  "code": "00",
  "message": "Decide work order rejection succeed"
}
```

### D. Level 0 Modify refused, bulk approve, read endpoints

#### D1 create WO "Curl D1 0918"
User `phi.wo.po.pic` · expected HTTP 200 · got **200** · Pass

```bash
curl -X POST "{{base_url}}/api/v1/work-order/phss" -H "Authorization: Bearer <token of phi.wo.po.pic>" --form-string 'title=Curl D1 0918' --form-string 'description=Curl test PR #1548' --form-string 'urgency_level=important' --form-string 'request_to=osf' --form-string 'field_id=8248bb0c-a37c-423c-9ce6-36c592f79906' --form-string 'start_date=01-12-2026' --form-string 'end_date=15-12-2026' --form-string 'approval_route_id=87acd375-d296-401c-8e1f-ad6fa034693c' --form-string 'budget_type=["abo_routine"]'
```

```json
{
  "data": {
    "id": "3cfb88c5-999b-45b3-a743-3dffa926dacc",
    "wo_number": "0051/WO/PO/2026",
    "status": "waiting_approval",
    "current_level": 0,
    "current_layer": 1,
    "created_date": "26-11-2026",
    "attachment_count": 0
  },
  "process_time": "2517.43ms",
  "status": "success",
  "code": "00",
  "message": "Create work order succeed"
}
```

#### D2 create WO "Curl D2 0918"
User `phi.wo.po.pic` · expected HTTP 200 · got **200** · Pass

```bash
curl -X POST "{{base_url}}/api/v1/work-order/phss" -H "Authorization: Bearer <token of phi.wo.po.pic>" --form-string 'title=Curl D2 0918' --form-string 'description=Curl test PR #1548' --form-string 'urgency_level=important' --form-string 'request_to=osf' --form-string 'field_id=8248bb0c-a37c-423c-9ce6-36c592f79906' --form-string 'start_date=01-12-2026' --form-string 'end_date=15-12-2026' --form-string 'approval_route_id=87acd375-d296-401c-8e1f-ad6fa034693c' --form-string 'budget_type=["abo_routine"]'
```

```json
{
  "data": {
    "id": "3f4a50f7-926a-4a88-a91a-57900399d8b4",
    "wo_number": "0052/WO/PO/2026",
    "status": "waiting_approval",
    "current_level": 0,
    "current_layer": 1,
    "created_date": "26-11-2026",
    "attachment_count": 0
  },
  "process_time": "4561.99ms",
  "status": "success",
  "code": "00",
  "message": "Create work order succeed"
}
```

#### D3 Senior modifies the end date (proposal)
User `phi.wo.po.senior` · expected HTTP 200 · got **200** · Pass

```bash
curl -X POST "{{base_url}}/api/v1/work-order/3cfb88c5-999b-45b3-a743-3dffa926dacc/modify" -H "Authorization: Bearer <token of phi.wo.po.senior>" --form-string 'end_date=20-12-2026' --form-string 'remarks=later end'
```

```json
{
  "data": {
    "id": "3cfb88c5-999b-45b3-a743-3dffa926dacc",
    "wo_number": "0051/WO/PO/2026",
    "status": "modification_review",
    "current_level": 0,
    "current_layer": 2
  },
  "process_time": "1695.60ms",
  "status": "success",
  "code": "00",
  "message": "Modify work order succeed"
}
```

#### D4 Manager rejects the change → back to Layer 1, old end date
User `phi.wo.po.manager` · expected HTTP 200 · got **200** · Pass

```bash
curl -X POST "{{base_url}}/api/v1/work-order/3cfb88c5-999b-45b3-a743-3dffa926dacc/modification/decision" -H "Authorization: Bearer <token of phi.wo.po.manager>" -H "Content-Type: application/json" -d '{"decision": "reject"}'
```

```json
{
  "data": {
    "id": "3cfb88c5-999b-45b3-a743-3dffa926dacc",
    "wo_number": "0051/WO/PO/2026",
    "status": "waiting_approval",
    "current_level": 0,
    "current_layer": 1
  },
  "process_time": "1634.36ms",
  "status": "success",
  "code": "00",
  "message": "Decide work order modification succeed"
}
```

#### D5 details: end date unchanged
User `phi.wo.po.pic` · expected HTTP 200 · got **200** · Pass

```bash
curl -X GET "{{base_url}}/api/v1/work-order/3cfb88c5-999b-45b3-a743-3dffa926dacc" -H "Authorization: Bearer <token of phi.wo.po.pic>"
```

```json
{
  "data": {
    "id": "3cfb88c5-999b-45b3-a743-3dffa926dacc",
    "wo_number": "0051/WO/PO/2026",
    "title": "Curl D1 0918",
    "description": "Curl test PR #1548",
    "urgency_level": "important",
    "requestor_department": "Production Operations",
    "request_to": "osf",
    "request_to_department": "Operation & Surface Facilities",
    "function": null,
    "category": null,
    "type_service": null,
    "schedule_kind": "project",
    "field_id": "8248bb0c-a37c-423c-9ce6-36c592f79906",
    "area_id": null,
    "location": null,
    "start_date": "01-12-2026",
    "end_date": "15-12-2026",
    "wbs": [],
    "rkap_id": null,
    "budget_type": "abo_routine",
    "production_impact": {
      "production_gain_gas": null,
      "production_gain_oil": null,
      "loss_avoidance_gas": null,
      "loss_avoidance_oil": null,
      "lpo_potential_gas": null,
      "lpo_potential_oil": null
    },
    "status": "waiting_approval",
    "current_level": 0,
    "current_layer": 1,
    "no_reject": false,
    "transferred_to_department": null,
    "transferred_sub_department": null,
    "disposition_work_type": null,
    "created_by": "0b000000-0000-0000-0000-000000000601",
    "created_date": "26-11-2026 09:20",
    "submitted_date": "26-11-2026 09:20",
    "approve_date": null,
    "pics": [],
    "attachments": [],
    "steps": [
      {
        "user_id": "0b000000-0000-0000-0000-000000000602",
        "full_name": "WO PO Senior",
        "position": "SENIOR",
        "level": 0,
        "layer": 1,
        "sla_days": null
      },
      {
        "user_id": "0b000000-0000-0000-0000-000000000604",
        "full_name": "WO PO Manager",
        "position": "MANAGER",
        "level": 0,
        "layer": 2,
        "sla_days": null
      }
    ],
    "actions": []
  },
  "process_time": "1821.44ms",
  "status": "success",
  "code": "00",
  "message": "Get work order detail succeed"
}
```

#### D6 bulk approve (2 WOs + 1 unknown id)
User `phi.wo.po.senior` · expected HTTP 200 · got **200** · Pass

```bash
curl -X POST "{{base_url}}/api/v1/work-order/approve/bulk" -H "Authorization: Bearer <token of phi.wo.po.senior>" -H "Content-Type: application/json" -d '{"ids": ["3cfb88c5-999b-45b3-a743-3dffa926dacc", "3f4a50f7-926a-4a88-a91a-57900399d8b4", "4adf19de-cb98-4e6e-a8c9-ebfaa65067c6"], "remarks": "bulk"}'
```

```json
{
  "data": {
    "approved": [
      {
        "id": "3cfb88c5-999b-45b3-a743-3dffa926dacc",
        "wo_number": "0051/WO/PO/2026",
        "status": "waiting_approval",
        "current_level": 0,
        "current_layer": 2
      },
      {
        "id": "3f4a50f7-926a-4a88-a91a-57900399d8b4",
        "wo_number": "0052/WO/PO/2026",
        "status": "waiting_approval",
        "current_level": 0,
        "current_layer": 2
      }
    ],
    "failed": [
      {
        "id": "4adf19de-cb98-4e6e-a8c9-ebfaa65067c6",
        "reason": "Work order not found"
      }
    ]
  },
  "process_time": "5077.48ms",
  "status": "success",
  "code": "00",
  "message": "Bulk approve work orders succeed"
}
```

#### D7 users by permission 276, department Production Operations
User `phi.wo.po.pic` · expected HTTP 200 · got **200** · Pass

```bash
curl -X GET "{{base_url}}/api/v1/users/by-permission/276?department=Production%20Operations" -H "Authorization: Bearer <token of phi.wo.po.pic>"
```

```json
{
  "data": [],
  "process_time": "372.81ms",
  "status": "success",
  "code": "",
  "message": "Get users by permission succeed"
}
```

#### D8 view-only guest of the target department
User `phi.wo.osf.guest` · expected HTTP 200 · got **200** · Pass

```bash
curl -X GET "{{base_url}}/api/v1/work-order/170fefb6-e2bc-4a91-b799-aeae013a3b45" -H "Authorization: Bearer <token of phi.wo.osf.guest>"
```

```json
{
  "data": {
    "id": "170fefb6-e2bc-4a91-b799-aeae013a3b45",
    "wo_number": "0048/WO/PO/2026",
    "title": "Curl A 0918 (changed by OSF)",
    "description": "Curl test PR #1548",
    "urgency_level": "important",
    "requestor_department": "Production Operations",
    "request_to": "osf",
    "request_to_department": "Operation & Surface Facilities",
    "function": null,
    "category": null,
    "type_service": null,
    "schedule_kind": "project",
    "field_id": "8248bb0c-a37c-423c-9ce6-36c592f79906",
    "area_id": null,
    "location": null,
    "start_date": "01-12-2026",
    "end_date": "15-12-2026",
    "wbs": [],
    "rkap_id": null,
    "budget_type": "abo_routine",
    "production_impact": {
      "production_gain_gas": null,
      "production_gain_oil": null,
      "loss_avoidance_gas": null,
      "loss_avoidance_oil": null,
      "lpo_potential_gas": null,
      "lpo_potential_oil": null
    },
    "status": "project_preparation",
    "current_level": 2,
    "current_layer": 1,
    "no_reject": false,
    "transferred_to_department": "Project",
    "transferred_sub_department": "PE",
    "disposition_work_type": "abo_routine",
    "created_by": "0b000000-0000-0000-0000-000000000601",
    "created_date": "26-11-2026 09:19",
    "submitted_date": "26-11-2026 09:19",
    "approve_date": "26-11-2026 09:19",
    "pics": [
      {
        "user_id": "0b000000-0000-0000-0000-000000000608",
        "full_name": "WO Project PIC",
        "position": "STAFF",
        "assigned_from": "disposition"
      },
      {
        "user_id": "0b000000-0000-0000-0000-000000000608",
        "full_name": "WO Project PIC",
        "position": "STAFF",
        "assigned_from": "transfer"
      }
    ],
    "attachments": [],
    "steps": [
      {
        "user_id": "0b000000-0000-0000-0000-000000000604",
        "full_name": "WO PO Manager",
        "position": "MANAGER",
        "level": 0,
        "layer": 2,
        "sla_days": null
      },
      {
        "user_id": "0b000000-0000-0000-0000-000000000606",
        "full_name": "WO OSF Senior",
        "position": "SENIOR",
        "level": 1,
        "layer": 1,
        "sla_days": 2
      },
      {
        "user_id": "0b000000-0000-0000-0000-000000000607",
        "full_name": "WO OSF Manager",
        "position": "MANAGER",
        "level": 1,
        "layer": 2,
        "sla_days": 1
      },
      {
        "user_id": "0b000000-0000-0000-0000-000000000609",
        "full_name": "WO Project Senior",
        "position": "SENIOR",
        "level": 2,
        "layer": 1,
        "sla_days": 2
      },
      {
        "user_id": "0b000000-0000-0000-0000-000000000610",
        "full_name": "WO Project Manager",
        "position": "MANAGER",
        "level": 2,
        "layer": 2,
        "sla_days": 1
      }
    ],
    "actions": []
  },
  "process_time": "1872.99ms",
  "status": "success",
  "code": "00",
  "message": "Get work order detail succeed"
}
```

#### D9 approvers of a WO the caller cannot see
User `phi.wo.osf.guest` · expected HTTP 404 · got **404** · Pass

```bash
curl -X GET "{{base_url}}/api/v1/work-order/3f4a50f7-926a-4a88-a91a-57900399d8b4/approvers" -H "Authorization: Bearer <token of phi.wo.osf.guest>"
```

```json
{
  "error_data": {
    "title": "Failed",
    "description": "Work order not found",
    "icon": "https://storage.googleapis.com/phi-dev-bucket/assets/failed-icon.png",
    "primary_text": "OK",
    "secondary_text": "",
    "primary_link": "",
    "secondary_link": "",
    "dismissed_link": ""
  },
  "process_time": "496.56ms",
  "status": "failed",
  "code": "01",
  "message": "Work order not found"
}
```

### E. Project link to the WO status (WO-T22) and work_type

#### E0 project prefill for WO A
User `phi.wo.prj.pic` · expected HTTP 200 · got **200** · Pass

```bash
curl -X GET "{{base_url}}/api/v1/work-order/170fefb6-e2bc-4a91-b799-aeae013a3b45/project-prefill" -H "Authorization: Bearer <token of phi.wo.prj.pic>"
```

```json
{
  "data": {
    "work_order_id": "170fefb6-e2bc-4a91-b799-aeae013a3b45",
    "project_number": "0048/WO/PO/2026",
    "description": "Curl A 0918 (changed by OSF)",
    "category": "other",
    "work_type": "routine",
    "field_id": "8248bb0c-a37c-423c-9ce6-36c592f79906",
    "area_id": null,
    "rkap_id": null,
    "wbs": [],
    "department": "Project",
    "schedule_kind": "project",
    "disposition_work_type": "abo_routine",
    "pic_ids": [
      "0B000000-0000-0000-0000-000000000608"
    ],
    "start_date": "01-12-2026",
    "end_date": "15-12-2026"
  },
  "process_time": "385.72ms",
  "status": "success",
  "code": "00",
  "message": "Get work order project prefill succeed"
}
```

#### E1 project for a WO that has no disposition yet is refused
User `phi.wo.prj.pic` · expected HTTP 400 · got **400** · Pass

```bash
curl -X POST "{{base_url}}/api/v1/projects" -H "Authorization: Bearer <token of phi.wo.prj.pic>" -H "Content-Type: application/json" -d '{"field": "8248bb0c-a37c-423c-9ce6-36c592f79906", "project_no": "CURL-0918-X", "rk": ["08e4f780-6c03-4137-af65-730bc652f3a5"], "description": "Curl A 0918 (changed by OSF)", "category": "other", "work_type": "routine", "start_date": "01-12-2026", "end_date": "15-12-2026", "working_area": "PHSS", "approvers": [{"level": 1, "user_id": ["0b000000-0000-0000-0000-000000000610"], "sla_days": 1}], "work_order_id": "3f4a50f7-926a-4a88-a91a-57900399d8b4", "remarks": "Curl test WO-T22"}'
```

```json
{
  "process_time": "390.69ms",
  "status": "failed",
  "code": "",
  "message": "A project can be made only from a work order after its disposition; this work order is waiting_approval"
}
```

#### E2 create the project of WO A (category other, work_type routine, no WBS)
User `phi.wo.prj.pic` · expected HTTP 201 · got **201** · Pass

```bash
curl -X POST "{{base_url}}/api/v1/projects" -H "Authorization: Bearer <token of phi.wo.prj.pic>" -H "Content-Type: application/json" -d '{"field": "8248bb0c-a37c-423c-9ce6-36c592f79906", "project_no": "CURL-0918-A", "rk": ["08e4f780-6c03-4137-af65-730bc652f3a5"], "description": "Curl A 0918 (changed by OSF)", "category": "other", "work_type": "routine", "start_date": "01-12-2026", "end_date": "15-12-2026", "working_area": "PHSS", "approvers": [{"level": 1, "user_id": ["0b000000-0000-0000-0000-000000000610"], "sla_days": 1}], "work_order_id": "170fefb6-e2bc-4a91-b799-aeae013a3b45", "remarks": "Curl test WO-T22"}'
```

```json
{
  "process_time": "3965.92ms",
  "status": "success",
  "code": "",
  "message": "Create project succeed"
}
```

Project id: `649a14df-b3a0-44e8-982f-cf573e2c13a5`

#### E3 project detail returns work_order_id and work_type
User `phi.wo.prj.pic` · expected HTTP 200 · got **200** · Pass

```bash
curl -X GET "{{base_url}}/api/v1/projects/649a14df-b3a0-44e8-982f-cf573e2c13a5" -H "Authorization: Bearer <token of phi.wo.prj.pic>"
```

```json
{
  "data": {
    "id": "649a14df-b3a0-44e8-982f-cf573e2c13a5",
    "project_no": "CURL-0918-A",
    "description": "Curl A 0918 (changed by OSF)",
    "wbs": null,
    "category": "other",
    "working_area": "PHSS",
    "field": {
      "id": "8248bb0c-a37c-423c-9ce6-36c592f79906",
      "name": "Northern"
    },
    "rkaps": [
      {
        "code": "RKAP55",
        "rkap_id": "08e4f780-6c03-4137-af65-730bc652f3a5",
        "rkap_cost": 0,
        "is_active": 0
      }
    ],
    "remarks": "Curl test WO-T22",
    "status": "draft",
    "bugdet_forecast": "0.00",
    "zone": null,
    "start_date": "01-12-2026",
    "end_date": "15-12-2026",
    "variance": "0.00",
    "etc": null,
    "plan_physical_progress": "0.00",
    "actual_physical_progress": null,
    "created_at": "26-11-2026 09:21:24",
    "created_by": {
      "id": "PHI.WO.PRJ.PIC",
      "full_name": "WO Project PIC",
      "email": ""
    },
    "updated_at": null,
    "updated_by": null,
    "sub_category": null,
    "work_type": "routine",
    "work_order_id": "170fefb6-e2bc-4a91-b799-aeae013a3b45",
    "rig_name": null,
    "rig": null,
    "rkap_type": null,
    "potential_gain_mmscfd": null,
    "potential_gain_bopd": null,
    "lpo_potential": false,
    "lpo_bbls": null,
    "lpo_mmscf": null,
    "project_pics": [],
    "approval_process": {
      "approval_process_id": "bd0d47d7-4dcd-4200-887f-bb827ada129c",
      "latest_approval_level": 0,
      "status": "active",
      "approval_flow": "Project",
      "current_level_sla_days": null,
      "current_level_started_at": null,
      "current_level_due_at": null,
      "current_level_status": null,
      "current_level_days_overdue": null
    },
    "approvers": [],
    "approval_route": [
      {
        "level": 1,
        "sla_days": 1,
        "users": [
          {
            "id": "0b000000-0000-0000-0000-000000000610",
            "full_name": "WO Project Manager",
            "status": "active"
          }
        ]
      }
    ],
    "rebaseline_approval": null,
    "rebaseline_approver_set": false,
    "is_simple_schedule": false,
    "weight_basis": "cost",
    "rebaseline_approver_route": [],
    "fid": null,
    "area": null,
    "plant": null,
    "commitment_cost": "0.00",
    "actual_cost": "0.00",
    "contract": null,
    "spks": []
  },
  "process_time": "3032.68ms",
  "status": "success",
  "code": "",
  "message": "Get project succeed"
}
```

#### E4 WO status while the project is a draft
User `phi.wo.po.pic` · expected HTTP 200 · got **200** · Pass

```bash
curl -X GET "{{base_url}}/api/v1/work-order/170fefb6-e2bc-4a91-b799-aeae013a3b45" -H "Authorization: Bearer <token of phi.wo.po.pic>"
```

```json
{
  "data": {
    "id": "170fefb6-e2bc-4a91-b799-aeae013a3b45",
    "wo_number": "0048/WO/PO/2026",
    "title": "Curl A 0918 (changed by OSF)",
    "description": "Curl test PR #1548",
    "urgency_level": "important",
    "requestor_department": "Production Operations",
    "request_to": "osf",
    "request_to_department": "Operation & Surface Facilities",
    "function": null,
    "category": null,
    "type_service": null,
    "schedule_kind": "project",
    "field_id": "8248bb0c-a37c-423c-9ce6-36c592f79906",
    "area_id": null,
    "location": null,
    "start_date": "01-12-2026",
    "end_date": "15-12-2026",
    "wbs": [],
    "rkap_id": null,
    "budget_type": "abo_routine",
    "production_impact": {
      "production_gain_gas": null,
      "production_gain_oil": null,
      "loss_avoidance_gas": null,
      "loss_avoidance_oil": null,
      "lpo_potential_gas": null,
      "lpo_potential_oil": null
    },
    "status": "project_preparation",
    "current_level": 2,
    "current_layer": 1,
    "no_reject": false,
    "transferred_to_department": "Project",
    "transferred_sub_department": "PE",
    "disposition_work_type": "abo_routine",
    "created_by": "0b000000-0000-0000-0000-000000000601",
    "created_date": "26-11-2026 09:19",
    "submitted_date": "26-11-2026 09:19",
    "approve_date": "26-11-2026 09:19",
    "pics": [
      {
        "user_id": "0b000000-0000-0000-0000-000000000608",
        "full_name": "WO Project PIC",
        "position": "STAFF",
        "assigned_from": "disposition"
      },
      {
        "user_id": "0b000000-0000-0000-0000-000000000608",
        "full_name": "WO Project PIC",
        "position": "STAFF",
        "assigned_from": "transfer"
      }
    ],
    "attachments": [],
    "steps": [
      {
        "user_id": "0b000000-0000-0000-0000-000000000604",
        "full_name": "WO PO Manager",
        "position": "MANAGER",
        "level": 0,
        "layer": 2,
        "sla_days": null
      },
      {
        "user_id": "0b000000-0000-0000-0000-000000000606",
        "full_name": "WO OSF Senior",
        "position": "SENIOR",
        "level": 1,
        "layer": 1,
        "sla_days": 2
      },
      {
        "user_id": "0b000000-0000-0000-0000-000000000607",
        "full_name": "WO OSF Manager",
        "position": "MANAGER",
        "level": 1,
        "layer": 2,
        "sla_days": 1
      },
      {
        "user_id": "0b000000-0000-0000-0000-000000000609",
        "full_name": "WO Project Senior",
        "position": "SENIOR",
        "level": 2,
        "layer": 1,
        "sla_days": 2
      },
      {
        "user_id": "0b000000-0000-0000-0000-000000000610",
        "full_name": "WO Project Manager",
        "position": "MANAGER",
        "level": 2,
        "layer": 2,
        "sla_days": 1
      }
    ],
    "actions": []
  },
  "process_time": "2353.10ms",
  "status": "success",
  "code": "00",
  "message": "Get work order detail succeed"
}
```

#### E4b add a one-task simple schedule (submit needs a task)
User `phi.wo.prj.pic` · expected HTTP 201 · got **201** · Pass

```bash
curl -X POST "{{base_url}}/api/v1/projects/649a14df-b3a0-44e8-982f-cf573e2c13a5/tasks/simple-schedule" -H "Authorization: Bearer <token of phi.wo.prj.pic>" -H "Content-Type: application/json" -d '{"weight_basis": "percentage", "tasks": [{"breakdown": "1", "description": "Routine work", "start_date": "01-12-2026", "end_date": "15-12-2026", "weight_percentage": 100}]}'
```

```json
{
  "data": {
    "project_id": "649a14df-b3a0-44e8-982f-cf573e2c13a5",
    "total_task": 1,
    "weight_basis": "percentage",
    "critical_path_computed": true,
    "errors": []
  },
  "process_time": "7739.00ms",
  "status": "success",
  "code": "",
  "message": "Project schedule saved."
}
```

#### E5 submit the project
User `phi.wo.prj.pic` · expected HTTP 200 · got **200** · Pass

```bash
curl -X POST "{{base_url}}/api/v1/projects/submit" -H "Authorization: Bearer <token of phi.wo.prj.pic>" -H "Content-Type: application/json" -d '{"project_id": "649a14df-b3a0-44e8-982f-cf573e2c13a5", "remarks": "submit"}'
```

```json
{
  "process_time": "2694.27ms",
  "status": "success",
  "code": "",
  "message": "Submit project succeed"
}
```

#### E6 WO status after submit → project_approval
User `phi.wo.po.pic` · expected HTTP 200 · got **200** · Pass

```bash
curl -X GET "{{base_url}}/api/v1/work-order/170fefb6-e2bc-4a91-b799-aeae013a3b45" -H "Authorization: Bearer <token of phi.wo.po.pic>"
```

```json
{
  "data": {
    "id": "170fefb6-e2bc-4a91-b799-aeae013a3b45",
    "wo_number": "0048/WO/PO/2026",
    "title": "Curl A 0918 (changed by OSF)",
    "description": "Curl test PR #1548",
    "urgency_level": "important",
    "requestor_department": "Production Operations",
    "request_to": "osf",
    "request_to_department": "Operation & Surface Facilities",
    "function": null,
    "category": null,
    "type_service": null,
    "schedule_kind": "project",
    "field_id": "8248bb0c-a37c-423c-9ce6-36c592f79906",
    "area_id": null,
    "location": null,
    "start_date": "01-12-2026",
    "end_date": "15-12-2026",
    "wbs": [],
    "rkap_id": null,
    "budget_type": "abo_routine",
    "production_impact": {
      "production_gain_gas": null,
      "production_gain_oil": null,
      "loss_avoidance_gas": null,
      "loss_avoidance_oil": null,
      "lpo_potential_gas": null,
      "lpo_potential_oil": null
    },
    "status": "project_approval",
    "current_level": 2,
    "current_layer": 1,
    "no_reject": false,
    "transferred_to_department": "Project",
    "transferred_sub_department": "PE",
    "disposition_work_type": "abo_routine",
    "created_by": "0b000000-0000-0000-0000-000000000601",
    "created_date": "26-11-2026 09:19",
    "submitted_date": "26-11-2026 09:19",
    "approve_date": "26-11-2026 09:19",
    "pics": [
      {
        "user_id": "0b000000-0000-0000-0000-000000000608",
        "full_name": "WO Project PIC",
        "position": "STAFF",
        "assigned_from": "disposition"
      },
      {
        "user_id": "0b000000-0000-0000-0000-000000000608",
        "full_name": "WO Project PIC",
        "position": "STAFF",
        "assigned_from": "transfer"
      }
    ],
    "attachments": [],
    "steps": [
      {
        "user_id": "0b000000-0000-0000-0000-000000000604",
        "full_name": "WO PO Manager",
        "position": "MANAGER",
        "level": 0,
        "layer": 2,
        "sla_days": null
      },
      {
        "user_id": "0b000000-0000-0000-0000-000000000606",
        "full_name": "WO OSF Senior",
        "position": "SENIOR",
        "level": 1,
        "layer": 1,
        "sla_days": 2
      },
      {
        "user_id": "0b000000-0000-0000-0000-000000000607",
        "full_name": "WO OSF Manager",
        "position": "MANAGER",
        "level": 1,
        "layer": 2,
        "sla_days": 1
      },
      {
        "user_id": "0b000000-0000-0000-0000-000000000609",
        "full_name": "WO Project Senior",
        "position": "SENIOR",
        "level": 2,
        "layer": 1,
        "sla_days": 2
      },
      {
        "user_id": "0b000000-0000-0000-0000-000000000610",
        "full_name": "WO Project Manager",
        "position": "MANAGER",
        "level": 2,
        "layer": 2,
        "sla_days": 1
      }
    ],
    "actions": []
  },
  "process_time": "1377.06ms",
  "status": "success",
  "code": "00",
  "message": "Get work order detail succeed"
}
```

#### E7 project approver approves
User `phi.wo.prj.manager` · expected HTTP 200 · got **200** · Pass

```bash
curl -X POST "{{base_url}}/api/v1/projects/approval" -H "Authorization: Bearer <token of phi.wo.prj.manager>" -H "Content-Type: application/json" -d '{"project_id": "649a14df-b3a0-44e8-982f-cf573e2c13a5", "approval_process_id": "bd0d47d7-4dcd-4200-887f-bb827ada129c", "action": "approve", "remarks": "OK"}'
```

```json
{
  "process_time": "3487.09ms",
  "status": "success",
  "code": "",
  "message": "Process approve project succeed"
}
```

#### E8 WO status after the project approval → on_going
User `phi.wo.po.pic` · expected HTTP 200 · got **200** · Pass

```bash
curl -X GET "{{base_url}}/api/v1/work-order/170fefb6-e2bc-4a91-b799-aeae013a3b45" -H "Authorization: Bearer <token of phi.wo.po.pic>"
```

```json
{
  "data": {
    "id": "170fefb6-e2bc-4a91-b799-aeae013a3b45",
    "wo_number": "0048/WO/PO/2026",
    "title": "Curl A 0918 (changed by OSF)",
    "description": "Curl test PR #1548",
    "urgency_level": "important",
    "requestor_department": "Production Operations",
    "request_to": "osf",
    "request_to_department": "Operation & Surface Facilities",
    "function": null,
    "category": null,
    "type_service": null,
    "schedule_kind": "project",
    "field_id": "8248bb0c-a37c-423c-9ce6-36c592f79906",
    "area_id": null,
    "location": null,
    "start_date": "01-12-2026",
    "end_date": "15-12-2026",
    "wbs": [],
    "rkap_id": null,
    "budget_type": "abo_routine",
    "production_impact": {
      "production_gain_gas": null,
      "production_gain_oil": null,
      "loss_avoidance_gas": null,
      "loss_avoidance_oil": null,
      "lpo_potential_gas": null,
      "lpo_potential_oil": null
    },
    "status": "on_going",
    "current_level": 2,
    "current_layer": 1,
    "no_reject": false,
    "transferred_to_department": "Project",
    "transferred_sub_department": "PE",
    "disposition_work_type": "abo_routine",
    "created_by": "0b000000-0000-0000-0000-000000000601",
    "created_date": "26-11-2026 09:19",
    "submitted_date": "26-11-2026 09:19",
    "approve_date": "26-11-2026 09:19",
    "pics": [
      {
        "user_id": "0b000000-0000-0000-0000-000000000608",
        "full_name": "WO Project PIC",
        "position": "STAFF",
        "assigned_from": "disposition"
      },
      {
        "user_id": "0b000000-0000-0000-0000-000000000608",
        "full_name": "WO Project PIC",
        "position": "STAFF",
        "assigned_from": "transfer"
      }
    ],
    "attachments": [],
    "steps": [
      {
        "user_id": "0b000000-0000-0000-0000-000000000604",
        "full_name": "WO PO Manager",
        "position": "MANAGER",
        "level": 0,
        "layer": 2,
        "sla_days": null
      },
      {
        "user_id": "0b000000-0000-0000-0000-000000000606",
        "full_name": "WO OSF Senior",
        "position": "SENIOR",
        "level": 1,
        "layer": 1,
        "sla_days": 2
      },
      {
        "user_id": "0b000000-0000-0000-0000-000000000607",
        "full_name": "WO OSF Manager",
        "position": "MANAGER",
        "level": 1,
        "layer": 2,
        "sla_days": 1
      },
      {
        "user_id": "0b000000-0000-0000-0000-000000000609",
        "full_name": "WO Project Senior",
        "position": "SENIOR",
        "level": 2,
        "layer": 1,
        "sla_days": 2
      },
      {
        "user_id": "0b000000-0000-0000-0000-000000000610",
        "full_name": "WO Project Manager",
        "position": "MANAGER",
        "level": 2,
        "layer": 2,
        "sla_days": 1
      }
    ],
    "actions": []
  },
  "process_time": "911.94ms",
  "status": "success",
  "code": "00",
  "message": "Get work order detail succeed"
}
```

#### E9 WO history has project_status_changed rows
User `phi.wo.po.pic` · expected HTTP 200 · got **200** · Pass

```bash
curl -X GET "{{base_url}}/api/v1/work-order/170fefb6-e2bc-4a91-b799-aeae013a3b45/histories" -H "Authorization: Bearer <token of phi.wo.po.pic>"
```

```json
{
  "data": {
    "cycles": [
      {
        "cycle": 1,
        "current": false,
        "steps": [
          {
            "level": 0,
            "layer": 1,
            "status": "approved",
            "actor": "WO PO Senior",
            "received_at": "26-11-2026 09:19",
            "action_at": "26-11-2026 09:19",
            "duration": "0h 0m",
            "remarks": "OK Senior"
          },
          {
            "level": 0,
            "layer": 2,
            "status": "approved",
            "actor": "WO PO Manager",
            "received_at": "26-11-2026 09:19",
            "action_at": "26-11-2026 09:19",
            "duration": "0h 0m",
            "remarks": "OK Manager"
          },
          {
            "level": 1,
            "layer": 1,
            "status": "modified",
            "actor": "WO OSF Senior",
            "received_at": "26-11-2026 09:19",
            "action_at": "26-11-2026 09:19",
            "duration": "0h 0m",
            "remarks": "change title"
          }
        ]
      },
      {
        "cycle": 2,
        "current": true,
        "steps": [
          {
            "level": 1,
            "layer": 2,
            "status": "modification_accepted",
            "actor": "WO OSF Manager",
            "received_at": "26-11-2026 09:19",
            "action_at": "26-11-2026 09:19",
            "duration": "0h 0m",
            "remarks": ""
          },
          {
            "level": 0,
            "layer": 2,
            "status": "modification_accepted",
            "actor": "WO PO Manager",
            "received_at": "26-11-2026 09:19",
            "action_at": "26-11-2026 09:19",
            "duration": "0h 0m",
            "remarks": "OK"
          },
          {
            "level": 1,
            "layer": 1,
            "status": "transferred",
            "actor": "WO OSF Senior",
            "received_at": "26-11-2026 09:19",
            "action_at": "26-11-2026 09:19",
            "duration": "0h 0m",
            "remarks": "Project scope"
          },
          {
            "level": 2,
            "layer": 1,
            "status": "approved",
            "actor": "WO Project Senior",
            "received_at": "26-11-2026 09:19",
            "action_at": "26-11-2026 09:19",
            "duration": "0h 0m",
            "remarks": ""
          }
        ]
      }
    ],
    "events": [
      {
        "action": "submitted",
        "from_status": "draft",
        "to_status": "waiting_approval",
        "level": 0,
        "layer": 1,
        "actor": "WO PO PIC",
        "created_at": "26-11-2026 09:19",
        "notes": ""
      },
      {
        "action": "approved",
        "from_status": "waiting_approval",
        "to_status": "waiting_approval",
        "level": 0,
        "layer": 1,
        "actor": "WO PO Senior",
        "created_at": "26-11-2026 09:19",
        "notes": "OK Senior"
      },
      {
        "action": "approved",
        "from_status": "waiting_approval",
        "to_status": "waiting_approval",
        "level": 0,
        "layer": 2,
        "actor": "WO PO Manager",
        "created_at": "26-11-2026 09:19",
        "notes": "OK Manager"
      },
      {
        "action": "approval_flow_set",
        "from_status": "waiting_approval",
        "to_status": "waiting_approval",
        "level": 1,
        "layer": 1,
        "actor": "WO PO Manager",
        "created_at": "26-11-2026 09:19",
        "notes": "89ca5408-76c9-4ba5-80bc-e8d961515e77"
      },
      {
        "action": "modified",
        "from_status": "waiting_approval",
        "to_status": "modification_review",
        "level": 1,
        "layer": 1,
        "actor": "WO OSF Senior",
        "created_at": "26-11-2026 09:19",
        "notes": "change title",
        "changes": [
          {
            "field": "title",
            "before": "Curl A 0918",
            "after": "Curl A 0918 (changed by OSF)"
          }
        ]
      },
      {
        "action": "modification_accepted",
        "from_status": "modification_review",
        "to_status": "modification_review",
        "level": 1,
        "layer": 2,
        "actor": "WO OSF Manager",
        "created_at": "26-11-2026 09:19",
        "notes": ""
      },
      {
        "action": "modification_accepted",
        "from_status": "modification_review",
        "to_status": "approved",
        "level": 0,
        "layer": 2,
        "actor": "WO PO Manager",
        "created_at": "26-11-2026 09:19",
        "notes": "OK"
      },
      {
        "action": "approval_flow_set",
        "from_status": "waiting_approval",
        "to_status": "waiting_approval",
        "level": 2,
        "layer": 1,
        "actor": "WO OSF Senior",
        "created_at": "26-11-2026 09:19",
        "notes": "36bc07b2-e7bd-4fd1-a43e-0fb468ecea74"
      },
      {
        "action": "transferred",
        "from_status": "approved",
        "to_status": "waiting_approval",
        "level": 1,
        "layer": 1,
        "actor": "WO OSF Senior",
        "created_at": "26-11-2026 09:19",
        "notes": "Project scope"
      },
      {
        "action": "approved",
        "from_status": "waiting_approval",
        "to_status": "approved",
        "level": 2,
        "layer": 1,
        "actor": "WO Project Senior",
        "created_at": "26-11-2026 09:19",
        "notes": ""
      },
      {
        "action": "disposed",
        "from_status": "approved",
        "to_status": "project_preparation",
        "level": 2,
        "layer": 1,
        "actor": "WO Project Senior",
        "created_at": "26-11-2026 09:19",
        "notes": "routine work"
      },
      {
        "action": "project_status_changed",
        "from_status": "project_preparation",
        "to_status": "project_approval",
        "level": 2,
        "layer": 1,
        "actor": "WO Project PIC",
        "created_at": "26-11-2026 09:21",
        "notes": "649a14df-b3a0-44e8-982f-cf573e2c13a5"
      },
      {
        "action": "pr
... (cut)
```

### F. Concurrency guard: two approves of the same step at the same moment

#### F1 create WO "Curl F 0918"
User `phi.wo.po.pic` · expected HTTP 200 · got **200** · Pass

```bash
curl -X POST "{{base_url}}/api/v1/work-order/phss" -H "Authorization: Bearer <token of phi.wo.po.pic>" --form-string 'title=Curl F 0918' --form-string 'description=Curl test PR #1548' --form-string 'urgency_level=important' --form-string 'request_to=osf' --form-string 'field_id=8248bb0c-a37c-423c-9ce6-36c592f79906' --form-string 'start_date=01-12-2026' --form-string 'end_date=15-12-2026' --form-string 'approval_route_id=87acd375-d296-401c-8e1f-ad6fa034693c' --form-string 'budget_type=["abo_routine"]'
```

```json
{
  "data": {
    "id": "d3c5d9c1-e178-49e0-980d-d1a42d1c9ccf",
    "wo_number": "0053/WO/PO/2026",
    "status": "waiting_approval",
    "current_level": 0,
    "current_layer": 1,
    "created_date": "26-11-2026",
    "attachment_count": 0
  },
  "process_time": "5126.21ms",
  "status": "success",
  "code": "00",
  "message": "Create work order succeed"
}
```

#### F2 Senior approve #1 (sent at the same time)
User `phi.wo.po.senior` · expected HTTP (200, 400, 409) · got **500** · FAIL

```bash
curl -X POST "{{base_url}}/api/v1/work-order/d3c5d9c1-e178-49e0-980d-d1a42d1c9ccf/approve" -H "Authorization: Bearer <token of phi.wo.po.senior>" -H "Content-Type: application/json" -d '{"remarks": "parallel 1"}'
```

```json
{
  "error_data": {
    "title": "Failed",
    "description": "Failed to approve work order",
    "icon": "https://storage.googleapis.com/phi-dev-bucket/assets/failed-icon.png",
    "primary_text": "OK",
    "secondary_text": "",
    "primary_link": "",
    "secondary_link": "",
    "dismissed_link": ""
  },
  "process_time": "35827.33ms",
  "status": "failed",
  "code": "99",
  "message": "Failed to approve work order"
}
```

#### F3 Senior approve #2 (sent at the same time)
User `phi.wo.po.senior` · expected HTTP (200, 400, 409) · got **500** · FAIL

```bash
curl -X POST "{{base_url}}/api/v1/work-order/d3c5d9c1-e178-49e0-980d-d1a42d1c9ccf/approve" -H "Authorization: Bearer <token of phi.wo.po.senior>" -H "Content-Type: application/json" -d '{"remarks": "parallel 2"}'
```

```json
{
  "error_data": {
    "title": "Failed",
    "description": "Failed to approve work order",
    "icon": "https://storage.googleapis.com/phi-dev-bucket/assets/failed-icon.png",
    "primary_text": "OK",
    "secondary_text": "",
    "primary_link": "",
    "secondary_link": "",
    "dismissed_link": ""
  },
  "process_time": "38589.95ms",
  "status": "failed",
  "code": "99",
  "message": "Failed to approve work order"
}
```

#### F5 WO moved one layer only (Layer 2)
User `phi.wo.po.pic` · expected HTTP 200 · got **500** · FAIL

```bash
curl -X GET "{{base_url}}/api/v1/work-order/d3c5d9c1-e178-49e0-980d-d1a42d1c9ccf" -H "Authorization: Bearer <token of phi.wo.po.pic>"
```

```json
{
  "type": "https://datatracker.ietf.org/doc/html/rfc7231#section-6.6.1",
  "title": "Oops.. something went wrong",
  "status": 500,
  "detail": "Connection Timeout Expired.  The timeout period elapsed while attempting to consume the pre-login handshake acknowledgement.  This could be because the pre-login handshake failed or the server was unable to respond back in time.  The duration spent while attempting to connect to this server was - [Pre-Login] initialization=87; handshake=14916; \r\nUnknown error: 258",
  "instance": "/api/v1/work-order/d3c5d9c1-e178-49e0-980d-d1a42d1c9ccf"
}
```

`work_orders.row_version` of WO F: `232829`

### G. WO number format (WO-T20): no config row on dev, so the default format

#### G1 WO number uses the default format 0000/WO/PO/yyyy
User `phi.wo.po.pic` · expected HTTP 200 · got **200** · Pass

```bash
curl -X GET "{{base_url}}/api/v1/work-order/d3c5d9c1-e178-49e0-980d-d1a42d1c9ccf" -H "Authorization: Bearer <token of phi.wo.po.pic>"
```

```json
{
  "data": {
    "id": "d3c5d9c1-e178-49e0-980d-d1a42d1c9ccf",
    "wo_number": "0053/WO/PO/2026",
    "title": "Curl F 0918",
    "description": "Curl test PR #1548",
    "urgency_level": "important",
    "requestor_department": "Production Operations",
    "request_to": "osf",
    "request_to_department": "Operation & Surface Facilities",
    "function": null,
    "category": null,
    "type_service": null,
    "schedule_kind": "project",
    "field_id": "8248bb0c-a37c-423c-9ce6-36c592f79906",
    "area_id": null,
    "location": null,
    "start_date": "01-12-2026",
    "end_date": "15-12-2026",
    "wbs": [],
    "rkap_id": null,
    "budget_type": "abo_routine",
    "production_impact": {
      "production_gain_gas": null,
      "production_gain_oil": null,
      "loss_avoidance_gas": null,
      "loss_avoidance_oil": null,
      "lpo_potential_gas": null,
      "lpo_potential_oil": null
    },
    "status": "waiting_approval",
    "current_level": 0,
    "current_layer": 1,
    "no_reject": false,
    "transferred_to_department": null,
    "transferred_sub_department": null,
    "disposition_work_type": null,
    "created_by": "0b000000-0000-0000-0000-000000000601",
    "created_date": "26-11-2026 09:22",
    "submitted_date": "26-11-2026 09:22",
    "approve_date": null,
    "pics": [],
    "attachments": [],
    "steps": [
      {
        "user_id": "0b000000-0000-0000-0000-000000000602",
        "full_name": "WO PO Senior",
        "position": "SENIOR",
        "level": 0,
        "layer": 1,
        "sla_days": null
      },
      {
        "user_id": "0b000000-0000-0000-0000-000000000604",
        "full_name": "WO PO Manager",
        "position": "MANAGER",
        "level": 0,
        "layer": 2,
        "sla_days": null
      }
    ],
    "actions": []
  },
  "process_time": "1064.15ms",
  "status": "success",
  "code": "00",
  "message": "Get work order detail succeed"
}
```

### H. In-app notifications (seed on dev, 26 Nov)

#### H1 WO A: submit, Level 0, target, change, transfer, disposition
Pass

| Template | To | Title |
|---|---|---|
| `approval_request` | `po.senior` | Work Order Approval Request |
| `approval_request` | `po.manager` | Work Order Approval Request |
| `approved_level_1` | `po.pic` | Work Order Approved at Level 1 |
| `incoming_request` | `osf.senior` | Incoming Work Order Request |
| `approved_level_2` | `po.pic` | Work Order Approved at Level 2 |
| `modified` | `osf.manager` | Work Order Modified |
| `modification_verification` | `po.manager` | Modification Verification |
| `modification_approved` | `osf.senior` | Modification Approved |
| `modification_approved` | `po.pic` | Modification Approved |
| `modification_approved` | `osf.manager` | Modification Approved |
| `transferred_in` | `prj.pic` | Transferred Work Order |
| `transferred_in` | `prj.senior` | Transferred Work Order |
| `transferred` | `po.pic` | Work Order Transferred |
| `approved_target` | `po.pic` | Work Order Approved by Target Department |
| `disposition_created` | `po.pic` | Disposition Created |
| `disposition_created` | `prj.pic` | Disposition Created |

#### H2 WO B: reject round, cancel, final reject
Pass

| Template | To | Title |
|---|---|---|
| `approval_request` | `po.senior` | Work Order Approval Request |
| `rejection_approval` | `po.senior2` | Rejection Approval |
| `rejection_cancelled` | `po.senior` | Rejection Cancelled |
| `rejection_cancelled` | `po.pic` | Rejection Cancelled |
| `rejection_approval` | `po.senior2` | Rejection Approval |
| `rejection_approval` | `po.manager` | Rejection Approval |
| `rejected` | `po.senior` | Work Order Rejected |
| `rejected` | `po.senior2` | Work Order Rejected |
| `rejected` | `po.pic` | Work Order Rejected |

#### H3 WO D1: change refused by the Manager
Pass

| Template | To | Title |
|---|---|---|
| `approval_request` | `po.senior` | Work Order Approval Request |
| `modified` | `po.pic` | Work Order Modified |
| `modified` | `po.manager` | Work Order Modified |
| `modification_rejected` | `po.senior` | Modification Rejected |
| `modification_rejected` | `po.pic` | Modification Rejected |
| `approval_request` | `po.manager` | Work Order Approval Request |
| `approved_level_1` | `po.pic` | Work Order Approved at Level 1 |

# 17 — Data: Action Plan in-app notification templates (seed not run)

- **Ticket / PR:** PHI-2243 / PHI-2442, no code change (seed from commit f37c91e4, 11 Nov 2026)
- **Recorded:** 26 Nov 2026
- **Status:** dev done (user ran the seed with sqlcmd, 26 Nov 2026); prod must run it at release

## Why

QA list items 1–5 and 7: no notification on submit, PO approve, reject request, reject refused, modify request, modify rejected.
Commit f37c91e4 renamed the templates in `ActionPlanApprovalNotifier` (ocean-email-template PR #23) and added
`seed_action_plan_notification_templates.sql`, but the seed was not run. `NotificationDispatcher` finds no template,
logs a warning and sends nothing; the decision still succeeds. On dev the old templates last sent on 9–10 Nov 2026.

| # | Event | Recipients | Template |
|---|---|---|---|
| 1 | SSDP submit | PO pool (active Production Operations users) | `phantom_iac_well_test_request` / `phantom_iac_action_plan_artificial_lift_request` |
| 2 | PO approve | SSDP creator | `phantom_iac_well_test_in_progress` / `phantom_iac_action_plan_artificial_lift_installation_in_progress` |
| 3 | PO reject request | level-1 approvers | `phantom_iac_action_plan_reject_request` |
| 4 | Reject refused (`approval/modify`) | PO pool | `phantom_iac_action_plan_reject_rejected` |
| 5 | PO modify | approvers of the due level | `phantom_iac_action_plan_modify_request`; last level: `phantom_iac_action_plan_modify_ssdp_approval_request` / `phantom_iac_action_plan_artificial_lift_installation_modified` |
| 7 | Modify rejected | PO pool | `phantom_iac_action_plan_modify_rejected` |

## Deploy steps

Run `src-be/DataAccess/Database/seed_action_plan_notification_templates.sql` on prod (idempotent, no `GO`, no `DECLARE`):

```bash
sqlcmd -S '<server>' -d '<database>' -U '<user>' -P '<password>' -C -b -i src-be/DataAccess/Database/seed_action_plan_notification_templates.sql
```

## Verification

1. `SELECT name, type, LEN(message) FROM notification_templates WHERE deleted_at IS NULL AND name IN (...10 names above...)` → 10 rows, `type = notification`, message not empty.
2. Submit a well test as SSDP → `notifications` has a `phantom_iac_well_test_request` row per active Production Operations user.
3. Old events do not get notifications afterwards.
4. Figma copy not compared (no Figma access in the session).

-- 01 Phantom DB (SQL Server, READ ONLY). Run first on PRODUCTION.
-- Decides whether src-be/DataAccess/Database/seed_action_plan_approval.sql is needed.
-- That seed is idempotent for its inserts, but its section 4 (backfill) UPDATEs pep/phss action plans
-- that have approval_status IS NULL. Do NOT run the seed if check C shows live rows that would be backfilled
-- unless that is intended.

-- A. Permission group 30 and permissions 161, 162, 163. Expect 1 group row and 3 permission rows.
SELECT id, name FROM permission_groups WHERE id = 30;
SELECT id, permission_group_id, name FROM permissions WHERE id IN (161, 162, 163) ORDER BY id;

-- B. Custom configurations for the PO review pool. Expect 3 rows.
SELECT name, detail FROM custom_configurations
WHERE name IN ('action_plan_review_permission_id', 'action_plan_review_sla_days', 'work_order_department_short_names')
  AND deleted_at IS NULL;

-- C. Would the seed backfill live plans? Expect 0 in both. If not 0, STOP and review first.
SELECT COUNT(*) AS pep_unprocessed_submitted
FROM pep_action_plan WHERE record_state = 'submitted' AND approval_status IS NULL;
SELECT COUNT(*) AS phss_unprocessed_submitted
FROM phss_action_plan WHERE record_state = 'submitted' AND approval_status IS NULL;

-- D. Notification templates (7). Expect 7.
SELECT COUNT(*) AS action_plan_templates FROM notification_templates
WHERE name LIKE 'phantom_iac_action_plan_%';

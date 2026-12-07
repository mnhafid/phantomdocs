
```sql
-- Action Plan seed / config / data check for production (READ ONLY). Release 20261130-gitlab.
-- status: ok | MISSING | OUTDATED | NEEDS_PATCH | NO_ACTIVE_ROUTE
-- fix_script = the file in src-be/DataAccess/Database/ that fixes the row (all are idempotent).
WITH cfg(name, fix_script) AS (SELECT * FROM (VALUES
    ('work_order_department_short_names',   'seed_action_plan_approval.sql'),
    ('action_plan_review_permission_id',    'seed_action_plan_approval.sql'),
    ('action_plan_review_sla_days',         'seed_action_plan_approval.sql'),
    ('action_plan_bean_setting',            'seed_action_plan_custom_configs.sql'),
    ('action_plan_choke_setting',           'seed_action_plan_custom_configs.sql'),
    ('action_plan_well_test_type',          'seed_action_plan_custom_configs.sql'),
    ('action_plan_production_destination',  'seed_action_plan_custom_configs.sql')
) v(name, fix_script)),
tpl(name, fix_script) AS (SELECT * FROM (VALUES
    ('phantom_iac_action_plan_review_request',                          'seed_action_plan_approval.sql'),
    ('phantom_iac_action_plan_modify_approval_request',                 'seed_action_plan_approval.sql'),
    ('phantom_iac_action_plan_modify_ssdp_approval_request',            'seed_action_plan_approval.sql'),
    ('phantom_iac_action_plan_reject_approval_request',                 'seed_action_plan_approval.sql'),
    ('phantom_iac_action_plan_returned',                                'seed_action_plan_approval.sql'),
    ('phantom_iac_action_plan_approved',                                'seed_action_plan_approval.sql'),
    ('phantom_iac_action_plan_rejected',                                'seed_action_plan_approval.sql'),
    ('phantom_iac_well_test_request',                                   'seed_action_plan_notification_templates.sql'),
    ('phantom_iac_well_test_in_progress',                               'seed_action_plan_notification_templates.sql'),
    ('phantom_iac_well_test_modified',                                  'seed_action_plan_notification_templates.sql'),
    ('phantom_iac_well_test_rejected',                                  'seed_action_plan_notification_templates.sql'),
    ('phantom_iac_action_plan_artificial_lift_request',                 'seed_action_plan_notification_templates.sql'),('phantom_iac_action_plan_artificial_lift_installation_in_progress','seed_action_plan_notification_templates.sql'),
    ('phantom_iac_action_plan_artificial_lift_installation_modified',   'seed_action_plan_notification_templates.sql'),
    ('phantom_iac_action_plan_artificial_lift_installation_rejected',   'seed_action_plan_notification_templates.sql'),
    ('phantom_iac_action_plan_modify_request',                          'seed_action_plan_notification_templates.sql'),
    ('phantom_iac_action_plan_modify_rejected',                         'seed_action_plan_notification_templates.sql'),
    ('phantom_iac_action_plan_reject_request',                          'seed_action_plan_notification_templates.sql'),
    ('phantom_iac_action_plan_reject_rejected',                         'seed_action_plan_notification_templates.sql')
) v(name, fix_script)),
perm(id, name) AS (SELECT * FROM (VALUES
    (153, 'Read PHSS Wells'), (154, 'Modify PHSS Wells'), (155, 'Read PEP Wells'), (156, 'Modify PEP Wells'),
    (161, 'Review Action Plan'), (162, 'Approve Action Plan'), (163, 'Reject Action Plan')
) v(id, name)),
route(category) AS (SELECT * FROM (VALUES
    ('action_plan_phss_well_test'), ('action_plan_pep_well_test'),
    ('action_plan_phss_artificial_lift'), ('action_plan_pep_artificial_lift')
) v(category))
SELECT * FROM (
-- 1. custom_configurations
SELECT 'custom_configurations' AS item_type, c.name AS item,
       CASE WHEN x.id IS NULL THEN 'MISSING'
            WHEN c.name = 'action_plan_well_test_type' AND x.detail NOT LIKE N'%Regular Well Test%' THEN 'OUTDATED'
            ELSE 'ok' END AS status,
       c.fix_script, CAST(x.detail AS nvarchar(300)) AS detail
FROM cfg c
OUTER APPLY (SELECT TOP 1 id, detail FROM custom_configurations WHERE name = c.name AND deleted_at IS NULL) x

UNION ALL
-- 2. permission group 30 + permissions
SELECT 'permission_groups', '30 Action Plan Approval',
       CASE WHEN EXISTS (SELECT 1 FROM permission_groups WHERE id = 30) THEN 'ok' ELSE 'MISSING' END,
       'seed_action_plan_approval.sql', NULL
UNION ALL
SELECT 'permissions', CONCAT(p.id, ' ', p.name),
       CASE WHEN x.cnt IS NULL THEN 'MISSING' ELSE 'ok' END,
       CASE WHEN p.id >= 161 THEN 'seed_action_plan_approval.sql' ELSE 'PHSS/PEP privileges seed' END,
       x.actual_name
FROM perm p
OUTER APPLY (SELECT COUNT(*) AS cnt, MAX(name) AS actual_name FROM permissions WHERE id = p.id HAVING COUNT(*) > 0) x

UNION ALL
-- 3. notification_templates
SELECT 'notification_templates', t.name,
       CASE WHEN EXISTS (SELECT 1 FROM notification_templates n WHERE n.name = t.name AND n.deleted_at IS NULL) THEN 'ok' ELSE 'MISSING' END,
       t.fix_script, NULL
FROM tpl t

UNION ALL
-- 4. approval routes (admin data, made in the Approval Route page)
SELECT 'approval_routes', r.category,
       CASE WHEN x.active > 0 THEN 'ok' ELSE 'NO_ACTIVE_ROUTE' END,
       'Approval Route page (admin)', CONCAT(x.active, ' active: ', x.depts)
FROM route r
OUTER APPLY (SELECT COUNT(*) AS active, STRING_AGG(department_id, ', ') AS depts
             FROM approval_routes WHERE category = r.category AND is_active = 1 AND deleted_at IS NULL) x

UNION ALL
-- 5. data patches
SELECT 'data', 'plans still at modify_returned',
       CASE WHEN x.n > 0 THEN 'NEEDS_PATCH' ELSE 'ok' END,
       'patch_action_plan_modify_returned.sql', CONCAT(x.n, ' plans')
FROM (SELECT (SELECT COUNT(*) FROM phss_action_plan WHERE approval_status = 'modify_returned')
           + (SELECT COUNT(*) FROM pep_action_plan  WHERE approval_status = 'modify_returned') AS n) x
UNION ALL
SELECT 'data', 'submitted plans with approval_status NULL (pre-approval backfill)',
       CASE WHEN x.n > 0 THEN 'NEEDS_PATCH' ELSE 'ok' END,
       'seed_action_plan_approval.sql (step 4)', CONCAT(x.n, ' plans')
FROM (SELECT (SELECT COUNT(*) FROM phss_action_plan WHERE record_state = 'submitted' AND approval_status IS NULL AND deleted_at IS NULL)
           + (SELECT COUNT(*) FROM pep_action_plan  WHERE record_state = 'submitted' AND approval_status IS NULL AND deleted_at IS NULL) AS n) x
UNION ALL
SELECT 'data', 'execution_pic_ids not backfilled',
       CASE WHEN x.n > 0 THEN 'NEEDS_PATCH' ELSE 'ok' END,
       'prod-action-plan-missing-migrations.sql (step 3 UPDATE)', CONCAT(x.n, ' plans')
FROM (SELECT (SELECT COUNT(*) FROM phss_action_plan WHERE execution_pic_id IS NOT NULL AND (execution_pic_ids IS NULL OR execution_pic_ids = N'[]'))
           + (SELECT COUNT(*) FROM pep_action_plan  WHERE execution_pic_id IS NOT NULL AND (execution_pic_ids IS NULL OR execution_pic_ids = N'[]')) AS n) x

) chk
ORDER BY CASE WHEN status = 'ok' THEN 1 ELSE 0 END, item_type, item;


```
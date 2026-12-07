-- 16 Phantom DB (SQL Server): PHI-2119 custom configurations. Run on PRODUCTION by the operator, once.
-- Idempotent: each row is inserted only when no active row with that name exists.
-- Values are copied from the dev DB (custom_configurations) on 2026-12-02.
-- Check 01-B expects these three rows. Run 01 again after this script to confirm: expect 3 rows.

SET NOCOUNT ON;
SET XACT_ABORT ON;
BEGIN TRAN;

-- 1. Action plan review permission (161 = Review Action Plan)
INSERT INTO custom_configurations (id, name, description, detail, created_at, updated_at)
SELECT NEWID(), N'action_plan_review_permission_id', N'PHI-2119: permission id for the PO review pool of action plans',
       N'[{"key":"permission_id","value":"161","note":""}]', SYSDATETIME(), SYSDATETIME()
WHERE NOT EXISTS (SELECT 1 FROM custom_configurations WHERE name = N'action_plan_review_permission_id' AND deleted_at IS NULL);

-- 2. Action plan review SLA in days
INSERT INTO custom_configurations (id, name, description, detail, created_at, updated_at)
SELECT NEWID(), N'action_plan_review_sla_days', N'PHI-2119: days allowed for the PO review of a submitted action plan',
       N'[{"key":"days","value":"3","note":""}]', SYSDATETIME(), SYSDATETIME()
WHERE NOT EXISTS (SELECT 1 FROM custom_configurations WHERE name = N'action_plan_review_sla_days' AND deleted_at IS NULL);

-- 3. Work order department short names (department -> short name shown on work orders)
INSERT INTO custom_configurations (id, name, description, detail, created_at, updated_at)
SELECT NEWID(), N'work_order_department_short_names', N'PHI-2119: short names of departments on work orders',
       N'[{"key":"Subsurface Development Area 1","value":"SDA1","note":""},{"key":"Subsurface Development Area 2","value":"SDA2","note":""},{"key":"Project","value":"PROJECTS","note":""},{"key":"Operation & Surface Facilities","value":"OSF","note":""},{"key":"Production Operations","value":"PO","note":""},{"key":"Drilling","value":"DRILLING","note":""},{"key":"WLI","value":"WLI","note":""}]',
       SYSDATETIME(), SYSDATETIME()
WHERE NOT EXISTS (SELECT 1 FROM custom_configurations WHERE name = N'work_order_department_short_names' AND deleted_at IS NULL);

COMMIT;

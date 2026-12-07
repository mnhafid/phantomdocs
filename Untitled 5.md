```sql
-- Production: apply the 3 missing Action Plan migrations (release 20261130).
--   20261119022243_AddSrpEspToPepActionPlanArtificialLift
--   20261119091214_WidenPepActionPlanArtificialLiftMethod
--   20261125063501_AddExecutionPicIdsToActionPlans
-- Idempotent: each step is guarded, so a re-run does nothing. One transaction: all or nothing.
-- Needs 20261102150929_AddActionPlanApproval first (it adds execution_pic_id). The script stops if it is missing.
-- DBeaver: run as ONE script (Alt+X). No GO. Dynamic SQL (EXEC) is used where a column is added and read in the same batch.

SET XACT_ABORT ON;
BEGIN TRANSACTION;

IF COL_LENGTH('dbo.phss_action_plan', 'execution_pic_id') IS NULL
   OR COL_LENGTH('dbo.pep_action_plan', 'execution_pic_id') IS NULL
    THROW 50001, 'execution_pic_id missing: apply 20261102150929_AddActionPlanApproval first.', 1;

-- 1. 20261119022243_AddSrpEspToPepActionPlanArtificialLift ---------------------------------------------
IF COL_LENGTH('dbo.pep_action_plan_artificial_lift', 'electric_current') IS NULL
    ALTER TABLE dbo.pep_action_plan_artificial_lift ADD electric_current decimal(18,6) NULL;
IF COL_LENGTH('dbo.pep_action_plan_artificial_lift', 'frequency') IS NULL
    ALTER TABLE dbo.pep_action_plan_artificial_lift ADD frequency decimal(18,6) NULL;
IF COL_LENGTH('dbo.pep_action_plan_artificial_lift', 'prime_mover_name') IS NULL
    ALTER TABLE dbo.pep_action_plan_artificial_lift ADD prime_mover_name nvarchar(200) NULL;
IF COL_LENGTH('dbo.pep_action_plan_artificial_lift', 'pump_brand') IS NULL
    ALTER TABLE dbo.pep_action_plan_artificial_lift ADD pump_brand nvarchar(200) NULL;
IF COL_LENGTH('dbo.pep_action_plan_artificial_lift', 'pump_type') IS NULL
    ALTER TABLE dbo.pep_action_plan_artificial_lift ADD pump_type nvarchar(200) NULL;

IF NOT EXISTS (SELECT 1 FROM __EFMigrationsHistory WHERE MigrationId = '20261119022243_AddSrpEspToPepActionPlanArtificialLift')
    INSERT INTO __EFMigrationsHistory (MigrationId, ProductVersion)
    VALUES ('20261119022243_AddSrpEspToPepActionPlanArtificialLift', '9.0.0');

-- 2. 20261119091214_WidenPepActionPlanArtificialLiftMethod (varchar(20) -> varchar(30)) -----------------
IF COL_LENGTH('dbo.pep_action_plan_artificial_lift', 'method') < 30
    ALTER TABLE dbo.pep_action_plan_artificial_lift ALTER COLUMN method varchar(30) NULL;

IF NOT EXISTS (SELECT 1 FROM __EFMigrationsHistory WHERE MigrationId = '20261119091214_WidenPepActionPlanArtificialLiftMethod')
    INSERT INTO __EFMigrationsHistory (MigrationId, ProductVersion)
    VALUES ('20261119091214_WidenPepActionPlanArtificialLiftMethod', '9.0.0');

-- 3. 20261125063501_AddExecutionPicIdsToActionPlans (JSON array, backfilled from execution_pic_id) ------
IF COL_LENGTH('dbo.phss_action_plan', 'execution_pic_ids') IS NULL
BEGIN
    ALTER TABLE dbo.phss_action_plan ADD execution_pic_ids nvarchar(max) NOT NULL DEFAULT (N'[]');
    EXEC(N'UPDATE dbo.phss_action_plan
           SET execution_pic_ids = N''["'' + LOWER(CONVERT(nvarchar(36), execution_pic_id)) + N''"]''
           WHERE execution_pic_id IS NOT NULL;');
END;
IF COL_LENGTH('dbo.pep_action_plan', 'execution_pic_ids') IS NULL
BEGIN
    ALTER TABLE dbo.pep_action_plan ADD execution_pic_ids nvarchar(max) NOT NULL DEFAULT (N'[]');
    EXEC(N'UPDATE dbo.pep_action_plan
           SET execution_pic_ids = N''["'' + LOWER(CONVERT(nvarchar(36), execution_pic_id)) + N''"]''
           WHERE execution_pic_id IS NOT NULL;');
END;

IF NOT EXISTS (SELECT 1 FROM __EFMigrationsHistory WHERE MigrationId = '20261125063501_AddExecutionPicIdsToActionPlans')
    INSERT INTO __EFMigrationsHistory (MigrationId, ProductVersion)
    VALUES ('20261125063501_AddExecutionPicIdsToActionPlans', '9.0.0');

COMMIT TRANSACTION;

-- Check (expect 3 rows):
SELECT MigrationId FROM __EFMigrationsHistory
WHERE MigrationId IN ('20261119022243_AddSrpEspToPepActionPlanArtificialLift',
                      '20261119091214_WidenPepActionPlanArtificialLiftMethod',
                      '20261125063501_AddExecutionPicIdsToActionPlans');

```
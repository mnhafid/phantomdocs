# Work Order: SQL to run on production (release/20261130)

Made 2 Dec 2026 from `oceaninov/phantom` `release/20261130`. Target: the Phantom database (SQL Server).

## Before you start

1. Take a backup of the Phantom database.
2. Run the migrations of the release **in their order**. Steps 1–4 below are only the Work Order migrations. If production runs `dotnet ef database update` (or the full idempotent script of the release), steps 1–4 are already in it: skip them and go to step 5.
3. Run each block **as one script** in SSMS or `sqlcmd -i`. Do not run it statement by statement (DBeaver statement mode): some blocks use `DECLARE` variables and `BEGIN … END`.
4. Every migration block is idempotent: it checks `__EFMigrationsHistory` and skips a migration that is already applied.
5. The seed blocks are idempotent too (`NOT EXISTS` on each row).

Check what is already applied:

```sql
SELECT MigrationId FROM __EFMigrationsHistory
WHERE MigrationId IN (
    N'20261102150929_AddActionPlanApproval',
    N'20261109080000_AddWorkOrderSequences',
    N'20261123141311_AddWorkOrders',
    N'20261125215951_AddWorkOrderRowVersion')
ORDER BY MigrationId;
```

## Order

| Step | What | Source |
|---|---|---|
| 1 | Migration `20261102150929_AddActionPlanApproval` | `dotnet ef migrations script --idempotent` |
| 2 | Migration `20261109080000_AddWorkOrderSequences` | `dotnet ef migrations script --idempotent` |
| 3 | Migration `20261123141311_AddWorkOrders` | `dotnet ef migrations script --idempotent` |
| 4 | Migration `20261125215951_AddWorkOrderRowVersion` | `dotnet ef migrations script --idempotent` |
| 5 | Seed `seed_work_order_permissions.sql` | `src-be/DataAccess/Database/seed_work_order_permissions.sql` |
| 6 | Seed `seed_work_order_config.sql` | `src-be/DataAccess/Database/seed_work_order_config.sql` |
| 7 | Seed `seed_work_order_casbin.sql` | `src-be/DataAccess/Database/seed_work_order_casbin.sql` |
| 8 | Seed `seed_work_order_notification_templates.sql` | `src-be/DataAccess/Database/seed_work_order_notification_templates.sql` |
| 9 | Verify | – |

## Step 1: migration `20261102150929_AddActionPlanApproval`

Action Plan approval tables and `work_order_number` on `pep_action_plan` / `phss_action_plan`. **Not Work Order only:** this is the whole Action Plan approval migration. It has `DECLARE` variables.

```sql
BEGIN TRANSACTION;
IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261102150929_AddActionPlanApproval'
)
BEGIN
    ALTER TABLE [phss_action_plan_well_test] ADD [contract_number] nvarchar(100) NULL;
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261102150929_AddActionPlanApproval'
)
BEGIN
    ALTER TABLE [phss_action_plan_artificial_lift] ADD [asset_number] nvarchar(100) NULL;
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261102150929_AddActionPlanApproval'
)
BEGIN
    ALTER TABLE [phss_action_plan_artificial_lift] ADD [compression_type] decimal(18,6) NULL;
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261102150929_AddActionPlanApproval'
)
BEGIN
    ALTER TABLE [phss_action_plan_artificial_lift] ADD [contract_number] nvarchar(100) NULL;
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261102150929_AddActionPlanApproval'
)
BEGIN
    ALTER TABLE [phss_action_plan_artificial_lift] ADD [cost_allocation] nvarchar(100) NULL;
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261102150929_AddActionPlanApproval'
)
BEGIN
    ALTER TABLE [phss_action_plan_artificial_lift] ADD [owned_by] varchar(20) NULL;
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261102150929_AddActionPlanApproval'
)
BEGIN
    ALTER TABLE [phss_action_plan_artificial_lift] ADD [whc_type] varchar(20) NULL;
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261102150929_AddActionPlanApproval'
)
BEGIN
    ALTER TABLE [phss_action_plan] ADD [approval_status] varchar(30) NULL;
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261102150929_AddActionPlanApproval'
)
BEGIN
    ALTER TABLE [phss_action_plan] ADD [approved_at] datetime NULL;
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261102150929_AddActionPlanApproval'
)
BEGIN
    ALTER TABLE [phss_action_plan] ADD [approved_by] uniqueidentifier NULL;
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261102150929_AddActionPlanApproval'
)
BEGIN
    ALTER TABLE [phss_action_plan] ADD [current_cycle_id] uniqueidentifier NULL;
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261102150929_AddActionPlanApproval'
)
BEGIN
    ALTER TABLE [phss_action_plan] ADD [department_id] nvarchar(50) NULL;
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261102150929_AddActionPlanApproval'
)
BEGIN
    ALTER TABLE [phss_action_plan] ADD [execution_department_id] nvarchar(50) NULL;
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261102150929_AddActionPlanApproval'
)
BEGIN
    ALTER TABLE [phss_action_plan] ADD [execution_pic_id] uniqueidentifier NULL;
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261102150929_AddActionPlanApproval'
)
BEGIN
    ALTER TABLE [phss_action_plan] ADD [rejected_at] datetime NULL;
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261102150929_AddActionPlanApproval'
)
BEGIN
    ALTER TABLE [phss_action_plan] ADD [rejected_by] uniqueidentifier NULL;
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261102150929_AddActionPlanApproval'
)
BEGIN
    ALTER TABLE [phss_action_plan] ADD [requires_approval] bit NOT NULL DEFAULT CAST(0 AS bit);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261102150929_AddActionPlanApproval'
)
BEGIN
    ALTER TABLE [phss_action_plan] ADD [assigned_department] nvarchar(50) NULL;
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261102150929_AddActionPlanApproval'
)
BEGIN
    ALTER TABLE [phss_action_plan] ADD [review_pic_id] uniqueidentifier NULL;
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261102150929_AddActionPlanApproval'
)
BEGIN
    ALTER TABLE [phss_action_plan] ADD [work_order_number] nvarchar(100) NULL;
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261102150929_AddActionPlanApproval'
)
BEGIN
    ALTER TABLE [pep_action_plan_well_test] ADD [contract_number] nvarchar(100) NULL;
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261102150929_AddActionPlanApproval'
)
BEGIN
    ALTER TABLE [pep_action_plan_artificial_lift] ADD [asset_number] nvarchar(100) NULL;
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261102150929_AddActionPlanApproval'
)
BEGIN
    ALTER TABLE [pep_action_plan_artificial_lift] ADD [compression_type] decimal(18,6) NULL;
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261102150929_AddActionPlanApproval'
)
BEGIN
    ALTER TABLE [pep_action_plan_artificial_lift] ADD [contract_number] nvarchar(100) NULL;
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261102150929_AddActionPlanApproval'
)
BEGIN
    ALTER TABLE [pep_action_plan_artificial_lift] ADD [cost_allocation] nvarchar(100) NULL;
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261102150929_AddActionPlanApproval'
)
BEGIN
    ALTER TABLE [pep_action_plan_artificial_lift] ADD [owned_by] varchar(20) NULL;
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261102150929_AddActionPlanApproval'
)
BEGIN
    ALTER TABLE [pep_action_plan_artificial_lift] ADD [whc_type] varchar(20) NULL;
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261102150929_AddActionPlanApproval'
)
BEGIN
    ALTER TABLE [pep_action_plan] ADD [approval_status] varchar(30) NULL;
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261102150929_AddActionPlanApproval'
)
BEGIN
    ALTER TABLE [pep_action_plan] ADD [approved_at] datetime NULL;
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261102150929_AddActionPlanApproval'
)
BEGIN
    ALTER TABLE [pep_action_plan] ADD [approved_by] uniqueidentifier NULL;
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261102150929_AddActionPlanApproval'
)
BEGIN
    ALTER TABLE [pep_action_plan] ADD [current_cycle_id] uniqueidentifier NULL;
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261102150929_AddActionPlanApproval'
)
BEGIN
    ALTER TABLE [pep_action_plan] ADD [department_id] nvarchar(50) NULL;
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261102150929_AddActionPlanApproval'
)
BEGIN
    ALTER TABLE [pep_action_plan] ADD [execution_department_id] nvarchar(50) NULL;
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261102150929_AddActionPlanApproval'
)
BEGIN
    ALTER TABLE [pep_action_plan] ADD [execution_pic_id] uniqueidentifier NULL;
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261102150929_AddActionPlanApproval'
)
BEGIN
    ALTER TABLE [pep_action_plan] ADD [rejected_at] datetime NULL;
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261102150929_AddActionPlanApproval'
)
BEGIN
    ALTER TABLE [pep_action_plan] ADD [rejected_by] uniqueidentifier NULL;
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261102150929_AddActionPlanApproval'
)
BEGIN
    ALTER TABLE [pep_action_plan] ADD [requires_approval] bit NOT NULL DEFAULT CAST(0 AS bit);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261102150929_AddActionPlanApproval'
)
BEGIN
    ALTER TABLE [pep_action_plan] ADD [assigned_department] nvarchar(50) NULL;
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261102150929_AddActionPlanApproval'
)
BEGIN
    ALTER TABLE [pep_action_plan] ADD [review_pic_id] uniqueidentifier NULL;
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261102150929_AddActionPlanApproval'
)
BEGIN
    ALTER TABLE [pep_action_plan] ADD [work_order_number] nvarchar(100) NULL;
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261102150929_AddActionPlanApproval'
)
BEGIN
    -- No DECLARE: EF drops a default constraint here first; none exists on dev. Stop if production has one.
    IF EXISTS (SELECT 1 FROM [sys].[default_constraints] [d]
        INNER JOIN [sys].[columns] [c] ON [d].[parent_column_id] = [c].[column_id] AND [d].[parent_object_id] = [c].[object_id]
        WHERE [d].[parent_object_id] = OBJECT_ID(N'[approval_routes]') AND [c].[name] = N'category')
        THROW 50001, N'approval_routes.category has a default constraint: drop it, then run again.', 1;
    ALTER TABLE [approval_routes] ALTER COLUMN [category] nvarchar(100) NULL;
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261102150929_AddActionPlanApproval'
)
BEGIN
    -- No DECLARE: EF drops a default constraint here first; none exists on dev. Stop if production has one.
    IF EXISTS (SELECT 1 FROM [sys].[default_constraints] [d]
        INNER JOIN [sys].[columns] [c] ON [d].[parent_column_id] = [c].[column_id] AND [d].[parent_object_id] = [c].[object_id]
        WHERE [d].[parent_object_id] = OBJECT_ID(N'[approval_processes]') AND [c].[name] = N'approval_flow')
        THROW 50001, N'approval_processes.approval_flow has a default constraint: drop it, then run again.', 1;
    ALTER TABLE [approval_processes] ALTER COLUMN [approval_flow] nvarchar(100) NOT NULL;
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261102150929_AddActionPlanApproval'
)
BEGIN
    CREATE TABLE [action_plan_approval_cycles] (
        [id] uniqueidentifier NOT NULL DEFAULT ((newid())),
        [action_plan_source] varchar(10) NULL,
        [action_plan_id] uniqueidentifier NOT NULL,
        [cycle_no] int NOT NULL,
        [path] varchar(20) NULL,
        [previous_cycle_id] uniqueidentifier NULL,
        [approval_process_id] uniqueidentifier NULL,
        [decided_by] uniqueidentifier NOT NULL,
        [decided_at] datetime NOT NULL,
        [remarks] nvarchar(max) NULL,
        [outcome] varchar(20) NULL,
        [closed_at] datetime NULL,
        [closed_by] uniqueidentifier NULL,
        [created_at] datetime NOT NULL,
        [created_by] uniqueidentifier NOT NULL,
        CONSTRAINT [PK_action_plan_approval_cycles] PRIMARY KEY ([id]),
        CONSTRAINT [FK_action_plan_approval_cycles_approval_processes] FOREIGN KEY ([approval_process_id]) REFERENCES [approval_processes] ([id]),
        CONSTRAINT [FK_action_plan_approval_cycles_previous_cycle_id] FOREIGN KEY ([previous_cycle_id]) REFERENCES [action_plan_approval_cycles] ([id])
    );
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261102150929_AddActionPlanApproval'
)
BEGIN
    CREATE TABLE [action_plan_approver_slas] (
        [id] uniqueidentifier NOT NULL DEFAULT ((newid())),
        [cycle_id] uniqueidentifier NOT NULL,
        [level] int NOT NULL,
        [sla_days] int NOT NULL,
        CONSTRAINT [PK_action_plan_approver_slas] PRIMARY KEY ([id]),
        CONSTRAINT [FK_action_plan_approver_slas_cycles] FOREIGN KEY ([cycle_id]) REFERENCES [action_plan_approval_cycles] ([id])
    );
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261102150929_AddActionPlanApproval'
)
BEGIN
    CREATE TABLE [action_plan_approvers] (
        [id] uniqueidentifier NOT NULL DEFAULT ((newid())),
        [cycle_id] uniqueidentifier NOT NULL,
        [level] int NOT NULL,
        [user_id] uniqueidentifier NOT NULL,
        CONSTRAINT [PK_action_plan_approvers] PRIMARY KEY ([id]),
        CONSTRAINT [FK_action_plan_approvers_cycles] FOREIGN KEY ([cycle_id]) REFERENCES [action_plan_approval_cycles] ([id]),
        CONSTRAINT [FK_action_plan_approvers_users] FOREIGN KEY ([user_id]) REFERENCES [users] ([id])
    );
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261102150929_AddActionPlanApproval'
)
BEGIN
    CREATE TABLE [action_plan_modifications] (
        [id] uniqueidentifier NOT NULL DEFAULT ((newid())),
        [cycle_id] uniqueidentifier NOT NULL,
        [original_snapshot] nvarchar(max) NULL,
        [proposed_snapshot] nvarchar(max) NULL,
        [changed_fields] nvarchar(max) NULL,
        [applied_at] datetime NULL,
        [applied_by] uniqueidentifier NULL,
        [created_at] datetime NOT NULL,
        [created_by] uniqueidentifier NOT NULL,
        CONSTRAINT [PK_action_plan_modifications] PRIMARY KEY ([id]),
        CONSTRAINT [FK_action_plan_modifications_cycles] FOREIGN KEY ([cycle_id]) REFERENCES [action_plan_approval_cycles] ([id])
    );
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261102150929_AddActionPlanApproval'
)
BEGIN
    EXEC(N'CREATE INDEX [IX_phss_action_plan_approval_status_department] ON [phss_action_plan] ([approval_status], [department_id]) WHERE [deleted_at] IS NULL');
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261102150929_AddActionPlanApproval'
)
BEGIN
    CREATE INDEX [IX_phss_action_plan_current_cycle_id] ON [phss_action_plan] ([current_cycle_id]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261102150929_AddActionPlanApproval'
)
BEGIN
    CREATE INDEX [IX_phss_action_plan_execution_pic_id] ON [phss_action_plan] ([execution_pic_id]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261102150929_AddActionPlanApproval'
)
BEGIN
    CREATE INDEX [IX_phss_action_plan_review_pic_id] ON [phss_action_plan] ([review_pic_id]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261102150929_AddActionPlanApproval'
)
BEGIN
    EXEC(N'CREATE UNIQUE INDEX [UX_phss_action_plan_work_order_number] ON [phss_action_plan] ([work_order_number]) WHERE [work_order_number] IS NOT NULL');
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261102150929_AddActionPlanApproval'
)
BEGIN
    EXEC(N'CREATE INDEX [IX_pep_action_plan_approval_status_department] ON [pep_action_plan] ([approval_status], [department_id]) WHERE [deleted_at] IS NULL');
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261102150929_AddActionPlanApproval'
)
BEGIN
    CREATE INDEX [IX_pep_action_plan_current_cycle_id] ON [pep_action_plan] ([current_cycle_id]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261102150929_AddActionPlanApproval'
)
BEGIN
    CREATE INDEX [IX_pep_action_plan_execution_pic_id] ON [pep_action_plan] ([execution_pic_id]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261102150929_AddActionPlanApproval'
)
BEGIN
    CREATE INDEX [IX_pep_action_plan_review_pic_id] ON [pep_action_plan] ([review_pic_id]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261102150929_AddActionPlanApproval'
)
BEGIN
    EXEC(N'CREATE UNIQUE INDEX [UX_pep_action_plan_work_order_number] ON [pep_action_plan] ([work_order_number]) WHERE [work_order_number] IS NOT NULL');
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261102150929_AddActionPlanApproval'
)
BEGIN
    CREATE INDEX [IX_action_plan_approval_cycles_approval_process_id] ON [action_plan_approval_cycles] ([approval_process_id]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261102150929_AddActionPlanApproval'
)
BEGIN
    CREATE INDEX [IX_action_plan_approval_cycles_previous_cycle_id] ON [action_plan_approval_cycles] ([previous_cycle_id]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261102150929_AddActionPlanApproval'
)
BEGIN
    EXEC(N'CREATE UNIQUE INDEX [UX_action_plan_approval_cycles_plan_cycle_no] ON [action_plan_approval_cycles] ([action_plan_source], [action_plan_id], [cycle_no]) WHERE [action_plan_source] IS NOT NULL');
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261102150929_AddActionPlanApproval'
)
BEGIN
    CREATE UNIQUE INDEX [UX_action_plan_approver_slas_cycle_level] ON [action_plan_approver_slas] ([cycle_id], [level]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261102150929_AddActionPlanApproval'
)
BEGIN
    CREATE INDEX [IX_action_plan_approvers_cycle_level] ON [action_plan_approvers] ([cycle_id], [level]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261102150929_AddActionPlanApproval'
)
BEGIN
    CREATE INDEX [IX_action_plan_approvers_user_id] ON [action_plan_approvers] ([user_id]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261102150929_AddActionPlanApproval'
)
BEGIN
    CREATE UNIQUE INDEX [UX_action_plan_approvers_cycle_user] ON [action_plan_approvers] ([cycle_id], [user_id]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261102150929_AddActionPlanApproval'
)
BEGIN
    CREATE UNIQUE INDEX [UX_action_plan_modifications_cycle_id] ON [action_plan_modifications] ([cycle_id]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261102150929_AddActionPlanApproval'
)
BEGIN
    ALTER TABLE [pep_action_plan] ADD CONSTRAINT [FK_pep_action_plan_current_cycle] FOREIGN KEY ([current_cycle_id]) REFERENCES [action_plan_approval_cycles] ([id]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261102150929_AddActionPlanApproval'
)
BEGIN
    ALTER TABLE [pep_action_plan] ADD CONSTRAINT [FK_pep_action_plan_users_execution_pic_id] FOREIGN KEY ([execution_pic_id]) REFERENCES [users] ([id]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261102150929_AddActionPlanApproval'
)
BEGIN
    ALTER TABLE [pep_action_plan] ADD CONSTRAINT [FK_pep_action_plan_users_review_pic_id] FOREIGN KEY ([review_pic_id]) REFERENCES [users] ([id]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261102150929_AddActionPlanApproval'
)
BEGIN
    ALTER TABLE [phss_action_plan] ADD CONSTRAINT [FK_phss_action_plan_current_cycle] FOREIGN KEY ([current_cycle_id]) REFERENCES [action_plan_approval_cycles] ([id]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261102150929_AddActionPlanApproval'
)
BEGIN
    ALTER TABLE [phss_action_plan] ADD CONSTRAINT [FK_phss_action_plan_users_execution_pic_id] FOREIGN KEY ([execution_pic_id]) REFERENCES [users] ([id]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261102150929_AddActionPlanApproval'
)
BEGIN
    ALTER TABLE [phss_action_plan] ADD CONSTRAINT [FK_phss_action_plan_users_review_pic_id] FOREIGN KEY ([review_pic_id]) REFERENCES [users] ([id]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261102150929_AddActionPlanApproval'
)
BEGIN
    INSERT INTO [__EFMigrationsHistory] ([MigrationId], [ProductVersion])
    VALUES (N'20261102150929_AddActionPlanApproval', N'9.0.0');
END;

COMMIT;
GO
```

## Step 2: migration `20261109080000_AddWorkOrderSequences`

Table `work_order_sequences` (WO number counter).

```sql
BEGIN TRANSACTION;
IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261109080000_AddWorkOrderSequences'
)
BEGIN
    CREATE TABLE [work_order_sequences] (
        [short_name] nvarchar(50) NOT NULL,
        [year] int NOT NULL,
        [last_seq] int NOT NULL,
        [updated_at] datetime NOT NULL,
        CONSTRAINT [PK_work_order_sequences] PRIMARY KEY ([short_name], [year])
    );
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261109080000_AddWorkOrderSequences'
)
BEGIN
    INSERT INTO [__EFMigrationsHistory] ([MigrationId], [ProductVersion])
    VALUES (N'20261109080000_AddWorkOrderSequences', N'9.0.0');
END;

COMMIT;
GO
```

## Step 3: migration `20261123141311_AddWorkOrders`

Tables `work_orders`, `work_order_approvers`, `work_order_pics`, `work_order_histories`, `work_order_attachments`, their indexes, and `projects.work_order_id` with its foreign key.

```sql
BEGIN TRANSACTION;
IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261123141311_AddWorkOrders'
)
BEGIN
    CREATE TABLE [work_orders] (
        [id] uniqueidentifier NOT NULL DEFAULT ((newid())),
        [wo_number] varchar(50) NOT NULL,
        [title] nvarchar(255) NOT NULL,
        [description] nvarchar(max) NULL,
        [urgency_level] varchar(30) NULL,
        [requestor_department] nvarchar(100) NOT NULL,
        [request_to] nvarchar(100) NOT NULL,
        [wo_function] nvarchar(50) NULL,
        [category] nvarchar(100) NULL,
        [schedule_kind] varchar(20) NOT NULL,
        [type_service] nvarchar(100) NULL,
        [field_id] uniqueidentifier NULL,
        [area_id] uniqueidentifier NULL,
        [location] nvarchar(255) NULL,
        [start_date] date NULL,
        [end_date] date NULL,
        [wbs] nvarchar(max) NULL,
        [rkap_id] uniqueidentifier NULL,
        [budget_type] nvarchar(50) NULL,
        [production_gain_gas] float NULL,
        [production_gain_oil] float NULL,
        [loss_avoidance_gas] float NULL,
        [loss_avoidance_oil] float NULL,
        [lpo_potential_gas] float NULL,
        [lpo_potential_oil] float NULL,
        [status] varchar(50) NOT NULL DEFAULT 'draft',
        [current_level] int NOT NULL DEFAULT 0,
        [current_layer] int NOT NULL DEFAULT 0,
        [no_reject] bit NOT NULL DEFAULT CAST(0 AS bit),
        [submitted_at] datetime NULL,
        [approved_at] datetime NULL,
        [remarks] nvarchar(max) NULL,
        [approval_route_id] uniqueidentifier NULL,
        [transferred_to_department] nvarchar(100) NULL,
        [transferred_sub_department] nvarchar(100) NULL,
        [disposition_work_type] nvarchar(50) NULL,
        [action_plan_source] varchar(10) NULL,
        [action_plan_id] uniqueidentifier NULL,
        [parent_work_order_id] uniqueidentifier NULL,
        [created_at] datetime NOT NULL,
        [created_by] uniqueidentifier NOT NULL,
        [updated_at] datetime NULL,
        [updated_by] uniqueidentifier NULL,
        [deleted_at] datetime NULL,
        [deleted_by] uniqueidentifier NULL,
        CONSTRAINT [PK_work_orders] PRIMARY KEY ([id]),
        CONSTRAINT [FK_work_orders_approval_routes] FOREIGN KEY ([approval_route_id]) REFERENCES [approval_routes] ([id]),
        CONSTRAINT [FK_work_orders_areas] FOREIGN KEY ([area_id]) REFERENCES [areas] ([id]),
        CONSTRAINT [FK_work_orders_fields] FOREIGN KEY ([field_id]) REFERENCES [fields] ([field_id]),
        CONSTRAINT [FK_work_orders_parent_work_order_id] FOREIGN KEY ([parent_work_order_id]) REFERENCES [work_orders] ([id]),
        CONSTRAINT [FK_work_orders_rkaps] FOREIGN KEY ([rkap_id]) REFERENCES [rkaps] ([id])
    );
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261123141311_AddWorkOrders'
)
BEGIN
    CREATE TABLE [work_order_approvers] (
        [id] uniqueidentifier NOT NULL DEFAULT ((newid())),
        [work_order_id] uniqueidentifier NOT NULL,
        [stage] int NOT NULL,
        [level] int NOT NULL,
        [layer] int NOT NULL,
        [permission_id] int NULL,
        [sla_hours] int NULL,
        [user_id] uniqueidentifier NOT NULL,
        CONSTRAINT [PK_work_order_approvers] PRIMARY KEY ([id]),
        CONSTRAINT [FK_work_order_approvers_users] FOREIGN KEY ([user_id]) REFERENCES [users] ([id]),
        CONSTRAINT [FK_work_order_approvers_work_orders] FOREIGN KEY ([work_order_id]) REFERENCES [work_orders] ([id])
    );
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261123141311_AddWorkOrders'
)
BEGIN
    CREATE TABLE [work_order_attachments] (
        [id] uniqueidentifier NOT NULL DEFAULT ((newid())),
        [work_order_id] uniqueidentifier NOT NULL,
        [file_name] nvarchar(255) NOT NULL,
        [file_type] varchar(100) NOT NULL,
        [file_size] bigint NOT NULL,
        [file_url] nvarchar(1000) NOT NULL,
        [description] nvarchar(500) NULL,
        [created_at] datetime NOT NULL,
        [created_by] uniqueidentifier NOT NULL,
        [updated_at] datetime NULL,
        [updated_by] uniqueidentifier NULL,
        [deleted_at] datetime NULL,
        [deleted_by] uniqueidentifier NULL,
        CONSTRAINT [PK_work_order_attachments] PRIMARY KEY ([id]),
        CONSTRAINT [FK_work_order_attachments_work_orders] FOREIGN KEY ([work_order_id]) REFERENCES [work_orders] ([id])
    );
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261123141311_AddWorkOrders'
)
BEGIN
    CREATE TABLE [work_order_histories] (
        [id] uniqueidentifier NOT NULL DEFAULT ((newid())),
        [work_order_id] uniqueidentifier NOT NULL,
        [action] varchar(30) NOT NULL,
        [from_status] varchar(50) NULL,
        [to_status] varchar(50) NOT NULL,
        [level] int NOT NULL,
        [layer] int NOT NULL,
        [actor_id] uniqueidentifier NOT NULL,
        [notes] nvarchar(max) NULL,
        [snapshot] nvarchar(max) NULL,
        [created_at] datetime NOT NULL,
        CONSTRAINT [PK_work_order_histories] PRIMARY KEY ([id]),
        CONSTRAINT [FK_work_order_histories_users] FOREIGN KEY ([actor_id]) REFERENCES [users] ([id]),
        CONSTRAINT [FK_work_order_histories_work_orders] FOREIGN KEY ([work_order_id]) REFERENCES [work_orders] ([id])
    );
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261123141311_AddWorkOrders'
)
BEGIN
    CREATE TABLE [work_order_pics] (
        [id] uniqueidentifier NOT NULL DEFAULT ((newid())),
        [work_order_id] uniqueidentifier NOT NULL,
        [user_id] uniqueidentifier NOT NULL,
        [assigned_from] varchar(20) NOT NULL,
        CONSTRAINT [PK_work_order_pics] PRIMARY KEY ([id]),
        CONSTRAINT [FK_work_order_pics_users] FOREIGN KEY ([user_id]) REFERENCES [users] ([id]),
        CONSTRAINT [FK_work_order_pics_work_orders] FOREIGN KEY ([work_order_id]) REFERENCES [work_orders] ([id])
    );
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261123141311_AddWorkOrders'
)
BEGIN
    CREATE INDEX [IX_work_order_approvers_user_id] ON [work_order_approvers] ([user_id]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261123141311_AddWorkOrders'
)
BEGIN
    CREATE UNIQUE INDEX [UX_work_order_approvers_work_order_stage_level_layer_user] ON [work_order_approvers] ([work_order_id], [stage], [level], [layer], [user_id]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261123141311_AddWorkOrders'
)
BEGIN
    CREATE INDEX [IX_work_order_attachments_work_order_id] ON [work_order_attachments] ([work_order_id]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261123141311_AddWorkOrders'
)
BEGIN
    CREATE INDEX [IX_work_order_histories_actor_id] ON [work_order_histories] ([actor_id]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261123141311_AddWorkOrders'
)
BEGIN
    CREATE INDEX [IX_work_order_histories_work_order_created_at] ON [work_order_histories] ([work_order_id], [created_at]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261123141311_AddWorkOrders'
)
BEGIN
    CREATE INDEX [IX_work_order_pics_user_id] ON [work_order_pics] ([user_id]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261123141311_AddWorkOrders'
)
BEGIN
    CREATE UNIQUE INDEX [UX_work_order_pics_work_order_user_assigned_from] ON [work_order_pics] ([work_order_id], [user_id], [assigned_from]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261123141311_AddWorkOrders'
)
BEGIN
    CREATE INDEX [IX_work_orders_approval_route_id] ON [work_orders] ([approval_route_id]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261123141311_AddWorkOrders'
)
BEGIN
    CREATE INDEX [IX_work_orders_area_id] ON [work_orders] ([area_id]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261123141311_AddWorkOrders'
)
BEGIN
    CREATE INDEX [IX_work_orders_created_by] ON [work_orders] ([created_by]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261123141311_AddWorkOrders'
)
BEGIN
    CREATE INDEX [IX_work_orders_field_id] ON [work_orders] ([field_id]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261123141311_AddWorkOrders'
)
BEGIN
    CREATE INDEX [IX_work_orders_parent_work_order_id] ON [work_orders] ([parent_work_order_id]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261123141311_AddWorkOrders'
)
BEGIN
    CREATE INDEX [IX_work_orders_request_to_status] ON [work_orders] ([request_to], [status]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261123141311_AddWorkOrders'
)
BEGIN
    CREATE INDEX [IX_work_orders_requestor_department_status] ON [work_orders] ([requestor_department], [status]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261123141311_AddWorkOrders'
)
BEGIN
    CREATE INDEX [IX_work_orders_rkap_id] ON [work_orders] ([rkap_id]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261123141311_AddWorkOrders'
)
BEGIN
    ALTER TABLE [projects] ADD [work_order_id] uniqueidentifier NULL;
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261123141311_AddWorkOrders'
)
BEGIN
    CREATE INDEX [IX_projects_work_order_id] ON [projects] ([work_order_id]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261123141311_AddWorkOrders'
)
BEGIN
    ALTER TABLE [projects] ADD CONSTRAINT [FK_projects_work_orders] FOREIGN KEY ([work_order_id]) REFERENCES [work_orders] ([id]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261123141311_AddWorkOrders'
)
BEGIN
    IF NOT EXISTS (SELECT 1 FROM sys.indexes WHERE name = 'UX_work_orders_wo_number' AND object_id = OBJECT_ID('dbo.work_orders'))
    BEGIN
        CREATE UNIQUE NONCLUSTERED INDEX UX_work_orders_wo_number
            ON dbo.work_orders (wo_number)
            WHERE deleted_at IS NULL;
    END
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261123141311_AddWorkOrders'
)
BEGIN
    INSERT INTO [__EFMigrationsHistory] ([MigrationId], [ProductVersion])
    VALUES (N'20261123141311_AddWorkOrders', N'9.0.0');
END;

COMMIT;
GO
```

## Step 4: migration `20261125215951_AddWorkOrderRowVersion`

Column `work_orders.row_version`.

```sql
BEGIN TRANSACTION;
IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261125215951_AddWorkOrderRowVersion'
)
BEGIN
    ALTER TABLE [work_orders] ADD [row_version] rowversion NULL;
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261125215951_AddWorkOrderRowVersion'
)
BEGIN
    INSERT INTO [__EFMigrationsHistory] ([MigrationId], [ProductVersion])
    VALUES (N'20261125215951_AddWorkOrderRowVersion', N'9.0.0');
END;

COMMIT;
GO
```

## Step 5: `seed_work_order_permissions.sql`

Permission groups 31 / 32 and permissions 273, 274, 275, 277, 278, 279.

```sql
-- Work Order privileges on the Phantom side (SQL Server). Run BEFORE retina_work_order_roles.oracle.sql.
-- Groups 31 'Work Order' / 32 'Work Order Approval', privileges 273, 274, 275, 277, 278, 279 (= WorkOrderPermissions).
-- 276 is not used (TD37): one approval layer, the approve privilege is 277.
-- Same rows as the dev test seed (docs/WorkOrder/sql/seed_wo_test_users.sql §1). Idempotent; DBeaver-safe (no DECLARE / GO).
-- permissions / permission_groups have no primary key: the NOT EXISTS stops duplicate ids.
-- If prod already uses 273-279 or 31-32 for something else, stop: change WorkOrderPermissions and this file first.
--   SELECT id, name FROM permissions WHERE id BETWEEN 273 AND 279;   -- dev has 276 / 277 with the old names: see the UPDATE below
--   SELECT id, name FROM permission_groups WHERE id IN (31, 32);

SET XACT_ABORT ON;
BEGIN TRANSACTION;

INSERT INTO permission_groups (id, name, description, created_at, updated_at)
SELECT v.id, v.name, v.name, GETDATE(), GETDATE()
FROM (VALUES (31, 'Work Order'), (32, 'Work Order Approval')) v (id, name)
WHERE NOT EXISTS (SELECT 1 FROM permission_groups g WHERE g.id = v.id);

INSERT INTO permissions (id, permission_group_id, name, description, created_at)
SELECT v.id, v.grp, v.name, v.description, GETDATE()
FROM (VALUES
    (273, 31, 'Read Work Order', 'View the Work Order pages'),
    (274, 31, 'Create Work Order', 'Requestor: create, save as draft and submit a Work Order'),
    (275, 31, 'Process Work Order', 'PIC of Level 1 / 2: disposition, create project, finish'),
    (278, 31, 'Set Approval Flow', 'Target / assigned department: select the approval route of that department'),
    (279, 31, 'Transfer Work Order', 'Target department: transfer the Work Order to the assigned department'),
    (277, 32, 'Approve Work Order', 'User of the Work Order approval route (one layer, every Level)')
) v (id, grp, name, description)
WHERE NOT EXISTS (SELECT 1 FROM permissions p WHERE p.id = v.id);

-- dev / staging: rename 277 if the old 'Layer 2' row exists. 276 stays in the table where it exists, but no role uses it.
UPDATE permissions SET name = 'Approve Work Order', description = 'User of the Work Order approval route (one layer, every Level)'
WHERE id = 277 AND name <> 'Approve Work Order';

COMMIT TRANSACTION;
```

## Step 6: `seed_work_order_config.sql`

`work_order.request_to`, `work_order.categories_without_approval`, and the short names in `work_order_department_short_names`. **Read the warning in step 3 first.**

> **Warning (WO-T34 UPDATE):** this file has an UPDATE that changes the `projects` value from "Project" to "Projects". Run it only if production `users.department` is **"Projects"**. If production users have **"Project"** (as on Ocean dev), remove that UPDATE before you run the file, or the Projects users lose their Incoming Work Orders. Check first:
>
> ```sql
> SELECT department, COUNT(*) FROM users WHERE deleted_at IS NULL AND department LIKE 'Project%' GROUP BY department;
> ```

```sql
-- Work Order config seeds. Run AFTER migration 20261123141311_AddWorkOrders.
-- Idempotent; DBeaver-safe (no DECLARE / GO). Literal GUIDs.

SET XACT_ABORT ON;
BEGIN TRANSACTION;

-- Request To options of the Create Work Order form.
-- key   = the FE code stored in work_orders.request_to (FE API Spec, 25 Nov).
-- value = the users.department name of the department that receives the WO. The Incoming tab matches through it.
-- The value must be equal to users.department, else nobody sees the WO as incoming (G33: check WLI, PHSS Field, Sangatta Field on the DB).
INSERT INTO custom_configurations (id, name, description, detail, created_at, created_by, updated_at, updated_by)
SELECT '33333333-3333-3333-3333-333333330101', 'work_order.request_to', 'Work Order - Request To code -> receiving department (users.department)',
       N'[{"key":"osf","value":"Operation & Surface Facilities","note":"project based"},'
     + N'{"key":"projects","value":"Projects","note":"project based"},'
     + N'{"key":"po","value":"Production Operations","note":"simple schedule"},'
     + N'{"key":"wli","value":"WLI","note":"simple schedule"},'
     + N'{"key":"phss_field","value":"PHSS Field","note":"simple schedule; functions wo_ws, facility_maintenance"},'
     + N'{"key":"sangatta_field","value":"Sangatta Field","note":"simple schedule; functions ram, pe, production"}]',
       GETDATE(), (SELECT TOP 1 id FROM users WHERE deleted_at IS NULL ORDER BY created_at),
       GETDATE(), (SELECT TOP 1 id FROM users WHERE deleted_at IS NULL ORDER BY created_at)
WHERE NOT EXISTS (SELECT 1 FROM custom_configurations WHERE name = 'work_order.request_to' AND deleted_at IS NULL);

-- WO-T34 (29 Nov): the Projects department is "Projects" (with s). Transfer and Level 1 take the name from this row.
-- Changes a row made before with "Project"; a row that already says "Projects" does not match, so it can run again.
UPDATE custom_configurations
SET detail = REPLACE(detail, N'"key":"projects","value":"Project"', N'"key":"projects","value":"Projects"'), updated_at = GETDATE()
WHERE name = 'work_order.request_to' AND deleted_at IS NULL
  AND detail LIKE N'%"key":"projects","value":"Project"%' AND detail NOT LIKE N'%"key":"projects","value":"Projects"%';

-- Categories that skip every approval step (R1). From decision D4: these Action Plan kinds are auto-approved today.
INSERT INTO custom_configurations (id, name, description, detail, created_at, created_by, updated_at, updated_by)
SELECT '33333333-3333-3333-3333-333333330102', 'work_order.categories_without_approval', 'Work Order - category codes with no approval',
       N'[{"key":"choke_adjustment","value":"","note":""},'
     + N'{"key":"sonolog_bjp_update","value":"","note":""},'
     + N'{"key":"artificial_lift_update","value":"","note":""},'
     + N'{"key":"maintenance_field","value":"","note":""},'
     + N'{"key":"modification","value":"","note":""}]',
       GETDATE(), (SELECT TOP 1 id FROM users WHERE deleted_at IS NULL ORDER BY created_at),
       GETDATE(), (SELECT TOP 1 id FROM users WHERE deleted_at IS NULL ORDER BY created_at)
WHERE NOT EXISTS (SELECT 1 FROM custom_configurations WHERE name = 'work_order.categories_without_approval' AND deleted_at IS NULL);

-- WO number short names (G32). The row is made by seed_action_plan_approval.sql (SDA 1 / SDA 2), so this appends the
-- missing requestor departments to it. key = users.department, value = short name in {seq}/WO/{short}/{year}.
-- Each UPDATE adds its key only when the key is not in the row yet, so the script can run again.
UPDATE custom_configurations SET detail = JSON_MODIFY(detail, 'append $', JSON_QUERY(N'{"key":"Project","value":"PROJECTS","note":""}')), updated_at = GETDATE()
WHERE name = 'work_order_department_short_names' AND deleted_at IS NULL
  AND NOT EXISTS (SELECT 1 FROM OPENJSON(detail) WITH ([key] nvarchar(200) '$.key') j WHERE j.[key] = N'Project');

UPDATE custom_configurations SET detail = JSON_MODIFY(detail, 'append $', JSON_QUERY(N'{"key":"Operation & Surface Facilities","value":"OSF","note":""}')), updated_at = GETDATE()
WHERE name = 'work_order_department_short_names' AND deleted_at IS NULL
  AND NOT EXISTS (SELECT 1 FROM OPENJSON(detail) WITH ([key] nvarchar(200) '$.key') j WHERE j.[key] = N'Operation & Surface Facilities');

UPDATE custom_configurations SET detail = JSON_MODIFY(detail, 'append $', JSON_QUERY(N'{"key":"Production Operations","value":"PO","note":""}')), updated_at = GETDATE()
WHERE name = 'work_order_department_short_names' AND deleted_at IS NULL
  AND NOT EXISTS (SELECT 1 FROM OPENJSON(detail) WITH ([key] nvarchar(200) '$.key') j WHERE j.[key] = N'Production Operations');

UPDATE custom_configurations SET detail = JSON_MODIFY(detail, 'append $', JSON_QUERY(N'{"key":"Drilling","value":"DRILLING","note":""}')), updated_at = GETDATE()
WHERE name = 'work_order_department_short_names' AND deleted_at IS NULL
  AND NOT EXISTS (SELECT 1 FROM OPENJSON(detail) WITH ([key] nvarchar(200) '$.key') j WHERE j.[key] = N'Drilling');

UPDATE custom_configurations SET detail = JSON_MODIFY(detail, 'append $', JSON_QUERY(N'{"key":"WLI","value":"WLI","note":""}')), updated_at = GETDATE()
WHERE name = 'work_order_department_short_names' AND deleted_at IS NULL
  AND NOT EXISTS (SELECT 1 FROM OPENJSON(detail) WITH ([key] nvarchar(200) '$.key') j WHERE j.[key] = N'WLI');

COMMIT TRANSACTION;

-- CHECK before you run: the keys "Drilling" and "WLI" (and the Request To values "WLI", "PHSS Field", "Sangatta Field")
-- are the names from the Request To list, not from users.department. Change them if the DB names are different:
--   SELECT DISTINCT department FROM users WHERE deleted_at IS NULL ORDER BY department;
```

## Step 7: `seed_work_order_casbin.sql`

Casbin `p` rows for 273–279.

```sql
-- Work Order privileges in casbin (SQL Server). Run AFTER seed_work_order_permissions.sql.
-- Why: GET /users/by-permission/{id} reads casbin for every permission (PR #1558, 27 Nov). Before, 273-279 were read from
-- the Retina ACL only, so casbin has no rows for them and the WO user pickers would be empty.
-- Grants = TD36 on the Phantom roles that have the SYSROLE pattern names (the same names as the Retina SYSROLEs):
--   '... - Modify - Leader' / '... - Modify - Member'   273, 274, 275
--   '... - Approval - Member'                            273, 277, 278, 279
--   '... - Read - Guest'                                 273
--   'Super Admin'                                        273, 274, 275, 277, 278, 279
-- p row: v0 = role{roles.id}, v1 = permission_group_id (31 Work Order, 32 Work Order Approval), v2 = permission id, v3 = '*'.
-- Idempotent (NOT EXISTS), DBeaver-safe (no DECLARE / GO). The users get these roles through their casbin g rows.
-- Check first:  SELECT id, name FROM roles WHERE deleted_at IS NULL AND (name LIKE '% - Modify - %' OR name LIKE '% - Approval - Member' OR name LIKE '% - Read - Guest' OR name = 'Super Admin');

SET XACT_ABORT ON;
BEGIN TRANSACTION;

INSERT INTO casbin_rule (ptype, v0, v1, v2, v3)
SELECT 'p', 'role' + CAST(r.id AS nvarchar(20)), g.grp, g.perm, '*'
FROM roles r
JOIN (VALUES
    ('modify',   '31', '273'), ('modify',   '31', '274'), ('modify', '31', '275'),
    ('approval', '31', '273'), ('approval', '32', '277'), ('approval', '31', '278'), ('approval', '31', '279'),
    ('guest',    '31', '273'),
    ('admin',    '31', '273'), ('admin',    '31', '274'), ('admin', '31', '275'),
    ('admin',    '32', '277'), ('admin',    '31', '278'), ('admin', '31', '279')
) g (kind, grp, perm)
  ON g.kind = CASE
        WHEN r.name = 'Super Admin' THEN 'admin'
        WHEN r.name LIKE '% - Modify - Leader' OR r.name LIKE '% - Modify - Member' THEN 'modify'
        WHEN r.name LIKE '% - Approval - Member' THEN 'approval'
        WHEN r.name LIKE '% - Read - Guest' THEN 'guest'
     END
WHERE r.deleted_at IS NULL
  AND NOT EXISTS (
      SELECT 1 FROM casbin_rule c
      WHERE c.ptype = 'p' AND c.v0 = 'role' + CAST(r.id AS nvarchar(20)) AND c.v2 = g.perm);

COMMIT TRANSACTION;
```

## Step 8: `seed_work_order_notification_templates.sql`

The Work Order in-app notification templates.

```sql
-- In-app notification templates of the Work Order (TD17: in-app only; 03-Endpoint-Plan.md §6.2), filled by WorkOrderNotifier.
-- Idempotent; DBeaver-safe (no DECLARE / GO). Run once per environment; re-run after a template change.
-- HTML: our own copy until the FE team adds the files to ocean-email-template/phantom/notification_inapp_content/<name>.html.
-- Placeholders: {{wo_number}}, {{title}}, {{requestor_department}}, {{department}} (of the actor), {{actor_name}}, {{level}}, {{remarks}}, {{project_no}} (N18 only), [fullname].
-- Link (set by the backend): {WebBaseUrl}/work-order/{id}.

-- N1: users of the Level 0 step that is due.
INSERT INTO notification_templates (id, name, title, message, notification_category_id, color_code, created_at, created_by)
SELECT '22222222-2222-2222-2222-222222225001', 'phantom_iac_wo_approval_request', 'Work Order Approval Request', N'',
       (SELECT TOP 1 id FROM notification_categories WHERE name = 'Request'),
       'info',
       GETDATE(), (SELECT TOP 1 id FROM users WHERE deleted_at IS NULL ORDER BY created_at)
WHERE NOT EXISTS (SELECT 1 FROM notification_templates WHERE id = '22222222-2222-2222-2222-222222225001');

UPDATE notification_templates
SET name = 'phantom_iac_wo_approval_request', title = 'Work Order Approval Request', color_code = 'info', updated_at = GETDATE(),
    message = N'<div style="width: 100%">
  <div style="display: flex; flex-direction: column; gap: 4px">
    <span style="color: #62748e">
      Work Order <span style="color: #ff6900">{{wo_number}}</span> ({{title}}) from {{requestor_department}} needs your approval.
    </span>

    <span style="color: #ff6900; font-weight: bold">
      Go to Work Order &rarr;
    </span>
  </div>
</div>'
WHERE id = '22222222-2222-2222-2222-222222225001';

-- N2: the requestor (Layer 1 of Level 0 approved).
INSERT INTO notification_templates (id, name, title, message, notification_category_id, color_code, created_at, created_by)
SELECT '22222222-2222-2222-2222-222222225002', 'phantom_iac_wo_approved_level_1', 'Work Order Approved at Level 1', N'',
       (SELECT TOP 1 id FROM notification_categories WHERE name = 'Approval'),
       'info',
       GETDATE(), (SELECT TOP 1 id FROM users WHERE deleted_at IS NULL ORDER BY created_at)
WHERE NOT EXISTS (SELECT 1 FROM notification_templates WHERE id = '22222222-2222-2222-2222-222222225002');

UPDATE notification_templates
SET name = 'phantom_iac_wo_approved_level_1', title = 'Work Order Approved at Level 1', color_code = 'info', updated_at = GETDATE(),
    message = N'<div style="width: 100%">
  <div style="display: flex; flex-direction: column; gap: 4px">
    <span style="color: #62748e">
      Work Order <span style="color: #ff6900">{{wo_number}}</span> was approved by {{actor_name}} and now waits for the Manager.
    </span>

    <span style="color: #ff6900; font-weight: bold">
      Go to Work Order &rarr;
    </span>
  </div>
</div>'
WHERE id = '22222222-2222-2222-2222-222222225002';

-- N3: the target department users with permission 278 (Set Approval Flow); the Level has no flow yet (TD44).
INSERT INTO notification_templates (id, name, title, message, notification_category_id, color_code, created_at, created_by)
SELECT '22222222-2222-2222-2222-222222225003', 'phantom_iac_wo_incoming_request', 'Incoming Work Order Request', N'',
       (SELECT TOP 1 id FROM notification_categories WHERE name = 'Request'),
       'info',
       GETDATE(), (SELECT TOP 1 id FROM users WHERE deleted_at IS NULL ORDER BY created_at)
WHERE NOT EXISTS (SELECT 1 FROM notification_templates WHERE id = '22222222-2222-2222-2222-222222225003');

UPDATE notification_templates
SET name = 'phantom_iac_wo_incoming_request', title = 'Incoming Work Order Request', color_code = 'info', updated_at = GETDATE(),
    message = N'<div style="width: 100%">
  <div style="display: flex; flex-direction: column; gap: 4px">
    <span style="color: #62748e">
      Incoming Work Order <span style="color: #ff6900">{{wo_number}}</span> ({{title}}) from {{requestor_department}}. Please set its approval flow.
    </span>

    <span style="color: #ff6900; font-weight: bold">
      Go to Work Order &rarr;
    </span>
  </div>
</div>'
WHERE id = '22222222-2222-2222-2222-222222225003';

-- N4: the requestor (Level 0 done).
INSERT INTO notification_templates (id, name, title, message, notification_category_id, color_code, created_at, created_by)
SELECT '22222222-2222-2222-2222-222222225004', 'phantom_iac_wo_approved_level_2', 'Work Order Approved at Level 2', N'',
       (SELECT TOP 1 id FROM notification_categories WHERE name = 'Approval'),
       'info',
       GETDATE(), (SELECT TOP 1 id FROM users WHERE deleted_at IS NULL ORDER BY created_at)
WHERE NOT EXISTS (SELECT 1 FROM notification_templates WHERE id = '22222222-2222-2222-2222-222222225004');

UPDATE notification_templates
SET name = 'phantom_iac_wo_approved_level_2', title = 'Work Order Approved at Level 2', color_code = 'info', updated_at = GETDATE(),
    message = N'<div style="width: 100%">
  <div style="display: flex; flex-direction: column; gap: 4px">
    <span style="color: #62748e">
      Work Order <span style="color: #ff6900">{{wo_number}}</span> was approved by your department and sent to the target department.
    </span>

    <span style="color: #ff6900; font-weight: bold">
      Go to Work Order &rarr;
    </span>
  </div>
</div>'
WHERE id = '22222222-2222-2222-2222-222222225004';

-- N5: the Manager who reviews the change (+ the requestor at Level 0).
INSERT INTO notification_templates (id, name, title, message, notification_category_id, color_code, created_at, created_by)
SELECT '22222222-2222-2222-2222-222222225005', 'phantom_iac_wo_modified', 'Work Order Modified', N'',
       (SELECT TOP 1 id FROM notification_categories WHERE name = 'Approval'),
       'warning',
       GETDATE(), (SELECT TOP 1 id FROM users WHERE deleted_at IS NULL ORDER BY created_at)
WHERE NOT EXISTS (SELECT 1 FROM notification_templates WHERE id = '22222222-2222-2222-2222-222222225005');

UPDATE notification_templates
SET name = 'phantom_iac_wo_modified', title = 'Work Order Modified', color_code = 'warning', updated_at = GETDATE(),
    message = N'<div style="width: 100%">
  <div style="display: flex; flex-direction: column; gap: 4px">
    <span style="color: #62748e">
      Work Order <span style="color: #ff6900">{{wo_number}}</span> was modified by {{actor_name}} ({{department}}). Please review the changes.
    </span>

    <span style="color: #ff6900; font-weight: bold">
      Go to Work Order &rarr;
    </span>
  </div>
</div>'
WHERE id = '22222222-2222-2222-2222-222222225005';

-- N9: the requestor Manager (a change from the target / assigned department).
INSERT INTO notification_templates (id, name, title, message, notification_category_id, color_code, created_at, created_by)
SELECT '22222222-2222-2222-2222-222222225006', 'phantom_iac_wo_modification_verification', 'Modification Verification', N'',
       (SELECT TOP 1 id FROM notification_categories WHERE name = 'Request'),
       'warning',
       GETDATE(), (SELECT TOP 1 id FROM users WHERE deleted_at IS NULL ORDER BY created_at)
WHERE NOT EXISTS (SELECT 1 FROM notification_templates WHERE id = '22222222-2222-2222-2222-222222225006');

UPDATE notification_templates
SET name = 'phantom_iac_wo_modification_verification', title = 'Modification Verification', color_code = 'warning', updated_at = GETDATE(),
    message = N'<div style="width: 100%">
  <div style="display: flex; flex-direction: column; gap: 4px">
    <span style="color: #62748e">
      The changes to Work Order <span style="color: #ff6900">{{wo_number}}</span> proposed by {{department}} need your verification.
    </span>

    <span style="color: #ff6900; font-weight: bold">
      Go to Work Order &rarr;
    </span>
  </div>
</div>'
WHERE id = '22222222-2222-2222-2222-222222225006';

-- N10: the requestor (+ the Level users).
INSERT INTO notification_templates (id, name, title, message, notification_category_id, color_code, created_at, created_by)
SELECT '22222222-2222-2222-2222-222222225007', 'phantom_iac_wo_modification_approved', 'Modification Approved', N'',
       (SELECT TOP 1 id FROM notification_categories WHERE name = 'Approval'),
       'positive',
       GETDATE(), (SELECT TOP 1 id FROM users WHERE deleted_at IS NULL ORDER BY created_at)
WHERE NOT EXISTS (SELECT 1 FROM notification_templates WHERE id = '22222222-2222-2222-2222-222222225007');

UPDATE notification_templates
SET name = 'phantom_iac_wo_modification_approved', title = 'Modification Approved', color_code = 'positive', updated_at = GETDATE(),
    message = N'<div style="width: 100%">
  <div style="display: flex; flex-direction: column; gap: 4px">
    <span style="color: #62748e">
      The changes to Work Order <span style="color: #00a63e">{{wo_number}}</span> were approved.
    </span>

    <span style="color: #ff6900; font-weight: bold">
      Go to Work Order &rarr;
    </span>
  </div>
</div>'
WHERE id = '22222222-2222-2222-2222-222222225007';

-- New: the proposer (back to the Senior) and the requestor.
INSERT INTO notification_templates (id, name, title, message, notification_category_id, color_code, created_at, created_by)
SELECT '22222222-2222-2222-2222-222222225008', 'phantom_iac_wo_modification_rejected', 'Modification Rejected', N'',
       (SELECT TOP 1 id FROM notification_categories WHERE name = 'Approval'),
       'danger',
       GETDATE(), (SELECT TOP 1 id FROM users WHERE deleted_at IS NULL ORDER BY created_at)
WHERE NOT EXISTS (SELECT 1 FROM notification_templates WHERE id = '22222222-2222-2222-2222-222222225008');

UPDATE notification_templates
SET name = 'phantom_iac_wo_modification_rejected', title = 'Modification Rejected', color_code = 'danger', updated_at = GETDATE(),
    message = N'<div style="width: 100%">
  <div style="display: flex; flex-direction: column; gap: 4px">
    <span style="color: #62748e">
      The changes to Work Order <span style="color: #e7000b">{{wo_number}}</span> were rejected by {{actor_name}}. {{remarks}}
    </span>

    <span style="color: #ff6900; font-weight: bold">
      Go to Work Order &rarr;
    </span>
  </div>
</div>'
WHERE id = '22222222-2222-2222-2222-222222225008';

-- N11: the users of the current reject route level.
INSERT INTO notification_templates (id, name, title, message, notification_category_id, color_code, created_at, created_by)
SELECT '22222222-2222-2222-2222-222222225009', 'phantom_iac_wo_rejection_approval', 'Rejection Approval', N'',
       (SELECT TOP 1 id FROM notification_categories WHERE name = 'Request'),
       'danger',
       GETDATE(), (SELECT TOP 1 id FROM users WHERE deleted_at IS NULL ORDER BY created_at)
WHERE NOT EXISTS (SELECT 1 FROM notification_templates WHERE id = '22222222-2222-2222-2222-222222225009');

UPDATE notification_templates
SET name = 'phantom_iac_wo_rejection_approval', title = 'Rejection Approval', color_code = 'danger', updated_at = GETDATE(),
    message = N'<div style="width: 100%">
  <div style="display: flex; flex-direction: column; gap: 4px">
    <span style="color: #62748e">
      A rejection of Work Order <span style="color: #ff6900">{{wo_number}}</span> needs your decision. Reason: {{remarks}}
    </span>

    <span style="color: #ff6900; font-weight: bold">
      Go to Work Order &rarr;
    </span>
  </div>
</div>'
WHERE id = '22222222-2222-2222-2222-222222225009';

-- New: the Manager did not accept the rejection (Approve in rejection_review, TD41 / TD42); the layer that asked, and the requestor.
INSERT INTO notification_templates (id, name, title, message, notification_category_id, color_code, created_at, created_by)
SELECT '22222222-2222-2222-2222-222222225010', 'phantom_iac_wo_rejection_cancelled', 'Rejection Cancelled', N'',
       (SELECT TOP 1 id FROM notification_categories WHERE name = 'Approval'),
       'info',
       GETDATE(), (SELECT TOP 1 id FROM users WHERE deleted_at IS NULL ORDER BY created_at)
WHERE NOT EXISTS (SELECT 1 FROM notification_templates WHERE id = '22222222-2222-2222-2222-222222225010');

UPDATE notification_templates
SET name = 'phantom_iac_wo_rejection_cancelled', title = 'Rejection Not Accepted', color_code = 'info', updated_at = GETDATE(),
    message = N'<div style="width: 100%">
  <div style="display: flex; flex-direction: column; gap: 4px">
    <span style="color: #62748e">
      {{actor_name}} did not accept the rejection of Work Order <span style="color: #ff6900">{{wo_number}}</span>. It waits for your approval again.
    </span>

    <span style="color: #ff6900; font-weight: bold">
      Go to Work Order &rarr;
    </span>
  </div>
</div>'
WHERE id = '22222222-2222-2222-2222-222222225010';

-- N6 / N12: the requestor and every approver of the WO.
INSERT INTO notification_templates (id, name, title, message, notification_category_id, color_code, created_at, created_by)
SELECT '22222222-2222-2222-2222-222222225011', 'phantom_iac_wo_rejected', 'Work Order Rejected', N'',
       (SELECT TOP 1 id FROM notification_categories WHERE name = 'Approval'),
       'danger',
       GETDATE(), (SELECT TOP 1 id FROM users WHERE deleted_at IS NULL ORDER BY created_at)
WHERE NOT EXISTS (SELECT 1 FROM notification_templates WHERE id = '22222222-2222-2222-2222-222222225011');

UPDATE notification_templates
SET name = 'phantom_iac_wo_rejected', title = 'Work Order Rejected', color_code = 'danger', updated_at = GETDATE(),
    message = N'<div style="width: 100%">
  <div style="display: flex; flex-direction: column; gap: 4px">
    <span style="color: #62748e">
      Work Order <span style="color: #e7000b">{{wo_number}}</span> ({{title}}) was rejected. {{remarks}}
    </span>

    <span style="color: #ff6900; font-weight: bold">
      Go to Work Order &rarr;
    </span>
  </div>
</div>'
WHERE id = '22222222-2222-2222-2222-222222225011';

-- N8: the requestor.
INSERT INTO notification_templates (id, name, title, message, notification_category_id, color_code, created_at, created_by)
SELECT '22222222-2222-2222-2222-222222225012', 'phantom_iac_wo_approved_target', 'Work Order Approved by Target Department', N'',
       (SELECT TOP 1 id FROM notification_categories WHERE name = 'Approval'),
       'positive',
       GETDATE(), (SELECT TOP 1 id FROM users WHERE deleted_at IS NULL ORDER BY created_at)
WHERE NOT EXISTS (SELECT 1 FROM notification_templates WHERE id = '22222222-2222-2222-2222-222222225012');

UPDATE notification_templates
SET name = 'phantom_iac_wo_approved_target', title = 'Work Order Approved by Target Department', color_code = 'positive', updated_at = GETDATE(),
    message = N'<div style="width: 100%">
  <div style="display: flex; flex-direction: column; gap: 4px">
    <span style="color: #62748e">
      Work Order <span style="color: #00a63e">{{wo_number}}</span> was approved by {{department}}.
    </span>

    <span style="color: #ff6900; font-weight: bold">
      Go to Work Order &rarr;
    </span>
  </div>
</div>'
WHERE id = '22222222-2222-2222-2222-222222225012';

-- N13: the assigned department users with permission 278 (Set Approval Flow; no flow yet, TD44) and the transfer PICs.
INSERT INTO notification_templates (id, name, title, message, notification_category_id, color_code, created_at, created_by)
SELECT '22222222-2222-2222-2222-222222225013', 'phantom_iac_wo_transferred_in', 'Transferred Work Order', N'',
       (SELECT TOP 1 id FROM notification_categories WHERE name = 'Request'),
       'info',
       GETDATE(), (SELECT TOP 1 id FROM users WHERE deleted_at IS NULL ORDER BY created_at)
WHERE NOT EXISTS (SELECT 1 FROM notification_templates WHERE id = '22222222-2222-2222-2222-222222225013');

UPDATE notification_templates
SET name = 'phantom_iac_wo_transferred_in', title = 'Transferred Work Order', color_code = 'info', updated_at = GETDATE(),
    message = N'<div style="width: 100%">
  <div style="display: flex; flex-direction: column; gap: 4px">
    <span style="color: #62748e">
      Work Order <span style="color: #ff6900">{{wo_number}}</span> ({{title}}) was transferred to your department by {{department}}. Please set its approval flow.
    </span>

    <span style="color: #ff6900; font-weight: bold">
      Go to Work Order &rarr;
    </span>
  </div>
</div>'
WHERE id = '22222222-2222-2222-2222-222222225013';

-- N14: the requestor.
INSERT INTO notification_templates (id, name, title, message, notification_category_id, color_code, created_at, created_by)
SELECT '22222222-2222-2222-2222-222222225014', 'phantom_iac_wo_transferred', 'Work Order Transferred', N'',
       (SELECT TOP 1 id FROM notification_categories WHERE name = 'Approval'),
       'info',
       GETDATE(), (SELECT TOP 1 id FROM users WHERE deleted_at IS NULL ORDER BY created_at)
WHERE NOT EXISTS (SELECT 1 FROM notification_templates WHERE id = '22222222-2222-2222-2222-222222225014');

UPDATE notification_templates
SET name = 'phantom_iac_wo_transferred', title = 'Work Order Transferred', color_code = 'info', updated_at = GETDATE(),
    message = N'<div style="width: 100%">
  <div style="display: flex; flex-direction: column; gap: 4px">
    <span style="color: #62748e">
      Work Order <span style="color: #ff6900">{{wo_number}}</span> was transferred by {{department}}. {{remarks}}
    </span>

    <span style="color: #ff6900; font-weight: bold">
      Go to Work Order &rarr;
    </span>
  </div>
</div>'
WHERE id = '22222222-2222-2222-2222-222222225014';

-- N15: the disposition PICs and the requestor.
INSERT INTO notification_templates (id, name, title, message, notification_category_id, color_code, created_at, created_by)
SELECT '22222222-2222-2222-2222-222222225015', 'phantom_iac_wo_disposition_created', 'Disposition Created', N'',
       (SELECT TOP 1 id FROM notification_categories WHERE name = 'Approval'),
       'info',
       GETDATE(), (SELECT TOP 1 id FROM users WHERE deleted_at IS NULL ORDER BY created_at)
WHERE NOT EXISTS (SELECT 1 FROM notification_templates WHERE id = '22222222-2222-2222-2222-222222225015');

UPDATE notification_templates
SET name = 'phantom_iac_wo_disposition_created', title = 'Disposition Created', color_code = 'info', updated_at = GETDATE(),
    message = N'<div style="width: 100%">
  <div style="display: flex; flex-direction: column; gap: 4px">
    <span style="color: #62748e">
      A disposition was created for Work Order <span style="color: #ff6900">{{wo_number}}</span> ({{title}}). Please prepare the project.
    </span>

    <span style="color: #ff6900; font-weight: bold">
      Go to Work Order &rarr;
    </span>
  </div>
</div>'
WHERE id = '22222222-2222-2222-2222-222222225015';

-- N18: the PICs and the creator of a project made from the WO (an approver returned the project for revise).
-- Extra placeholder: {{project_no}}.
INSERT INTO notification_templates (id, name, title, message, notification_category_id, color_code, created_at, created_by)
SELECT '22222222-2222-2222-2222-222222225016', 'phantom_iac_wo_project_returned', 'Project Returned', N'',
       (SELECT TOP 1 id FROM notification_categories WHERE name = 'Approval'),
       'warning',
       GETDATE(), (SELECT TOP 1 id FROM users WHERE deleted_at IS NULL ORDER BY created_at)
WHERE NOT EXISTS (SELECT 1 FROM notification_templates WHERE id = '22222222-2222-2222-2222-222222225016');

UPDATE notification_templates
SET name = 'phantom_iac_wo_project_returned', title = 'Project Returned', color_code = 'warning', updated_at = GETDATE(),
    message = N'<div style="width: 100%">
  <div style="display: flex; flex-direction: column; gap: 4px">
    <span style="color: #62748e">
      Project <span style="color: #ff6900">{{project_no}}</span> of Work Order <span style="color: #ff6900">{{wo_number}}</span> ({{title}}) was returned by {{actor_name}} for revision. Reason: {{remarks}}
    </span>

    <span style="color: #ff6900; font-weight: bold">
      Go to Work Order &rarr;
    </span>
  </div>
</div>'
WHERE id = '22222222-2222-2222-2222-222222225016';

-- N19: the requestor and the Senior Officer (Layer 1 of Level 0); every live project of the WO is finished.
INSERT INTO notification_templates (id, name, title, message, notification_category_id, color_code, created_at, created_by)
SELECT '22222222-2222-2222-2222-222222225017', 'phantom_iac_wo_completed', 'Work Order Completed', N'',
       (SELECT TOP 1 id FROM notification_categories WHERE name = 'Approval'),
       'positive',
       GETDATE(), (SELECT TOP 1 id FROM users WHERE deleted_at IS NULL ORDER BY created_at)
WHERE NOT EXISTS (SELECT 1 FROM notification_templates WHERE id = '22222222-2222-2222-2222-222222225017');

UPDATE notification_templates
SET name = 'phantom_iac_wo_completed', title = 'Work Order Completed', color_code = 'positive', updated_at = GETDATE(),
    message = N'<div style="width: 100%">
  <div style="display: flex; flex-direction: column; gap: 4px">
    <span style="color: #62748e">
      Work Order <span style="color: #ff6900">{{wo_number}}</span> ({{title}}) is completed. All its projects are finished.
    </span>

    <span style="color: #ff6900; font-weight: bold">
      Go to Work Order &rarr;
    </span>
  </div>
</div>'
WHERE id = '22222222-2222-2222-2222-222222225017';

-- New (TD45): the requestor, when the Level 0 Manager rejects; the WO is returned (rejected, edit / submit, same number).
INSERT INTO notification_templates (id, name, title, message, notification_category_id, color_code, created_at, created_by)
SELECT '22222222-2222-2222-2222-222222225018', 'phantom_iac_wo_returned', 'Work Order Returned', N'',
       (SELECT TOP 1 id FROM notification_categories WHERE name = 'Approval'),
       'danger',
       GETDATE(), (SELECT TOP 1 id FROM users WHERE deleted_at IS NULL ORDER BY created_at)
WHERE NOT EXISTS (SELECT 1 FROM notification_templates WHERE id = '22222222-2222-2222-2222-222222225018');

UPDATE notification_templates
SET name = 'phantom_iac_wo_returned', title = 'Work Order Returned', color_code = 'danger', updated_at = GETDATE(),
    message = N'<div style="width: 100%">
  <div style="display: flex; flex-direction: column; gap: 4px">
    <span style="color: #62748e">
      Work Order <span style="color: #ff6900">{{wo_number}}</span> ({{title}}) was rejected by {{actor_name}} and returned to you for revision. Reason: {{remarks}}
    </span>

    <span style="color: #ff6900; font-weight: bold">
      Go to Work Order &rarr;
    </span>
  </div>
</div>'
WHERE id = '22222222-2222-2222-2222-222222225018';
```

## Step 9: verify

```sql
-- 4 rows expected
SELECT MigrationId FROM __EFMigrationsHistory
WHERE MigrationId IN (N'20261102150929_AddActionPlanApproval', N'20261109080000_AddWorkOrderSequences',
                      N'20261123141311_AddWorkOrders', N'20261125215951_AddWorkOrderRowVersion');

-- 6 tables expected: work_orders, work_order_approvers, work_order_pics, work_order_histories, work_order_attachments, work_order_sequences
SELECT name FROM sys.tables WHERE name LIKE 'work_order%' ORDER BY name;

-- projects.work_order_id and work_orders.row_version exist
SELECT OBJECT_NAME(object_id) AS table_name, name FROM sys.columns
WHERE (object_id = OBJECT_ID('projects') AND name = 'work_order_id')
   OR (object_id = OBJECT_ID('work_orders') AND name = 'row_version');

-- 2 groups and 6 permissions expected
SELECT id, name FROM permission_groups WHERE id IN (31, 32);
SELECT id, permission_group_id, name FROM permissions WHERE id IN (273, 274, 275, 277, 278, 279) AND deleted_at IS NULL ORDER BY id;

-- Work Order config rows
SELECT name, detail FROM custom_configurations WHERE name LIKE 'work_order%' AND deleted_at IS NULL ORDER BY name;
```

## Not in this file

- **Retina (Oracle):** SYSROLEs and ACL seqs 273–279 for users. These are the R3 team scripts in `docs/PHI-2119-sysrole-department-picker/prod/` (`10-r3tina-wo-roles.sql`, `17-r3tina-sysroles-data-config.sql`) and `src-be/DataAccess/Database/retina_work_order_roles.oracle.sql`.
- **The other migrations and seeds of the release** (Production Accounting, LPO, Action Plan and others): see `README.md` in this folder.
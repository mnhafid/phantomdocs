-- 22 Phantom DB (SQL Server): rename the department row in organizations from "Project" to "Projects",
-- so the picker can show "Projects" under its division. Only the name changes: code (PROJECT), path and parent stay.
-- AFTER this script, run script 21 again: it sets the keys PROJECT and PROJECTS of users.department_display_name
-- to the new organizations name ("Projects").
-- No temp table, no transaction. Safe to run again (0 rows changed the second time).
SET NOCOUNT ON;
-- A. Preview (read only): expect 1 row named Project with a division. A row already named Projects = nothing to do.
SELECT o.id, o.name, o.code, d.code AS division
FROM organizations o LEFT JOIN organizations d ON d.id = o.parent_id
WHERE o.type = 'department' AND o.deleted_at IS NULL AND o.name IN (N'Project', N'Projects');
-- 1. Rename. Skipped when a department named Projects already exists.
UPDATE organizations
SET name = N'Projects', updated_at = SYSDATETIME()
WHERE type = 'department' AND deleted_at IS NULL AND name = N'Project'
  AND NOT EXISTS (SELECT 1 FROM organizations x WHERE x.type = 'department' AND x.deleted_at IS NULL
                  AND x.name COLLATE Latin1_General_BIN2 = N'Projects');
-- 2. Check (read only): expect 1 row, name Projects.
SELECT o.id, o.name, o.code, d.code AS division
FROM organizations o LEFT JOIN organizations d ON d.id = o.parent_id
WHERE o.type = 'department' AND o.deleted_at IS NULL AND o.name IN (N'Project', N'Projects');

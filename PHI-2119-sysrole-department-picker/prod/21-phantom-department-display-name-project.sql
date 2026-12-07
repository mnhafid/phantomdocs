-- 21 Phantom DB (SQL Server): data fix for "Projects" / "Project" shown under division OTHER in /users/me/department/options.
-- Cause: custom configuration users.department_display_name gives a display name that is not the name of the department
-- row in organizations ("Project" on one database, "Projects" on another), so the division is not found.
-- Fix: BOTH keys PROJECT and PROJECTS are set to the name that organizations uses on THIS database (read from the table,
-- not written in this script). Every other key of the configuration is kept as it is.
-- Needs: one department row named Project or Projects whose parent is a division (see preview A; if missing, run script 18).
-- No temp table, no transaction. Safe to run again. Needs SQL Server 2016 or later (OPENJSON).
SET NOCOUNT ON;
-- A. Preview (read only): the department row in organizations. Expect exactly 1 row with a division.
--    0 rows, or 2 rows = the update below changes nothing.
SELECT o.name, o.code, d.code AS division
FROM organizations o JOIN organizations d ON d.id = o.parent_id AND d.type = 'division' AND d.deleted_at IS NULL
WHERE o.type = 'department' AND o.deleted_at IS NULL AND o.name IN (N'Project', N'Projects');
-- B. Preview (read only): the configuration now and after. Check detail_after before you run the update.
SELECT c.id, c.updated_at, c.detail AS detail_now,
       (SELECT x.[key], x.[value], x.note FROM (
            SELECT 0 AS ord, 0 AS pos, k.[key], n.name AS [value], N'' AS note
            FROM (VALUES (N'PROJECT'), (N'PROJECTS')) AS k([key])
            CROSS JOIN (SELECT o.name FROM organizations o JOIN organizations d ON d.id = o.parent_id AND d.type = 'division' AND d.deleted_at IS NULL
        WHERE o.type = 'department' AND o.deleted_at IS NULL AND o.name IN (N'Project', N'Projects')) n
            UNION ALL
            SELECT 1, CAST(j.[key] AS int), COALESCE(e.k1, e.k2), COALESCE(e.v1, e.v2, N''), COALESCE(e.n1, e.n2, N'')
            FROM OPENJSON(CAST(c.detail AS nvarchar(max))) j
            CROSS APPLY OPENJSON(j.[value]) WITH (k1 nvarchar(400) '$.key', k2 nvarchar(400) '$.Key', v1 nvarchar(400) '$.value', v2 nvarchar(400) '$.Value', n1 nvarchar(400) '$.note', n2 nvarchar(400) '$.Note') e
            WHERE UPPER(LTRIM(RTRIM(COALESCE(e.k1, e.k2, N'')))) NOT IN (N'PROJECT', N'PROJECTS')
        ) x ORDER BY x.ord, x.pos, x.[key] FOR JSON PATH) AS detail_after
FROM custom_configurations c
WHERE c.name = 'users.department_display_name' AND c.deleted_at IS NULL
  AND ISJSON(CAST(c.detail AS nvarchar(max))) = 1 AND LEFT(LTRIM(CAST(c.detail AS nvarchar(max))), 1) = '['
  AND (SELECT COUNT(*) FROM (SELECT o.name FROM organizations o JOIN organizations d ON d.id = o.parent_id AND d.type = 'division' AND d.deleted_at IS NULL
        WHERE o.type = 'department' AND o.deleted_at IS NULL AND o.name IN (N'Project', N'Projects')) n) = 1;
-- 1. Update.
UPDATE c
SET detail = (SELECT x.[key], x.[value], x.note FROM (
            SELECT 0 AS ord, 0 AS pos, k.[key], n.name AS [value], N'' AS note
            FROM (VALUES (N'PROJECT'), (N'PROJECTS')) AS k([key])
            CROSS JOIN (SELECT o.name FROM organizations o JOIN organizations d ON d.id = o.parent_id AND d.type = 'division' AND d.deleted_at IS NULL
        WHERE o.type = 'department' AND o.deleted_at IS NULL AND o.name IN (N'Project', N'Projects')) n
            UNION ALL
            SELECT 1, CAST(j.[key] AS int), COALESCE(e.k1, e.k2), COALESCE(e.v1, e.v2, N''), COALESCE(e.n1, e.n2, N'')
            FROM OPENJSON(CAST(c.detail AS nvarchar(max))) j
            CROSS APPLY OPENJSON(j.[value]) WITH (k1 nvarchar(400) '$.key', k2 nvarchar(400) '$.Key', v1 nvarchar(400) '$.value', v2 nvarchar(400) '$.Value', n1 nvarchar(400) '$.note', n2 nvarchar(400) '$.Note') e
            WHERE UPPER(LTRIM(RTRIM(COALESCE(e.k1, e.k2, N'')))) NOT IN (N'PROJECT', N'PROJECTS')
        ) x ORDER BY x.ord, x.pos, x.[key] FOR JSON PATH),
    updated_at = SYSDATETIME()
FROM custom_configurations c
WHERE c.name = 'users.department_display_name' AND c.deleted_at IS NULL
  AND ISJSON(CAST(c.detail AS nvarchar(max))) = 1 AND LEFT(LTRIM(CAST(c.detail AS nvarchar(max))), 1) = '['
  AND (SELECT COUNT(*) FROM (SELECT o.name FROM organizations o JOIN organizations d ON d.id = o.parent_id AND d.type = 'division' AND d.deleted_at IS NULL
        WHERE o.type = 'department' AND o.deleted_at IS NULL AND o.name IN (N'Project', N'Projects')) n) = 1;
-- 2. Check (read only): PROJECT and PROJECTS must both show the organizations name.
SELECT c.id, e.[key], e.[value], n.name AS organizations_name
FROM custom_configurations c
CROSS APPLY OPENJSON(CAST(c.detail AS nvarchar(max))) WITH ([key] nvarchar(400) '$.key', [value] nvarchar(400) '$.value') e
OUTER APPLY (SELECT o.name FROM organizations o JOIN organizations d ON d.id = o.parent_id AND d.type = 'division' AND d.deleted_at IS NULL
        WHERE o.type = 'department' AND o.deleted_at IS NULL AND o.name IN (N'Project', N'Projects')) n
WHERE c.name = 'users.department_display_name' AND c.deleted_at IS NULL AND e.[key] IN (N'PROJECT', N'PROJECTS');

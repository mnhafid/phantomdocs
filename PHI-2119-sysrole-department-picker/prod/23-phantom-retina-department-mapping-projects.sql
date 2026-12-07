-- 23 Phantom DB (SQL Server): Retina SUBFUNGSI "Projects" (or "Project") must become the department name that
-- organizations uses on THIS database (on production: "Projects"), not "Project".
-- The login reads custom configuration organization.retina_department_mapping (key = SUBFUNGSI, value = department).
-- This script sets the keys Project and Projects, and every other key whose value is Project / Projects,
-- to the organizations name. Every other entry is kept as it is.
-- Run AFTER script 22 (rename of the organizations row) and with script 21.
-- No temp table, no transaction. Safe to run again. Needs SQL Server 2016 or later (OPENJSON).
SET NOCOUNT ON;
-- A. Preview (read only): the department row in organizations. Expect exactly 1 row; its name is the target value.
SELECT o.name, o.code, d.code AS division
FROM organizations o JOIN organizations d ON d.id = o.parent_id AND d.type = 'division' AND d.deleted_at IS NULL
WHERE o.type = 'department' AND o.deleted_at IS NULL AND o.name IN (N'Project', N'Projects');
-- B. Preview (read only): the configuration now and after. Check detail_after before you run the update.
SELECT c.id, c.updated_at, c.detail AS detail_now,
       (SELECT x.[key], x.[value], x.note FROM (
            SELECT 0 AS ord, 0 AS pos, k.[key], n.name AS [value], N'' AS note
            FROM (VALUES (N'Project'), (N'Projects')) AS k([key])
            CROSS JOIN (SELECT o.name FROM organizations o JOIN organizations d ON d.id = o.parent_id AND d.type = 'division' AND d.deleted_at IS NULL
        WHERE o.type = 'department' AND o.deleted_at IS NULL AND o.name IN (N'Project', N'Projects')) n
            UNION ALL
            SELECT 1, CAST(j.[key] AS int), COALESCE(e.k1, e.k2),
                   CASE WHEN LTRIM(RTRIM(COALESCE(e.v1, e.v2, N''))) IN (N'Project', N'Projects') THEN (SELECT n.name FROM (SELECT o.name FROM organizations o JOIN organizations d ON d.id = o.parent_id AND d.type = 'division' AND d.deleted_at IS NULL
        WHERE o.type = 'department' AND o.deleted_at IS NULL AND o.name IN (N'Project', N'Projects')) n)
                        ELSE COALESCE(e.v1, e.v2, N'') END,
                   COALESCE(e.n1, e.n2, N'')
            FROM OPENJSON(CAST(c.detail AS nvarchar(max))) j
            CROSS APPLY OPENJSON(j.[value]) WITH (k1 nvarchar(400) '$.key', k2 nvarchar(400) '$.Key', v1 nvarchar(400) '$.value', v2 nvarchar(400) '$.Value', n1 nvarchar(400) '$.note', n2 nvarchar(400) '$.Note') e
            WHERE UPPER(LTRIM(RTRIM(COALESCE(e.k1, e.k2, N'')))) NOT IN (N'PROJECT', N'PROJECTS')
        ) x ORDER BY x.ord, x.pos, x.[key] FOR JSON PATH) AS detail_after
FROM custom_configurations c
WHERE c.name = 'organization.retina_department_mapping' AND c.deleted_at IS NULL
  AND ISJSON(CAST(c.detail AS nvarchar(max))) = 1 AND LEFT(LTRIM(CAST(c.detail AS nvarchar(max))), 1) = '['
  AND (SELECT COUNT(*) FROM (SELECT o.name FROM organizations o JOIN organizations d ON d.id = o.parent_id AND d.type = 'division' AND d.deleted_at IS NULL
        WHERE o.type = 'department' AND o.deleted_at IS NULL AND o.name IN (N'Project', N'Projects')) n) = 1;
-- 1. Update.
UPDATE c
SET detail = (SELECT x.[key], x.[value], x.note FROM (
            SELECT 0 AS ord, 0 AS pos, k.[key], n.name AS [value], N'' AS note
            FROM (VALUES (N'Project'), (N'Projects')) AS k([key])
            CROSS JOIN (SELECT o.name FROM organizations o JOIN organizations d ON d.id = o.parent_id AND d.type = 'division' AND d.deleted_at IS NULL
        WHERE o.type = 'department' AND o.deleted_at IS NULL AND o.name IN (N'Project', N'Projects')) n
            UNION ALL
            SELECT 1, CAST(j.[key] AS int), COALESCE(e.k1, e.k2),
                   CASE WHEN LTRIM(RTRIM(COALESCE(e.v1, e.v2, N''))) IN (N'Project', N'Projects') THEN (SELECT n.name FROM (SELECT o.name FROM organizations o JOIN organizations d ON d.id = o.parent_id AND d.type = 'division' AND d.deleted_at IS NULL
        WHERE o.type = 'department' AND o.deleted_at IS NULL AND o.name IN (N'Project', N'Projects')) n)
                        ELSE COALESCE(e.v1, e.v2, N'') END,
                   COALESCE(e.n1, e.n2, N'')
            FROM OPENJSON(CAST(c.detail AS nvarchar(max))) j
            CROSS APPLY OPENJSON(j.[value]) WITH (k1 nvarchar(400) '$.key', k2 nvarchar(400) '$.Key', v1 nvarchar(400) '$.value', v2 nvarchar(400) '$.Value', n1 nvarchar(400) '$.note', n2 nvarchar(400) '$.Note') e
            WHERE UPPER(LTRIM(RTRIM(COALESCE(e.k1, e.k2, N'')))) NOT IN (N'PROJECT', N'PROJECTS')
        ) x ORDER BY x.ord, x.pos, x.[key] FOR JSON PATH),
    updated_at = SYSDATETIME()
FROM custom_configurations c
WHERE c.name = 'organization.retina_department_mapping' AND c.deleted_at IS NULL
  AND ISJSON(CAST(c.detail AS nvarchar(max))) = 1 AND LEFT(LTRIM(CAST(c.detail AS nvarchar(max))), 1) = '['
  AND (SELECT COUNT(*) FROM (SELECT o.name FROM organizations o JOIN organizations d ON d.id = o.parent_id AND d.type = 'division' AND d.deleted_at IS NULL
        WHERE o.type = 'department' AND o.deleted_at IS NULL AND o.name IN (N'Project', N'Projects')) n) = 1;
-- 2. Check (read only): every entry that points at Project / Projects. value must equal organizations_name.
SELECT c.id, e.[key], e.[value], n.name AS organizations_name
FROM custom_configurations c
CROSS APPLY OPENJSON(CAST(c.detail AS nvarchar(max))) WITH ([key] nvarchar(400) '$.key', [value] nvarchar(400) '$.value') e
OUTER APPLY (SELECT o.name FROM organizations o JOIN organizations d ON d.id = o.parent_id AND d.type = 'division' AND d.deleted_at IS NULL
        WHERE o.type = 'department' AND o.deleted_at IS NULL AND o.name IN (N'Project', N'Projects')) n
WHERE c.name = 'organization.retina_department_mapping' AND c.deleted_at IS NULL
  AND (e.[key] IN (N'Project', N'Projects') OR e.[value] IN (N'Project', N'Projects'));
-- 3. Info (read only): users per stored department name. Rows with the old name are fixed at their next login.
SELECT department, COUNT(*) AS users FROM users WHERE deleted_at IS NULL AND department IN (N'Project', N'Projects') GROUP BY department;

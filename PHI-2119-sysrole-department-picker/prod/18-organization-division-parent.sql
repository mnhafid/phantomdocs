-- 18 Phantom DB (SQL Server): INSERT the divisions PNP and SSDP and the five departments into organizations,
-- so that /api/v1/users/me/department/options groups them under PNP / SSDP instead of OTHER.
-- Run by the operator, once. INSERT only: no existing row is changed. Each insert is skipped when the row already exists.
-- Parent chain: company PHE > regional REG3 > zona Z9 > division (PNP, SSDP) > department.
-- The zona is looked up by its code (Z9); if it does not exist, nothing is inserted (check preflight A).
-- created_by / updated_by use the all-zero GUID (system); change it if your audit convention differs.

SET NOCOUNT ON;
SET XACT_ABORT ON;
BEGIN TRAN;

DECLARE @sys uniqueidentifier = '00000000-0000-0000-0000-000000000000';

-- A. Preflight (read only): expect exactly 1 row. If 0 rows, stop: the zona Z9 must exist first.
SELECT id, code, name, path, level, company_id FROM organizations
WHERE type = 'zona' AND code = 'Z9' AND deleted_at IS NULL;

-- B. Divisions PNP and SSDP under zona Z9
INSERT INTO organizations (id, code, name, type, parent_id, company_id, path, level, is_active,
                           created_at, created_by, updated_at, updated_by)
SELECT NEWID(), m.code, m.name, 'division', z.id, z.company_id, z.path + '/' + m.code, z.level + 1, 1,
       SYSDATETIME(), @sys, SYSDATETIME(), @sys
FROM (VALUES ('PNP', 'PnP'), ('SSDP', 'SSDP')) AS m(code, name)
CROSS JOIN (SELECT id, company_id, path, level FROM organizations
            WHERE type = 'zona' AND code = 'Z9' AND deleted_at IS NULL) z
WHERE NOT EXISTS (SELECT 1 FROM organizations x
                  WHERE x.type = 'division' AND x.code = m.code AND x.deleted_at IS NULL);

-- C. Departments under their division (by division code)
INSERT INTO organizations (id, code, name, type, parent_id, company_id, path, level, is_active,
                           created_at, created_by, updated_at, updated_by)
SELECT NEWID(), m.dept_code, m.dept_name, 'department', d.id, d.company_id, d.path + '/' + m.dept_code, d.level + 1, 1,
       SYSDATETIME(), @sys, SYSDATETIME(), @sys
FROM (VALUES
    ('PROJECT', 'Project', 'PNP'),
    ('OSF', 'Operation & Surface Facilities', 'PNP'),
    ('PO', 'Production Operations', 'PNP'),
    ('SDA1', 'Subsurface Development Area 1', 'SSDP'),
    ('SDA2', 'Subsurface Development Area 2', 'SSDP')
) AS m(dept_code, dept_name, division_code)
JOIN organizations d ON d.type = 'division' AND d.code = m.division_code AND d.deleted_at IS NULL
WHERE NOT EXISTS (SELECT 1 FROM organizations x
                  WHERE x.type = 'department' AND x.code = m.dept_code AND x.deleted_at IS NULL);

-- D. Verify (read only): each division and department must show its parent code.
SELECT o.type, o.name, o.code, p.code AS parent_code
FROM organizations o LEFT JOIN organizations p ON p.id = o.parent_id
WHERE o.deleted_at IS NULL
  AND ((o.type = 'division' AND o.code IN ('PNP', 'SSDP'))
    OR (o.type = 'department' AND o.code IN ('PROJECT', 'OSF', 'PO', 'SDA1', 'SDA2')))
ORDER BY o.type, o.code;

COMMIT;

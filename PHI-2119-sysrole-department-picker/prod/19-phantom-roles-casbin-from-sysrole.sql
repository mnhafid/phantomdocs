-- 19 Phantom DB (SQL Server): create the Retina SYSROLEs named "Dept - Action" as Phantom roles and grant their
-- permissions in casbin, so the permission checks that read casbin (for example GET /users/by-permission/{id}) know them.
-- Source: 10-four-type-sysrole-acl.csv and 17-wo-sysrole-acl.csv (25 SYSROLEs, 583 SYSROLE x seq rows).
-- Roles are matched by NAME:
--   * a role that already exists (active, same name) is kept as it is, with its own id. Its id is not changed, because
--     the casbin rows and the user links point at that id. It only receives the casbin rows it does not have yet.
--   * a role that does not exist is created with the SAME id as the dev DB (read on 2026-12-02: 1123 and 1189 to 1212).
-- The roles are inserted first (SET IDENTITY_INSERT inside one EXEC statement, needs ALTER permission on roles),
-- then the casbin rows.
-- Rule: SEQ = Phantom permission id. The casbin row is p, role{roles.id}, {permissions.permission_group_id}, {permissions.id}.
-- No temp table: the lists are written inline as VALUES lists in each statement.
-- A seq that has no row in permissions is skipped (the last query shows them in no_permission).
-- Insert only, and safe to run again. No existing role, p row or g row is changed or deleted.
-- The role insert stops, and inserts no role, when preview C is not empty: a dev id that is needed is used by another
-- role, or two active roles have the same name. It does not pick another id.
-- After roles are created with these ids, new roles on this database get ids above the highest id in the list.
-- This script does NOT link users to the roles (casbin g rows). Login writes those.
-- No transaction: each statement commits on its own. If a statement fails, fix the cause and run the script again.
-- Works in a client that runs the script statement by statement (for example DBeaver) and in sqlcmd:
-- each statement is one block with no blank line inside. Run each statement whole.

SET NOCOUNT ON;

-- A. Preview (read only): roles that will be created, with the dev id. 0 rows = every role exists already.
SELECT s.id AS new_id, s.sysrole AS role_to_create
FROM (VALUES
    (1123, N'Projects - Read'),
    (1189, N'Projects - Modify'),
    (1190, N'Projects - Approval'),
    (1191, N'Operations & Surface Facilities - Read'),
    (1192, N'Operations & Surface Facilities - Modify'),
    (1193, N'Operations & Surface Facilities - Approval'),
    (1194, N'Production Operations - Read'),
    (1195, N'Production Operations - Modify'),
    (1196, N'Production Operations - Approval'),
    (1197, N'Subsurface Development Area 1 - Read'),
    (1198, N'Subsurface Development Area 1 - Modify'),
    (1199, N'Subsurface Development Area 1 - Approval'),
    (1200, N'Subsurface Development Area 2 - Read'),
    (1201, N'Subsurface Development Area 2 - Modify'),
    (1202, N'Subsurface Development Area 2 - Approval'),
    (1203, N'Subsurface Development Area 1 - Approval Action Plan'),
    (1204, N'Subsurface Development Area 2 - Approval Action Plan'),
    (1205, N'Projects - Approval Action Plan'),
    (1206, N'Operations & Surface Facilities - Approval Action Plan'),
    (1207, N'Production Operations - Approval Action Plan'),
    (1208, N'Projects - WO'),
    (1209, N'Operations & Surface Facilities - WO'),
    (1210, N'Production Operations - WO'),
    (1211, N'Subsurface Development Area 1 - WO'),
    (1212, N'Subsurface Development Area 2 - WO')
) AS s(id, sysrole)
WHERE NOT EXISTS (SELECT 1 FROM roles n WHERE n.name = s.sysrole AND n.deleted_at IS NULL)
ORDER BY s.id;

-- B. Preview (read only, information): roles that already exist under another id. They keep that id.
SELECT s.sysrole, r.id AS id_here, s.id AS id_on_dev
FROM (VALUES
    (1123, N'Projects - Read'),
    (1189, N'Projects - Modify'),
    (1190, N'Projects - Approval'),
    (1191, N'Operations & Surface Facilities - Read'),
    (1192, N'Operations & Surface Facilities - Modify'),
    (1193, N'Operations & Surface Facilities - Approval'),
    (1194, N'Production Operations - Read'),
    (1195, N'Production Operations - Modify'),
    (1196, N'Production Operations - Approval'),
    (1197, N'Subsurface Development Area 1 - Read'),
    (1198, N'Subsurface Development Area 1 - Modify'),
    (1199, N'Subsurface Development Area 1 - Approval'),
    (1200, N'Subsurface Development Area 2 - Read'),
    (1201, N'Subsurface Development Area 2 - Modify'),
    (1202, N'Subsurface Development Area 2 - Approval'),
    (1203, N'Subsurface Development Area 1 - Approval Action Plan'),
    (1204, N'Subsurface Development Area 2 - Approval Action Plan'),
    (1205, N'Projects - Approval Action Plan'),
    (1206, N'Operations & Surface Facilities - Approval Action Plan'),
    (1207, N'Production Operations - Approval Action Plan'),
    (1208, N'Projects - WO'),
    (1209, N'Operations & Surface Facilities - WO'),
    (1210, N'Production Operations - WO'),
    (1211, N'Subsurface Development Area 1 - WO'),
    (1212, N'Subsurface Development Area 2 - WO')
) AS s(id, sysrole)
JOIN roles r ON r.name = s.sysrole AND r.deleted_at IS NULL
WHERE r.id <> s.id
ORDER BY s.sysrole;

-- C. Preview (read only): blocking problems. Expect 0 rows. Any row here stops the role insert.
SELECT 'the dev id is used by another role (or a deleted role)' AS problem, s.sysrole, s.id AS dev_id, r.name AS used_by, r.deleted_at
FROM (VALUES
    (1123, N'Projects - Read'),
    (1189, N'Projects - Modify'),
    (1190, N'Projects - Approval'),
    (1191, N'Operations & Surface Facilities - Read'),
    (1192, N'Operations & Surface Facilities - Modify'),
    (1193, N'Operations & Surface Facilities - Approval'),
    (1194, N'Production Operations - Read'),
    (1195, N'Production Operations - Modify'),
    (1196, N'Production Operations - Approval'),
    (1197, N'Subsurface Development Area 1 - Read'),
    (1198, N'Subsurface Development Area 1 - Modify'),
    (1199, N'Subsurface Development Area 1 - Approval'),
    (1200, N'Subsurface Development Area 2 - Read'),
    (1201, N'Subsurface Development Area 2 - Modify'),
    (1202, N'Subsurface Development Area 2 - Approval'),
    (1203, N'Subsurface Development Area 1 - Approval Action Plan'),
    (1204, N'Subsurface Development Area 2 - Approval Action Plan'),
    (1205, N'Projects - Approval Action Plan'),
    (1206, N'Operations & Surface Facilities - Approval Action Plan'),
    (1207, N'Production Operations - Approval Action Plan'),
    (1208, N'Projects - WO'),
    (1209, N'Operations & Surface Facilities - WO'),
    (1210, N'Production Operations - WO'),
    (1211, N'Subsurface Development Area 1 - WO'),
    (1212, N'Subsurface Development Area 2 - WO')
) AS s(id, sysrole)
JOIN roles r ON r.id = s.id
WHERE NOT EXISTS (SELECT 1 FROM roles n WHERE n.name = s.sysrole AND n.deleted_at IS NULL)
UNION ALL
SELECT 'more than one active role has this name', s.sysrole, NULL, NULL, NULL
FROM (VALUES
    (1123, N'Projects - Read'),
    (1189, N'Projects - Modify'),
    (1190, N'Projects - Approval'),
    (1191, N'Operations & Surface Facilities - Read'),
    (1192, N'Operations & Surface Facilities - Modify'),
    (1193, N'Operations & Surface Facilities - Approval'),
    (1194, N'Production Operations - Read'),
    (1195, N'Production Operations - Modify'),
    (1196, N'Production Operations - Approval'),
    (1197, N'Subsurface Development Area 1 - Read'),
    (1198, N'Subsurface Development Area 1 - Modify'),
    (1199, N'Subsurface Development Area 1 - Approval'),
    (1200, N'Subsurface Development Area 2 - Read'),
    (1201, N'Subsurface Development Area 2 - Modify'),
    (1202, N'Subsurface Development Area 2 - Approval'),
    (1203, N'Subsurface Development Area 1 - Approval Action Plan'),
    (1204, N'Subsurface Development Area 2 - Approval Action Plan'),
    (1205, N'Projects - Approval Action Plan'),
    (1206, N'Operations & Surface Facilities - Approval Action Plan'),
    (1207, N'Production Operations - Approval Action Plan'),
    (1208, N'Projects - WO'),
    (1209, N'Operations & Surface Facilities - WO'),
    (1210, N'Production Operations - WO'),
    (1211, N'Subsurface Development Area 1 - WO'),
    (1212, N'Subsurface Development Area 2 - WO')
) AS s(id, sysrole)
JOIN roles r ON r.name = s.sysrole AND r.deleted_at IS NULL
GROUP BY s.sysrole
HAVING COUNT(*) > 1;

-- 1. Roles first. Only a role whose name does not exist is created, with the dev id.
--    This is ONE statement: run it whole, from EXEC to the closing ');
--    Do NOT run the INSERT inside it by itself. SET IDENTITY_INSERT must be active in the same session as the INSERT,
--    or the INSERT fails with error 544 ("IDENTITY_INSERT is set to OFF").
--    The text inside the quotes has no semicolon and no blank line on purpose, so a SQL client cannot split it.
--    Quotes are doubled because the text is inside a string.
EXEC (N'
IF ISNULL(HAS_PERMS_BY_NAME(''roles'', ''OBJECT'', ''ALTER''), 0) = 0
BEGIN
    RAISERROR(''PHI-2119 script 19: this login has no ALTER permission on roles, so SET IDENTITY_INSERT cannot be used. No role was inserted.'', 16, 1)
    RETURN
END
IF EXISTS (
    SELECT 1
    FROM (VALUES
        (1123, N''Projects - Read''),
        (1189, N''Projects - Modify''),
        (1190, N''Projects - Approval''),
        (1191, N''Operations & Surface Facilities - Read''),
        (1192, N''Operations & Surface Facilities - Modify''),
        (1193, N''Operations & Surface Facilities - Approval''),
        (1194, N''Production Operations - Read''),
        (1195, N''Production Operations - Modify''),
        (1196, N''Production Operations - Approval''),
        (1197, N''Subsurface Development Area 1 - Read''),
        (1198, N''Subsurface Development Area 1 - Modify''),
        (1199, N''Subsurface Development Area 1 - Approval''),
        (1200, N''Subsurface Development Area 2 - Read''),
        (1201, N''Subsurface Development Area 2 - Modify''),
        (1202, N''Subsurface Development Area 2 - Approval''),
        (1203, N''Subsurface Development Area 1 - Approval Action Plan''),
        (1204, N''Subsurface Development Area 2 - Approval Action Plan''),
        (1205, N''Projects - Approval Action Plan''),
        (1206, N''Operations & Surface Facilities - Approval Action Plan''),
        (1207, N''Production Operations - Approval Action Plan''),
        (1208, N''Projects - WO''),
        (1209, N''Operations & Surface Facilities - WO''),
        (1210, N''Production Operations - WO''),
        (1211, N''Subsurface Development Area 1 - WO''),
        (1212, N''Subsurface Development Area 2 - WO'')
    ) AS s(id, sysrole)
    JOIN roles r ON r.id = s.id
    WHERE NOT EXISTS (SELECT 1 FROM roles n WHERE n.name = s.sysrole AND n.deleted_at IS NULL)
) OR EXISTS (
    SELECT 1
    FROM (VALUES
        (1123, N''Projects - Read''),
        (1189, N''Projects - Modify''),
        (1190, N''Projects - Approval''),
        (1191, N''Operations & Surface Facilities - Read''),
        (1192, N''Operations & Surface Facilities - Modify''),
        (1193, N''Operations & Surface Facilities - Approval''),
        (1194, N''Production Operations - Read''),
        (1195, N''Production Operations - Modify''),
        (1196, N''Production Operations - Approval''),
        (1197, N''Subsurface Development Area 1 - Read''),
        (1198, N''Subsurface Development Area 1 - Modify''),
        (1199, N''Subsurface Development Area 1 - Approval''),
        (1200, N''Subsurface Development Area 2 - Read''),
        (1201, N''Subsurface Development Area 2 - Modify''),
        (1202, N''Subsurface Development Area 2 - Approval''),
        (1203, N''Subsurface Development Area 1 - Approval Action Plan''),
        (1204, N''Subsurface Development Area 2 - Approval Action Plan''),
        (1205, N''Projects - Approval Action Plan''),
        (1206, N''Operations & Surface Facilities - Approval Action Plan''),
        (1207, N''Production Operations - Approval Action Plan''),
        (1208, N''Projects - WO''),
        (1209, N''Operations & Surface Facilities - WO''),
        (1210, N''Production Operations - WO''),
        (1211, N''Subsurface Development Area 1 - WO''),
        (1212, N''Subsurface Development Area 2 - WO'')
    ) AS s(id, sysrole)
    JOIN roles r ON r.name = s.sysrole AND r.deleted_at IS NULL
    GROUP BY s.sysrole
    HAVING COUNT(*) > 1
)
BEGIN
    RAISERROR(''PHI-2119 script 19: a dev id is used by another role, or a role name is not unique (see preview C). No role was inserted.'', 16, 1)
    RETURN
END
SET IDENTITY_INSERT roles ON
INSERT INTO roles (id, name, description, is_system_role, created_at, updated_at)
SELECT s.id, s.sysrole, N''PHI-2119: Retina SYSROLE (Dept - Action)'', 0, SYSDATETIME(), SYSDATETIME()
FROM (VALUES
    (1123, N''Projects - Read''),
    (1189, N''Projects - Modify''),
    (1190, N''Projects - Approval''),
    (1191, N''Operations & Surface Facilities - Read''),
    (1192, N''Operations & Surface Facilities - Modify''),
    (1193, N''Operations & Surface Facilities - Approval''),
    (1194, N''Production Operations - Read''),
    (1195, N''Production Operations - Modify''),
    (1196, N''Production Operations - Approval''),
    (1197, N''Subsurface Development Area 1 - Read''),
    (1198, N''Subsurface Development Area 1 - Modify''),
    (1199, N''Subsurface Development Area 1 - Approval''),
    (1200, N''Subsurface Development Area 2 - Read''),
    (1201, N''Subsurface Development Area 2 - Modify''),
    (1202, N''Subsurface Development Area 2 - Approval''),
    (1203, N''Subsurface Development Area 1 - Approval Action Plan''),
    (1204, N''Subsurface Development Area 2 - Approval Action Plan''),
    (1205, N''Projects - Approval Action Plan''),
    (1206, N''Operations & Surface Facilities - Approval Action Plan''),
    (1207, N''Production Operations - Approval Action Plan''),
    (1208, N''Projects - WO''),
    (1209, N''Operations & Surface Facilities - WO''),
    (1210, N''Production Operations - WO''),
    (1211, N''Subsurface Development Area 1 - WO''),
    (1212, N''Subsurface Development Area 2 - WO'')
) AS s(id, sysrole)
WHERE NOT EXISTS (SELECT 1 FROM roles n WHERE n.name = s.sysrole AND n.deleted_at IS NULL)
SET IDENTITY_INSERT roles OFF
');

-- 2. Casbin p rows: role -> permission. The role is found by its NAME, so an existing role is used with its own id.
--    The group comes from the permissions table. A row is added only when the role does not have that permission yet.
INSERT INTO casbin_rule (ptype, v0, v1, v2)
SELECT 'p', 'role' + CAST(r.id AS varchar(20)), CAST(p.permission_group_id AS varchar(20)), CAST(p.id AS varchar(20))
FROM (VALUES
    -- 1123  Projects - Read  (35 seqs)
    (1123, 11), (1123, 15), (1123, 19), (1123, 23), (1123, 27), (1123, 32), (1123, 33), (1123, 37), (1123, 41), (1123, 46),
    (1123, 52), (1123, 55), (1123, 68), (1123, 71), (1123, 75), (1123, 79), (1123, 85), (1123, 88), (1123, 92), (1123, 97),
    (1123, 101), (1123, 105), (1123, 109), (1123, 114), (1123, 125), (1123, 128), (1123, 133), (1123, 135), (1123, 137), (1123, 145),
    (1123, 147), (1123, 149), (1123, 151), (1123, 153), (1123, 155),
    -- 1189  Projects - Modify  (125 seqs)
    (1189, 11), (1189, 12), (1189, 13), (1189, 14), (1189, 15), (1189, 16), (1189, 17), (1189, 18), (1189, 19), (1189, 20),
    (1189, 21), (1189, 22), (1189, 23), (1189, 24), (1189, 25), (1189, 26), (1189, 27), (1189, 28), (1189, 29), (1189, 30),
    (1189, 31), (1189, 32), (1189, 33), (1189, 34), (1189, 35), (1189, 36), (1189, 37), (1189, 38), (1189, 39), (1189, 40),
    (1189, 41), (1189, 42), (1189, 43), (1189, 44), (1189, 45), (1189, 46), (1189, 47), (1189, 48), (1189, 49), (1189, 50),
    (1189, 51), (1189, 52), (1189, 53), (1189, 55), (1189, 56), (1189, 57), (1189, 59), (1189, 60), (1189, 61), (1189, 62),
    (1189, 64), (1189, 65), (1189, 66), (1189, 67), (1189, 68), (1189, 69), (1189, 71), (1189, 72), (1189, 73), (1189, 74),
    (1189, 75), (1189, 76), (1189, 77), (1189, 78), (1189, 79), (1189, 80), (1189, 81), (1189, 82), (1189, 83), (1189, 84),
    (1189, 85), (1189, 86), (1189, 87), (1189, 88), (1189, 89), (1189, 90), (1189, 91), (1189, 92), (1189, 93), (1189, 94),
    (1189, 95), (1189, 96), (1189, 97), (1189, 98), (1189, 99), (1189, 100), (1189, 101), (1189, 102), (1189, 103), (1189, 104),
    (1189, 105), (1189, 106), (1189, 107), (1189, 108), (1189, 109), (1189, 110), (1189, 111), (1189, 112), (1189, 113), (1189, 114),
    (1189, 115), (1189, 116), (1189, 124), (1189, 125), (1189, 126), (1189, 127), (1189, 129), (1189, 130), (1189, 131), (1189, 132),
    (1189, 133), (1189, 134), (1189, 135), (1189, 136), (1189, 137), (1189, 145), (1189, 146), (1189, 147), (1189, 148), (1189, 149),
    (1189, 150), (1189, 151), (1189, 152), (1189, 153), (1189, 155),
    -- 1190  Projects - Approval  (38 seqs)
    (1190, 11), (1190, 15), (1190, 19), (1190, 23), (1190, 27), (1190, 32), (1190, 33), (1190, 37), (1190, 41), (1190, 46),
    (1190, 52), (1190, 54), (1190, 55), (1190, 58), (1190, 63), (1190, 68), (1190, 70), (1190, 71), (1190, 75), (1190, 79),
    (1190, 85), (1190, 88), (1190, 92), (1190, 97), (1190, 101), (1190, 105), (1190, 109), (1190, 114), (1190, 125), (1190, 133),
    (1190, 135), (1190, 137), (1190, 145), (1190, 147), (1190, 149), (1190, 151), (1190, 153), (1190, 155),
    -- 1191  Operations & Surface Facilities - Read  (35 seqs)
    (1191, 11), (1191, 15), (1191, 19), (1191, 23), (1191, 27), (1191, 32), (1191, 33), (1191, 37), (1191, 41), (1191, 46),
    (1191, 52), (1191, 55), (1191, 68), (1191, 71), (1191, 75), (1191, 79), (1191, 85), (1191, 88), (1191, 92), (1191, 97),
    (1191, 101), (1191, 105), (1191, 109), (1191, 114), (1191, 125), (1191, 128), (1191, 133), (1191, 135), (1191, 137), (1191, 145),
    (1191, 147), (1191, 149), (1191, 151), (1191, 153), (1191, 155),
    -- 1192  Operations & Surface Facilities - Modify  (125 seqs)
    (1192, 11), (1192, 12), (1192, 13), (1192, 14), (1192, 15), (1192, 16), (1192, 17), (1192, 18), (1192, 19), (1192, 20),
    (1192, 21), (1192, 22), (1192, 23), (1192, 24), (1192, 25), (1192, 26), (1192, 27), (1192, 28), (1192, 29), (1192, 30),
    (1192, 31), (1192, 32), (1192, 33), (1192, 34), (1192, 35), (1192, 36), (1192, 37), (1192, 38), (1192, 39), (1192, 40),
    (1192, 41), (1192, 42), (1192, 43), (1192, 44), (1192, 45), (1192, 46), (1192, 47), (1192, 48), (1192, 49), (1192, 50),
    (1192, 51), (1192, 52), (1192, 53), (1192, 55), (1192, 56), (1192, 57), (1192, 59), (1192, 60), (1192, 61), (1192, 62),
    (1192, 64), (1192, 65), (1192, 66), (1192, 67), (1192, 68), (1192, 69), (1192, 71), (1192, 72), (1192, 73), (1192, 74),
    (1192, 75), (1192, 76), (1192, 77), (1192, 78), (1192, 79), (1192, 80), (1192, 81), (1192, 82), (1192, 83), (1192, 84),
    (1192, 85), (1192, 86), (1192, 87), (1192, 88), (1192, 89), (1192, 90), (1192, 91), (1192, 92), (1192, 93), (1192, 94),
    (1192, 95), (1192, 96), (1192, 97), (1192, 98), (1192, 99), (1192, 100), (1192, 101), (1192, 102), (1192, 103), (1192, 104),
    (1192, 105), (1192, 106), (1192, 107), (1192, 108), (1192, 109), (1192, 110), (1192, 111), (1192, 112), (1192, 113), (1192, 114),
    (1192, 115), (1192, 116), (1192, 124), (1192, 125), (1192, 126), (1192, 127), (1192, 129), (1192, 130), (1192, 131), (1192, 132),
    (1192, 133), (1192, 134), (1192, 135), (1192, 136), (1192, 137), (1192, 145), (1192, 146), (1192, 147), (1192, 148), (1192, 149),
    (1192, 150), (1192, 151), (1192, 152), (1192, 153), (1192, 155),
    -- 1193  Operations & Surface Facilities - Approval  (38 seqs)
    (1193, 11), (1193, 15), (1193, 19), (1193, 23), (1193, 27), (1193, 32), (1193, 33), (1193, 37), (1193, 41), (1193, 46),
    (1193, 52), (1193, 54), (1193, 55), (1193, 58), (1193, 63), (1193, 68), (1193, 70), (1193, 71), (1193, 75), (1193, 79),
    (1193, 85), (1193, 88), (1193, 92), (1193, 97), (1193, 101), (1193, 105), (1193, 109), (1193, 114), (1193, 125), (1193, 133),
    (1193, 135), (1193, 137), (1193, 145), (1193, 147), (1193, 149), (1193, 151), (1193, 153), (1193, 155),
    -- 1194  Production Operations - Read  (18 seqs)
    (1194, 11), (1194, 15), (1194, 19), (1194, 23), (1194, 27), (1194, 32), (1194, 33), (1194, 41), (1194, 68), (1194, 97),
    (1194, 105), (1194, 109), (1194, 125), (1194, 128), (1194, 133), (1194, 137), (1194, 153), (1194, 155),
    -- 1195  Production Operations - Modify  (64 seqs)
    (1195, 11), (1195, 12), (1195, 13), (1195, 14), (1195, 15), (1195, 16), (1195, 17), (1195, 18), (1195, 19), (1195, 20),
    (1195, 21), (1195, 22), (1195, 23), (1195, 24), (1195, 25), (1195, 26), (1195, 27), (1195, 28), (1195, 29), (1195, 30),
    (1195, 31), (1195, 32), (1195, 33), (1195, 34), (1195, 35), (1195, 36), (1195, 41), (1195, 42), (1195, 43), (1195, 44),
    (1195, 57), (1195, 60), (1195, 62), (1195, 64), (1195, 65), (1195, 66), (1195, 67), (1195, 68), (1195, 69), (1195, 87),
    (1195, 96), (1195, 97), (1195, 98), (1195, 99), (1195, 104), (1195, 105), (1195, 106), (1195, 107), (1195, 108), (1195, 109),
    (1195, 110), (1195, 111), (1195, 124), (1195, 125), (1195, 126), (1195, 129), (1195, 130), (1195, 131), (1195, 132), (1195, 133),
    (1195, 134), (1195, 137), (1195, 153), (1195, 155),
    -- 1196  Production Operations - Approval  (21 seqs)
    (1196, 11), (1196, 15), (1196, 19), (1196, 23), (1196, 27), (1196, 32), (1196, 33), (1196, 41), (1196, 58), (1196, 63),
    (1196, 68), (1196, 70), (1196, 97), (1196, 105), (1196, 109), (1196, 125), (1196, 133), (1196, 137), (1196, 153), (1196, 155),
    (1196, 161),
    -- 1197  Subsurface Development Area 1 - Read  (3 seqs)
    (1197, 128), (1197, 137), (1197, 153),
    -- 1198  Subsurface Development Area 1 - Modify  (7 seqs)
    (1198, 129), (1198, 130), (1198, 131), (1198, 137), (1198, 139), (1198, 153), (1198, 156),
    -- 1199  Subsurface Development Area 1 - Approval  (4 seqs)
    (1199, 137), (1199, 153), (1199, 162), (1199, 163),
    -- 1200  Subsurface Development Area 2 - Read  (3 seqs)
    (1200, 128), (1200, 137), (1200, 155),
    -- 1201  Subsurface Development Area 2 - Modify  (7 seqs)
    (1201, 129), (1201, 130), (1201, 131), (1201, 137), (1201, 139), (1201, 154), (1201, 155),
    -- 1202  Subsurface Development Area 2 - Approval  (4 seqs)
    (1202, 137), (1202, 155), (1202, 162), (1202, 163),
    -- 1203  Subsurface Development Area 1 - Approval Action Plan  (5 seqs)
    (1203, 154), (1203, 156), (1203, 161), (1203, 162), (1203, 163),
    -- 1204  Subsurface Development Area 2 - Approval Action Plan  (5 seqs)
    (1204, 154), (1204, 156), (1204, 161), (1204, 162), (1204, 163),
    -- 1205  Projects - Approval Action Plan  (5 seqs)
    (1205, 154), (1205, 156), (1205, 161), (1205, 162), (1205, 163),
    -- 1206  Operations & Surface Facilities - Approval Action Plan  (5 seqs)
    (1206, 154), (1206, 156), (1206, 161), (1206, 162), (1206, 163),
    -- 1207  Production Operations - Approval Action Plan  (6 seqs)
    (1207, 154), (1207, 156), (1207, 160), (1207, 161), (1207, 162), (1207, 163),
    -- 1208  Projects - WO  (6 seqs)
    (1208, 273), (1208, 274), (1208, 275), (1208, 277), (1208, 278), (1208, 279),
    -- 1209  Operations & Surface Facilities - WO  (6 seqs)
    (1209, 273), (1209, 274), (1209, 275), (1209, 277), (1209, 278), (1209, 279),
    -- 1210  Production Operations - WO  (6 seqs)
    (1210, 273), (1210, 274), (1210, 275), (1210, 277), (1210, 278), (1210, 279),
    -- 1211  Subsurface Development Area 1 - WO  (6 seqs)
    (1211, 273), (1211, 274), (1211, 275), (1211, 277), (1211, 278), (1211, 279),
    -- 1212  Subsurface Development Area 2 - WO  (6 seqs)
    (1212, 273), (1212, 274), (1212, 275), (1212, 277), (1212, 278), (1212, 279)
) AS a(role_id, seq)
JOIN (VALUES
    (1123, N'Projects - Read'),
    (1189, N'Projects - Modify'),
    (1190, N'Projects - Approval'),
    (1191, N'Operations & Surface Facilities - Read'),
    (1192, N'Operations & Surface Facilities - Modify'),
    (1193, N'Operations & Surface Facilities - Approval'),
    (1194, N'Production Operations - Read'),
    (1195, N'Production Operations - Modify'),
    (1196, N'Production Operations - Approval'),
    (1197, N'Subsurface Development Area 1 - Read'),
    (1198, N'Subsurface Development Area 1 - Modify'),
    (1199, N'Subsurface Development Area 1 - Approval'),
    (1200, N'Subsurface Development Area 2 - Read'),
    (1201, N'Subsurface Development Area 2 - Modify'),
    (1202, N'Subsurface Development Area 2 - Approval'),
    (1203, N'Subsurface Development Area 1 - Approval Action Plan'),
    (1204, N'Subsurface Development Area 2 - Approval Action Plan'),
    (1205, N'Projects - Approval Action Plan'),
    (1206, N'Operations & Surface Facilities - Approval Action Plan'),
    (1207, N'Production Operations - Approval Action Plan'),
    (1208, N'Projects - WO'),
    (1209, N'Operations & Surface Facilities - WO'),
    (1210, N'Production Operations - WO'),
    (1211, N'Subsurface Development Area 1 - WO'),
    (1212, N'Subsurface Development Area 2 - WO')
) AS s(id, sysrole) ON s.id = a.role_id
JOIN roles r ON r.name = s.sysrole AND r.deleted_at IS NULL
JOIN permissions p ON p.id = a.seq AND p.deleted_at IS NULL
WHERE (SELECT COUNT(*) FROM roles d WHERE d.name = s.sysrole AND d.deleted_at IS NULL) = 1
  AND NOT EXISTS (
    SELECT 1 FROM casbin_rule c
    WHERE c.ptype = 'p' AND c.v0 = 'role' + CAST(r.id AS varchar(20)) AND c.v2 = CAST(p.id AS varchar(20)));

-- 3. Check (read only): one row per SYSROLE.
--    role_id NULL = no active role has this name. no_permission = seqs with no row in permissions (skipped).
--    After the inserts, role_id must be filled and missing must be 0 for every row.
SELECT s.sysrole, r.id AS role_id, s.id AS id_on_dev,
       COUNT(*) AS source_seqs,
       SUM(CASE WHEN p.id IS NULL THEN 1 ELSE 0 END) AS no_permission,
       SUM(CASE WHEN c.id IS NOT NULL THEN 1 ELSE 0 END) AS granted,
       SUM(CASE WHEN p.id IS NOT NULL AND c.id IS NULL THEN 1 ELSE 0 END) AS missing
FROM (VALUES
    -- 1123  Projects - Read  (35 seqs)
    (1123, 11), (1123, 15), (1123, 19), (1123, 23), (1123, 27), (1123, 32), (1123, 33), (1123, 37), (1123, 41), (1123, 46),
    (1123, 52), (1123, 55), (1123, 68), (1123, 71), (1123, 75), (1123, 79), (1123, 85), (1123, 88), (1123, 92), (1123, 97),
    (1123, 101), (1123, 105), (1123, 109), (1123, 114), (1123, 125), (1123, 128), (1123, 133), (1123, 135), (1123, 137), (1123, 145),
    (1123, 147), (1123, 149), (1123, 151), (1123, 153), (1123, 155),
    -- 1189  Projects - Modify  (125 seqs)
    (1189, 11), (1189, 12), (1189, 13), (1189, 14), (1189, 15), (1189, 16), (1189, 17), (1189, 18), (1189, 19), (1189, 20),
    (1189, 21), (1189, 22), (1189, 23), (1189, 24), (1189, 25), (1189, 26), (1189, 27), (1189, 28), (1189, 29), (1189, 30),
    (1189, 31), (1189, 32), (1189, 33), (1189, 34), (1189, 35), (1189, 36), (1189, 37), (1189, 38), (1189, 39), (1189, 40),
    (1189, 41), (1189, 42), (1189, 43), (1189, 44), (1189, 45), (1189, 46), (1189, 47), (1189, 48), (1189, 49), (1189, 50),
    (1189, 51), (1189, 52), (1189, 53), (1189, 55), (1189, 56), (1189, 57), (1189, 59), (1189, 60), (1189, 61), (1189, 62),
    (1189, 64), (1189, 65), (1189, 66), (1189, 67), (1189, 68), (1189, 69), (1189, 71), (1189, 72), (1189, 73), (1189, 74),
    (1189, 75), (1189, 76), (1189, 77), (1189, 78), (1189, 79), (1189, 80), (1189, 81), (1189, 82), (1189, 83), (1189, 84),
    (1189, 85), (1189, 86), (1189, 87), (1189, 88), (1189, 89), (1189, 90), (1189, 91), (1189, 92), (1189, 93), (1189, 94),
    (1189, 95), (1189, 96), (1189, 97), (1189, 98), (1189, 99), (1189, 100), (1189, 101), (1189, 102), (1189, 103), (1189, 104),
    (1189, 105), (1189, 106), (1189, 107), (1189, 108), (1189, 109), (1189, 110), (1189, 111), (1189, 112), (1189, 113), (1189, 114),
    (1189, 115), (1189, 116), (1189, 124), (1189, 125), (1189, 126), (1189, 127), (1189, 129), (1189, 130), (1189, 131), (1189, 132),
    (1189, 133), (1189, 134), (1189, 135), (1189, 136), (1189, 137), (1189, 145), (1189, 146), (1189, 147), (1189, 148), (1189, 149),
    (1189, 150), (1189, 151), (1189, 152), (1189, 153), (1189, 155),
    -- 1190  Projects - Approval  (38 seqs)
    (1190, 11), (1190, 15), (1190, 19), (1190, 23), (1190, 27), (1190, 32), (1190, 33), (1190, 37), (1190, 41), (1190, 46),
    (1190, 52), (1190, 54), (1190, 55), (1190, 58), (1190, 63), (1190, 68), (1190, 70), (1190, 71), (1190, 75), (1190, 79),
    (1190, 85), (1190, 88), (1190, 92), (1190, 97), (1190, 101), (1190, 105), (1190, 109), (1190, 114), (1190, 125), (1190, 133),
    (1190, 135), (1190, 137), (1190, 145), (1190, 147), (1190, 149), (1190, 151), (1190, 153), (1190, 155),
    -- 1191  Operations & Surface Facilities - Read  (35 seqs)
    (1191, 11), (1191, 15), (1191, 19), (1191, 23), (1191, 27), (1191, 32), (1191, 33), (1191, 37), (1191, 41), (1191, 46),
    (1191, 52), (1191, 55), (1191, 68), (1191, 71), (1191, 75), (1191, 79), (1191, 85), (1191, 88), (1191, 92), (1191, 97),
    (1191, 101), (1191, 105), (1191, 109), (1191, 114), (1191, 125), (1191, 128), (1191, 133), (1191, 135), (1191, 137), (1191, 145),
    (1191, 147), (1191, 149), (1191, 151), (1191, 153), (1191, 155),
    -- 1192  Operations & Surface Facilities - Modify  (125 seqs)
    (1192, 11), (1192, 12), (1192, 13), (1192, 14), (1192, 15), (1192, 16), (1192, 17), (1192, 18), (1192, 19), (1192, 20),
    (1192, 21), (1192, 22), (1192, 23), (1192, 24), (1192, 25), (1192, 26), (1192, 27), (1192, 28), (1192, 29), (1192, 30),
    (1192, 31), (1192, 32), (1192, 33), (1192, 34), (1192, 35), (1192, 36), (1192, 37), (1192, 38), (1192, 39), (1192, 40),
    (1192, 41), (1192, 42), (1192, 43), (1192, 44), (1192, 45), (1192, 46), (1192, 47), (1192, 48), (1192, 49), (1192, 50),
    (1192, 51), (1192, 52), (1192, 53), (1192, 55), (1192, 56), (1192, 57), (1192, 59), (1192, 60), (1192, 61), (1192, 62),
    (1192, 64), (1192, 65), (1192, 66), (1192, 67), (1192, 68), (1192, 69), (1192, 71), (1192, 72), (1192, 73), (1192, 74),
    (1192, 75), (1192, 76), (1192, 77), (1192, 78), (1192, 79), (1192, 80), (1192, 81), (1192, 82), (1192, 83), (1192, 84),
    (1192, 85), (1192, 86), (1192, 87), (1192, 88), (1192, 89), (1192, 90), (1192, 91), (1192, 92), (1192, 93), (1192, 94),
    (1192, 95), (1192, 96), (1192, 97), (1192, 98), (1192, 99), (1192, 100), (1192, 101), (1192, 102), (1192, 103), (1192, 104),
    (1192, 105), (1192, 106), (1192, 107), (1192, 108), (1192, 109), (1192, 110), (1192, 111), (1192, 112), (1192, 113), (1192, 114),
    (1192, 115), (1192, 116), (1192, 124), (1192, 125), (1192, 126), (1192, 127), (1192, 129), (1192, 130), (1192, 131), (1192, 132),
    (1192, 133), (1192, 134), (1192, 135), (1192, 136), (1192, 137), (1192, 145), (1192, 146), (1192, 147), (1192, 148), (1192, 149),
    (1192, 150), (1192, 151), (1192, 152), (1192, 153), (1192, 155),
    -- 1193  Operations & Surface Facilities - Approval  (38 seqs)
    (1193, 11), (1193, 15), (1193, 19), (1193, 23), (1193, 27), (1193, 32), (1193, 33), (1193, 37), (1193, 41), (1193, 46),
    (1193, 52), (1193, 54), (1193, 55), (1193, 58), (1193, 63), (1193, 68), (1193, 70), (1193, 71), (1193, 75), (1193, 79),
    (1193, 85), (1193, 88), (1193, 92), (1193, 97), (1193, 101), (1193, 105), (1193, 109), (1193, 114), (1193, 125), (1193, 133),
    (1193, 135), (1193, 137), (1193, 145), (1193, 147), (1193, 149), (1193, 151), (1193, 153), (1193, 155),
    -- 1194  Production Operations - Read  (18 seqs)
    (1194, 11), (1194, 15), (1194, 19), (1194, 23), (1194, 27), (1194, 32), (1194, 33), (1194, 41), (1194, 68), (1194, 97),
    (1194, 105), (1194, 109), (1194, 125), (1194, 128), (1194, 133), (1194, 137), (1194, 153), (1194, 155),
    -- 1195  Production Operations - Modify  (64 seqs)
    (1195, 11), (1195, 12), (1195, 13), (1195, 14), (1195, 15), (1195, 16), (1195, 17), (1195, 18), (1195, 19), (1195, 20),
    (1195, 21), (1195, 22), (1195, 23), (1195, 24), (1195, 25), (1195, 26), (1195, 27), (1195, 28), (1195, 29), (1195, 30),
    (1195, 31), (1195, 32), (1195, 33), (1195, 34), (1195, 35), (1195, 36), (1195, 41), (1195, 42), (1195, 43), (1195, 44),
    (1195, 57), (1195, 60), (1195, 62), (1195, 64), (1195, 65), (1195, 66), (1195, 67), (1195, 68), (1195, 69), (1195, 87),
    (1195, 96), (1195, 97), (1195, 98), (1195, 99), (1195, 104), (1195, 105), (1195, 106), (1195, 107), (1195, 108), (1195, 109),
    (1195, 110), (1195, 111), (1195, 124), (1195, 125), (1195, 126), (1195, 129), (1195, 130), (1195, 131), (1195, 132), (1195, 133),
    (1195, 134), (1195, 137), (1195, 153), (1195, 155),
    -- 1196  Production Operations - Approval  (21 seqs)
    (1196, 11), (1196, 15), (1196, 19), (1196, 23), (1196, 27), (1196, 32), (1196, 33), (1196, 41), (1196, 58), (1196, 63),
    (1196, 68), (1196, 70), (1196, 97), (1196, 105), (1196, 109), (1196, 125), (1196, 133), (1196, 137), (1196, 153), (1196, 155),
    (1196, 161),
    -- 1197  Subsurface Development Area 1 - Read  (3 seqs)
    (1197, 128), (1197, 137), (1197, 153),
    -- 1198  Subsurface Development Area 1 - Modify  (7 seqs)
    (1198, 129), (1198, 130), (1198, 131), (1198, 137), (1198, 139), (1198, 153), (1198, 156),
    -- 1199  Subsurface Development Area 1 - Approval  (4 seqs)
    (1199, 137), (1199, 153), (1199, 162), (1199, 163),
    -- 1200  Subsurface Development Area 2 - Read  (3 seqs)
    (1200, 128), (1200, 137), (1200, 155),
    -- 1201  Subsurface Development Area 2 - Modify  (7 seqs)
    (1201, 129), (1201, 130), (1201, 131), (1201, 137), (1201, 139), (1201, 154), (1201, 155),
    -- 1202  Subsurface Development Area 2 - Approval  (4 seqs)
    (1202, 137), (1202, 155), (1202, 162), (1202, 163),
    -- 1203  Subsurface Development Area 1 - Approval Action Plan  (5 seqs)
    (1203, 154), (1203, 156), (1203, 161), (1203, 162), (1203, 163),
    -- 1204  Subsurface Development Area 2 - Approval Action Plan  (5 seqs)
    (1204, 154), (1204, 156), (1204, 161), (1204, 162), (1204, 163),
    -- 1205  Projects - Approval Action Plan  (5 seqs)
    (1205, 154), (1205, 156), (1205, 161), (1205, 162), (1205, 163),
    -- 1206  Operations & Surface Facilities - Approval Action Plan  (5 seqs)
    (1206, 154), (1206, 156), (1206, 161), (1206, 162), (1206, 163),
    -- 1207  Production Operations - Approval Action Plan  (6 seqs)
    (1207, 154), (1207, 156), (1207, 160), (1207, 161), (1207, 162), (1207, 163),
    -- 1208  Projects - WO  (6 seqs)
    (1208, 273), (1208, 274), (1208, 275), (1208, 277), (1208, 278), (1208, 279),
    -- 1209  Operations & Surface Facilities - WO  (6 seqs)
    (1209, 273), (1209, 274), (1209, 275), (1209, 277), (1209, 278), (1209, 279),
    -- 1210  Production Operations - WO  (6 seqs)
    (1210, 273), (1210, 274), (1210, 275), (1210, 277), (1210, 278), (1210, 279),
    -- 1211  Subsurface Development Area 1 - WO  (6 seqs)
    (1211, 273), (1211, 274), (1211, 275), (1211, 277), (1211, 278), (1211, 279),
    -- 1212  Subsurface Development Area 2 - WO  (6 seqs)
    (1212, 273), (1212, 274), (1212, 275), (1212, 277), (1212, 278), (1212, 279)
) AS a(role_id, seq)
JOIN (VALUES
    (1123, N'Projects - Read'),
    (1189, N'Projects - Modify'),
    (1190, N'Projects - Approval'),
    (1191, N'Operations & Surface Facilities - Read'),
    (1192, N'Operations & Surface Facilities - Modify'),
    (1193, N'Operations & Surface Facilities - Approval'),
    (1194, N'Production Operations - Read'),
    (1195, N'Production Operations - Modify'),
    (1196, N'Production Operations - Approval'),
    (1197, N'Subsurface Development Area 1 - Read'),
    (1198, N'Subsurface Development Area 1 - Modify'),
    (1199, N'Subsurface Development Area 1 - Approval'),
    (1200, N'Subsurface Development Area 2 - Read'),
    (1201, N'Subsurface Development Area 2 - Modify'),
    (1202, N'Subsurface Development Area 2 - Approval'),
    (1203, N'Subsurface Development Area 1 - Approval Action Plan'),
    (1204, N'Subsurface Development Area 2 - Approval Action Plan'),
    (1205, N'Projects - Approval Action Plan'),
    (1206, N'Operations & Surface Facilities - Approval Action Plan'),
    (1207, N'Production Operations - Approval Action Plan'),
    (1208, N'Projects - WO'),
    (1209, N'Operations & Surface Facilities - WO'),
    (1210, N'Production Operations - WO'),
    (1211, N'Subsurface Development Area 1 - WO'),
    (1212, N'Subsurface Development Area 2 - WO')
) AS s(id, sysrole) ON s.id = a.role_id
LEFT JOIN roles r ON r.name = s.sysrole AND r.deleted_at IS NULL
LEFT JOIN permissions p ON p.id = a.seq AND p.deleted_at IS NULL
LEFT JOIN casbin_rule c ON c.ptype = 'p' AND c.v0 = 'role' + CAST(r.id AS varchar(20)) AND c.v2 = CAST(a.seq AS varchar(20))
GROUP BY s.sysrole, r.id, s.id
ORDER BY s.id;

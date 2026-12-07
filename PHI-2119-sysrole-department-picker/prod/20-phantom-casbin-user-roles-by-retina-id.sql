-- 20 Phantom DB (SQL Server): link ONE user to the "Dept - Action" roles in casbin (g rows), found by users.retina_id.
-- Row written: g, user{users.id in lower case}, role{roles.id}, {users.department}  (same format as the backend writes).
-- Roles are matched by name, so the role id can differ per database. Run script 19 first (roles + p rows).
-- The role list below = the "Dept - Action" SYSROLEs this user holds in Retina (ICT snapshot). Edit the list if it changed.
-- Insert only, and safe to run again: a g row is added only when the user does not have that role yet.
-- No temp table, no transaction.
-- WARNING: login replaces the g rows of a user when a role named exactly like the user's department exists
-- (AuthService.AssignDepartmentRoleAsync deletes all g rows of the user and writes one). Rows from this script
-- can be removed at the next login of this user.
SET NOCOUNT ON;
-- A. Preview (read only): the user, and each role with its state. role_id NULL = role not found (run script 19).
SELECT u.id AS user_id, u.retina_id, u.status, u.department, s.sysrole, r.id AS role_id,
       CASE WHEN r.id IS NULL THEN 'role not found'
            WHEN c.id IS NOT NULL THEN 'already linked'
            ELSE 'will be inserted' END AS action
FROM users u
CROSS JOIN (VALUES
    (N'Projects - Read'),
    (N'Projects - Modify'),
    (N'Projects - Approval'),
    (N'Projects - WO'),
    (N'Subsurface Development Area 1 - Read'),
    (N'Subsurface Development Area 2 - Read')
) AS s(sysrole)
LEFT JOIN roles r ON r.name = s.sysrole AND r.deleted_at IS NULL
LEFT JOIN casbin_rule c ON c.ptype = 'g' AND c.v0 = 'user' + LOWER(CAST(u.id AS varchar(36))) AND c.v1 = 'role' + CAST(r.id AS varchar(20))
WHERE u.retina_id = 'mk.agung.sedayu' AND u.deleted_at IS NULL
ORDER BY s.sysrole;
-- 1. Insert the g rows.
INSERT INTO casbin_rule (ptype, v0, v1, v2)
SELECT 'g', 'user' + LOWER(CAST(u.id AS varchar(36))), 'role' + CAST(r.id AS varchar(20)), ISNULL(u.department, '')
FROM users u
CROSS JOIN (VALUES
    (N'Projects - Read'),
    (N'Projects - Modify'),
    (N'Projects - Approval'),
    (N'Projects - WO'),
    (N'Subsurface Development Area 1 - Read'),
    (N'Subsurface Development Area 2 - Read')
) AS s(sysrole)
JOIN roles r ON r.name = s.sysrole AND r.deleted_at IS NULL
WHERE u.retina_id = 'mk.agung.sedayu' AND u.deleted_at IS NULL
  AND (SELECT COUNT(*) FROM users u2 WHERE u2.retina_id = u.retina_id AND u2.deleted_at IS NULL) = 1
  AND (SELECT COUNT(*) FROM roles r2 WHERE r2.name = s.sysrole AND r2.deleted_at IS NULL) = 1
  AND NOT EXISTS (
      SELECT 1 FROM casbin_rule c
      WHERE c.ptype = 'g' AND c.v0 = 'user' + LOWER(CAST(u.id AS varchar(36))) AND c.v1 = 'role' + CAST(r.id AS varchar(20)));
-- 2. Check (read only): every role link of this user after the insert.
SELECT c.id, c.v0, c.v1, c.v2, r.name AS role_name
FROM users u
JOIN casbin_rule c ON c.ptype = 'g' AND c.v0 = 'user' + LOWER(CAST(u.id AS varchar(36)))
LEFT JOIN roles r ON c.v1 = 'role' + CAST(r.id AS varchar(20))
WHERE u.retina_id = 'mk.agung.sedayu' AND u.deleted_at IS NULL
ORDER BY c.id;

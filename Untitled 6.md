
UPDATE custom_configurations
SET detail = REPLACE(REPLACE(CAST(detail AS nvarchar(max)) COLLATE Latin1_General_BIN2,
                 N'"key":"PROJECT","value":"Projects"', N'"key":"PROJECT","value":"Project"'),
                 N'"key": "PROJECT", "value": "Projects"', 
                 N'"key": "PROJECT", "value": "Project"'),
    updated_at = SYSDATETIME()
WHERE name = 'users.department_display_name' AND deleted_at IS NULL
  AND REPLACE(CAST(detail AS nvarchar(max)), ' ', '') COLLATE Latin1_General_BIN2 LIKE '%"key":"PROJECT","value":"Projects"%';

detail
[{"key":"PROJECTS","value":"Project","note":""},{"key":"PROJECT","value":"Projects","note":""},{"key":"PRODUCTION OPERATIONS","value":"Production Operations","note":""},{"key":"OPERATION & SURFACE FACILITIES","value":"Operation & Surface Facilities","note":""},{"key":"PRODUCTION & OPERATIONS","value":"Production Operations","note":""},{"key":"PRODUCTION & PROJECTS","value":"Production Operations","note":""}]


```sql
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

```



```sql
[{"key":"PROJECT","value":"Project","note":""},{"key":"PROJECT","value":"Project","note":""},{"key":"PRODUCTION OPERATIONS","value":"Production Operations","note":""},{"key":"OPERATION \u0026 SURFACE FACILITIES","value":"Operation \u0026 Surface Facilities","note":""},{"key":"PRODUCTION \u0026 OPERATIONS","value":"Production Operations","note":""},{"key":"PRODUCTION \u0026 PROJECTS","value":"Production Operations","note":""}]
```


```sql
-- 24 Phantom DB (SQL Server): let the listed users (by users.retina_id) be chosen as approvers on the approval routes of
-- Action Plan (artificial lift, well test) and Work Order.
-- Permissions granted (edit the list in statement 2 and in the checks if another set is wanted):
--   161 Review Action Plan, 162 Approve Action Plan, 163 Reject Action Plan   (group Action Plan Approval:
--       artificial lift and well test are action plan types, they share these permissions)
--   276 Approve Work Order Layer 1, 277 Approve Work Order                    (group Work Order Approval)
-- How: casbin holds permissions per ROLE, not per user. The script creates one role "PHI Approval Route Approver"
-- (when missing), gives it the permissions (p rows), and links each listed user to it (g rows).
-- The roles the users have now are not changed, so no other user gets these permissions.
-- Insert only, safe to run again. No temp table, no transaction.
-- WARNING: login rewrites the g rows of a user when a role named exactly like the user's department exists
-- (it deletes all g rows of that user and writes one). A link from this script can be removed at that user's next login.
SET NOCOUNT ON;
-- A. Preview (read only): each id in the list. found = 0 means no active user row has this retina_id on this database.
SELECT l.retina_id, COUNT(u.id) AS found, MAX(u.status) AS status, MAX(u.department) AS department
FROM (VALUES
    (N'AKHMAD.RAMADHANI'), (N'ALDY.PAMBUDI'), (N'ANANTA.FATURRAHMAN'), (N'ANGGA.PRADIPTA'), (N'ARDE.HENDRAWAN'),
    (N'ARDI.SATIAMULYANA'), (N'ATINA.REZKI'), (N'DADANG.SOEWARGONO'), (N'DAVID.FEBRIYANTO'), (N'DEDI.SYAHPUTRA1'),
    (N'DESI.ARIFIANTO'), (N'ELIAN.PUTRA'), (N'ENDAH.APSARININGSIH'), (N'HARI.ASMURIANTO'), (N'HENDRO.TJAHJONO'),
    (N'KHOIRUL.IRPAN'), (N'KRISNA.HARYADI'), (N'MK.A.WIDHIYASTUTY'), (N'MK.ADI.PERMANA'), (N'MK.AGUNG.EKAWAHYU'),
    (N'MK.AGUNG.NURHIDAYAT'), (N'MK.AGUNG.SEDAYU'), (N'MK.AKABRITO.S'), (N'MK.AMIEN.GIARSONO'), (N'MK.ANGGARA.WIGUNA'),
    (N'MK.ANISA.NIDYA'), (N'MK.ARIEF.FERYANTO'), (N'MK.DANY.PRADANA'), (N'MK.IRA.PEBRIYANA'), (N'MK.KIKI.NURHALIZAH1'),
    (N'MK.LILIYANI'), (N'MK.MELINDA.FERDIANA'), (N'MK.NANDA.SATRIA'), (N'MK.NURJANAH'), (N'MK.NURJANAH.M'),
    (N'MK.RUSDIANA'), (N'MK.TANTI.YULISVA'), (N'NABILLA.OKTAVIANI'), (N'PUTI.ARDA'), (N'R3TEST.ASMGR'),
    (N'R3TEST.MGR'), (N'R3TEST.SRMGR'), (N'REFIT.DARFITI'), (N'RUDI.HENDRATNO'), (N'SAMSUL.HADI1'),
    (N'SELOMITA.ZHAFIIRAH'), (N'SUPRIADY.SUPRIADY'), (N'TITIK.JAYANTI'), (N'WOPDM.AGUSSETIAWAN'), (N'WOPDM.HENDRAT')
) AS l(retina_id)
LEFT JOIN users u ON u.retina_id = l.retina_id AND u.deleted_at IS NULL
GROUP BY l.retina_id
ORDER BY found, l.retina_id;
-- B. Preview (read only): the permissions. Expect 5 rows; check the names are the ones you want.
SELECT p.id, p.permission_group_id, p.name FROM permissions p WHERE p.id IN (161, 162, 163, 276, 277) AND p.deleted_at IS NULL ORDER BY p.id;
-- 1. The role (created only when no active role has this name).
INSERT INTO roles (name, description, is_system_role, created_at, updated_at)
SELECT N'PHI Approval Route Approver', N'Approvers for the Action Plan and Work Order approval routes', 0, SYSDATETIME(), SYSDATETIME()
WHERE NOT EXISTS (SELECT 1 FROM roles r WHERE r.name = N'PHI Approval Route Approver' AND r.deleted_at IS NULL);
-- 2. Role -> permissions (p rows).
INSERT INTO casbin_rule (ptype, v0, v1, v2)
SELECT 'p', 'role' + CAST(r.id AS varchar(20)), CAST(p.permission_group_id AS varchar(20)), CAST(p.id AS varchar(20))
FROM roles r
JOIN permissions p ON p.id IN (161, 162, 163, 276, 277) AND p.deleted_at IS NULL
WHERE r.name = N'PHI Approval Route Approver' AND r.deleted_at IS NULL
  AND (SELECT COUNT(*) FROM roles r2 WHERE r2.name = r.name AND r2.deleted_at IS NULL) = 1
  AND NOT EXISTS (SELECT 1 FROM casbin_rule c WHERE c.ptype = 'p' AND c.v0 = 'role' + CAST(r.id AS varchar(20)) AND c.v2 = CAST(p.id AS varchar(20)));
-- 3. Users -> role (g rows). v2 = the user's department, as the backend writes it.
INSERT INTO casbin_rule (ptype, v0, v1, v2)
SELECT 'g', 'user' + LOWER(CAST(u.id AS varchar(36))), 'role' + CAST(r.id AS varchar(20)), ISNULL(u.department, '')
FROM (VALUES
    (N'AKHMAD.RAMADHANI'), (N'ALDY.PAMBUDI'), (N'ANANTA.FATURRAHMAN'), (N'ANGGA.PRADIPTA'), (N'ARDE.HENDRAWAN'),
    (N'ARDI.SATIAMULYANA'), (N'ATINA.REZKI'), (N'DADANG.SOEWARGONO'), (N'DAVID.FEBRIYANTO'), (N'DEDI.SYAHPUTRA1'),
    (N'DESI.ARIFIANTO'), (N'ELIAN.PUTRA'), (N'ENDAH.APSARININGSIH'), (N'HARI.ASMURIANTO'), (N'HENDRO.TJAHJONO'),
    (N'KHOIRUL.IRPAN'), (N'KRISNA.HARYADI'), (N'MK.A.WIDHIYASTUTY'), (N'MK.ADI.PERMANA'), (N'MK.AGUNG.EKAWAHYU'),
    (N'MK.AGUNG.NURHIDAYAT'), (N'MK.AGUNG.SEDAYU'), (N'MK.AKABRITO.S'), (N'MK.AMIEN.GIARSONO'), (N'MK.ANGGARA.WIGUNA'),
    (N'MK.ANISA.NIDYA'), (N'MK.ARIEF.FERYANTO'), (N'MK.DANY.PRADANA'), (N'MK.IRA.PEBRIYANA'), (N'MK.KIKI.NURHALIZAH1'),
    (N'MK.LILIYANI'), (N'MK.MELINDA.FERDIANA'), (N'MK.NANDA.SATRIA'), (N'MK.NURJANAH'), (N'MK.NURJANAH.M'),
    (N'MK.RUSDIANA'), (N'MK.TANTI.YULISVA'), (N'NABILLA.OKTAVIANI'), (N'PUTI.ARDA'), (N'R3TEST.ASMGR'),
    (N'R3TEST.MGR'), (N'R3TEST.SRMGR'), (N'REFIT.DARFITI'), (N'RUDI.HENDRATNO'), (N'SAMSUL.HADI1'),
    (N'SELOMITA.ZHAFIIRAH'), (N'SUPRIADY.SUPRIADY'), (N'TITIK.JAYANTI'), (N'WOPDM.AGUSSETIAWAN'), (N'WOPDM.HENDRAT')
) AS l(retina_id)
JOIN users u ON u.retina_id = l.retina_id AND u.deleted_at IS NULL
JOIN roles r ON r.name = N'PHI Approval Route Approver' AND r.deleted_at IS NULL
WHERE (SELECT COUNT(*) FROM roles r2 WHERE r2.name = r.name AND r2.deleted_at IS NULL) = 1
  AND (SELECT COUNT(*) FROM users u2 WHERE u2.retina_id = u.retina_id AND u2.deleted_at IS NULL) = 1
  AND NOT EXISTS (SELECT 1 FROM casbin_rule c WHERE c.ptype = 'g' AND c.v0 = 'user' + LOWER(CAST(u.id AS varchar(36))) AND c.v1 = 'role' + CAST(r.id AS varchar(20)));
-- 4. Check (read only): role, number of permissions (expect 5) and number of linked users from the list.
SELECT r.id AS role_id, r.name,
       (SELECT COUNT(*) FROM casbin_rule c WHERE c.ptype = 'p' AND c.v0 = 'role' + CAST(r.id AS varchar(20)) AND c.v2 IN ('161', '162', '163', '276', '277')) AS permissions,
       (SELECT COUNT(*) FROM casbin_rule c WHERE c.ptype = 'g' AND c.v1 = 'role' + CAST(r.id AS varchar(20))) AS linked_users
FROM roles r WHERE r.name = N'PHI Approval Route Approver' AND r.deleted_at IS NULL;
-- 5. Check (read only): ids from the list that are NOT linked (no user row, duplicate retina_id, or link missing).
SELECT l.retina_id, COUNT(u.id) AS user_rows
FROM (VALUES
    (N'AKHMAD.RAMADHANI'), (N'ALDY.PAMBUDI'), (N'ANANTA.FATURRAHMAN'), (N'ANGGA.PRADIPTA'), (N'ARDE.HENDRAWAN'),
    (N'ARDI.SATIAMULYANA'), (N'ATINA.REZKI'), (N'DADANG.SOEWARGONO'), (N'DAVID.FEBRIYANTO'), (N'DEDI.SYAHPUTRA1'),
    (N'DESI.ARIFIANTO'), (N'ELIAN.PUTRA'), (N'ENDAH.APSARININGSIH'), (N'HARI.ASMURIANTO'), (N'HENDRO.TJAHJONO'),
    (N'KHOIRUL.IRPAN'), (N'KRISNA.HARYADI'), (N'MK.A.WIDHIYASTUTY'), (N'MK.ADI.PERMANA'), (N'MK.AGUNG.EKAWAHYU'),
    (N'MK.AGUNG.NURHIDAYAT'), (N'MK.AGUNG.SEDAYU'), (N'MK.AKABRITO.S'), (N'MK.AMIEN.GIARSONO'), (N'MK.ANGGARA.WIGUNA'),
    (N'MK.ANISA.NIDYA'), (N'MK.ARIEF.FERYANTO'), (N'MK.DANY.PRADANA'), (N'MK.IRA.PEBRIYANA'), (N'MK.KIKI.NURHALIZAH1'),
    (N'MK.LILIYANI'), (N'MK.MELINDA.FERDIANA'), (N'MK.NANDA.SATRIA'), (N'MK.NURJANAH'), (N'MK.NURJANAH.M'),
    (N'MK.RUSDIANA'), (N'MK.TANTI.YULISVA'), (N'NABILLA.OKTAVIANI'), (N'PUTI.ARDA'), (N'R3TEST.ASMGR'),
    (N'R3TEST.MGR'), (N'R3TEST.SRMGR'), (N'REFIT.DARFITI'), (N'RUDI.HENDRATNO'), (N'SAMSUL.HADI1'),
    (N'SELOMITA.ZHAFIIRAH'), (N'SUPRIADY.SUPRIADY'), (N'TITIK.JAYANTI'), (N'WOPDM.AGUSSETIAWAN'), (N'WOPDM.HENDRAT')
) AS l(retina_id)
LEFT JOIN users u ON u.retina_id = l.retina_id AND u.deleted_at IS NULL
WHERE NOT EXISTS (
    SELECT 1 FROM users u3
    JOIN roles r ON r.name = N'PHI Approval Route Approver' AND r.deleted_at IS NULL
    JOIN casbin_rule c ON c.ptype = 'g' AND c.v0 = 'user' + LOWER(CAST(u3.id AS varchar(36))) AND c.v1 = 'role' + CAST(r.id AS varchar(20))
    WHERE u3.retina_id = l.retina_id AND u3.deleted_at IS NULL)
GROUP BY l.retina_id
ORDER BY l.retina_id;

```
```sql
-- 24 Phantom DB (SQL Server): link the listed users (by users.retina_id) to the approval roles of THEIR department,
-- so they can approve on the Action Plan (artificial lift, well test) and Work Order approval routes.
-- Roles used = the "Dept - Action" roles of script 19 (no new role is created):
--   {Dept} - Approval Action Plan   161 Review / 162 Approve / 163 Reject Action Plan, plus 154 Modify PHSS Wells /
--                                    156 Modify PEP Wells: a route level approves / rejects an action plan
--                                    (artificial lift, well test) with 154 / 156 (PHI-3473)
--                                    (Production Operations also has 160 Process Action Plan Request)
--   {Dept} - WO                     273 Read, 274 Create, 275 Process, 277 Approve, 278 Set Approval Flow, 279 Transfer WO
-- {Dept} = users.department, written as in the role names: Project -> Projects,
-- Operation & Surface Facilities -> Operations & Surface Facilities; the other departments are the same.
-- Run script 19 first (roles + their permissions). Same g row format as script 20:
--   g, user{users.id in lower case}, role{roles.id}, {users.department}
-- A user whose department is empty or has no such role is NOT linked; preview A shows them.
-- Insert only, safe to run again. No temp table, no transaction.
-- WARNING: login rewrites the g rows of a user when a role named exactly like the user's department exists
-- (it deletes all g rows of that user and writes one). A link from this script can be removed at that user's next login.
SET NOCOUNT ON;
-- A. Preview (read only): one row per listed id and action.
--    found = 0: no user row. role_id NULL: no role with that name (empty department, or run script 19).
SELECT l.retina_id, COUNT(u.id) AS found, MAX(u.department) AS department, MAX(w.role_name) AS role_name, MAX(r.id) AS role_id,
       CASE WHEN COUNT(u.id) = 0 THEN 'no user row'
            WHEN COUNT(u.id) > 1 THEN 'duplicate retina_id, skipped'
            WHEN MAX(r.id) IS NULL THEN 'no role, skipped'
            WHEN MAX(c.id) IS NOT NULL THEN 'already linked'
            ELSE 'will be inserted' END AS action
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
OUTER APPLY (SELECT k.suffix FROM (VALUES (N' - Approval Action Plan'), (N' - WO')) AS k(suffix)) k
OUTER APPLY (SELECT CASE LTRIM(RTRIM(u.department))
            WHEN N'Project' THEN N'Projects'
            WHEN N'Operation & Surface Facilities' THEN N'Operations & Surface Facilities'
            ELSE LTRIM(RTRIM(u.department)) END + k.suffix AS role_name) w
LEFT JOIN roles r ON r.name = w.role_name AND r.deleted_at IS NULL
LEFT JOIN casbin_rule c ON c.ptype = 'g' AND c.v0 = 'user' + LOWER(CAST(u.id AS varchar(36))) AND c.v1 = 'role' + CAST(r.id AS varchar(20))
GROUP BY l.retina_id, k.suffix
ORDER BY action, l.retina_id, k.suffix;
-- 1. Users -> department approval roles (g rows).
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
CROSS JOIN (VALUES (N' - Approval Action Plan'), (N' - WO')) AS k(suffix)
CROSS APPLY (SELECT CASE LTRIM(RTRIM(u.department))
            WHEN N'Project' THEN N'Projects'
            WHEN N'Operation & Surface Facilities' THEN N'Operations & Surface Facilities'
            ELSE LTRIM(RTRIM(u.department)) END + k.suffix AS role_name) w
JOIN roles r ON r.name = w.role_name AND r.deleted_at IS NULL
WHERE (SELECT COUNT(*) FROM users u2 WHERE u2.retina_id = u.retina_id AND u2.deleted_at IS NULL) = 1
  AND (SELECT COUNT(*) FROM roles r2 WHERE r2.name = r.name AND r2.deleted_at IS NULL) = 1
  AND NOT EXISTS (SELECT 1 FROM casbin_rule c
                  WHERE c.ptype = 'g' AND c.v0 = 'user' + LOWER(CAST(u.id AS varchar(36))) AND c.v1 = 'role' + CAST(r.id AS varchar(20)));
-- 2. Check (read only): per role, how many listed users are linked, and its approval permissions.
SELECT r.id AS role_id, r.name, COUNT(DISTINCT u.id) AS listed_users_linked,
       (SELECT STRING_AGG(c2.v2, ',') FROM casbin_rule c2 WHERE c2.ptype = 'p' AND c2.v0 = 'role' + CAST(r.id AS varchar(20))
          AND c2.v2 IN ('154', '156', '160', '161', '162', '163', '277')) AS approval_permissions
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
CROSS JOIN (VALUES (N' - Approval Action Plan'), (N' - WO')) AS k(suffix)
CROSS APPLY (SELECT CASE LTRIM(RTRIM(u.department))
            WHEN N'Project' THEN N'Projects'
            WHEN N'Operation & Surface Facilities' THEN N'Operations & Surface Facilities'
            ELSE LTRIM(RTRIM(u.department)) END + k.suffix AS role_name) w
JOIN roles r ON r.name = w.role_name AND r.deleted_at IS NULL
JOIN casbin_rule c ON c.ptype = 'g' AND c.v0 = 'user' + LOWER(CAST(u.id AS varchar(36))) AND c.v1 = 'role' + CAST(r.id AS varchar(20))
GROUP BY r.id, r.name
ORDER BY r.name;

```
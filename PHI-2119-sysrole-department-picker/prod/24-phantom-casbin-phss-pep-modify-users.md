# PHI-2119: Grant 154 and 156 to the approval route users

Gives the users below these two Phantom permissions:

| id | Permission | Group |
|---|---|---|
| 154 | Modify PHSS Wells | 19 Well Monitoring |
| 156 | Modify PEP Wells | 19 Well Monitoring |

An Action Plan approval route level (artificial lift, well test) approves or rejects with the source's own permission: PHSS 153 / 154, PEP 155 / 156 (PHI-3473).

## How it works

- **No role is created.** Steps 1–2 insert only `g` rows (user → role); steps C–4 add 154 / 156 to department roles so it survives login.
- Casbin checks a permission through a role: `p` rows belong to `role{id}`, and a user has a permission only through a `g` row to that role. A `p` row on a user is never read.
- No role on the target database has exactly 154 and 156. The two roles that hold them (output of the role check, 2 Dec 2026):

| role_id | Role | 154 / 156 | Permissions | Users before |
|---|---|---|---|---|
| 1198 | Subsurface Development Area 1 - Modify | 154 | 7 | 0 |
| 1201 | Subsurface Development Area 2 - Modify | 156 | 7 | 0 |

- So each user is linked to **both** roles. Together they give 154 and 156, **plus the other permissions of these two roles** (preview A lists them; on the package these are 129 / 130 / 131 Custom Configurations, 137 Manage Subscription, 139 Modify Well Data, 153 Read PHSS Wells, 155 Read PEP Wells).
- The roles are found by name, so the ids do not have to be the same on every database.
- `g` row format, same as script 20: `g, user{users.id lower case}, role{roles.id}, {users.department}`.
- The users' other roles are not changed. Insert only, safe to run again. No temp table, no transaction. Database: Phantom (SQL Server).

> **Note:** on this database 1198 has 154 and 1201 has 156, which is the package before the PHSS / PEP swap. Running the current script 19 again adds 156 to 1198 and 154 to 1201 (insert only); these users then get both permissions from either role.

> **Warning:** login rewrites the `g` rows of a user when a role named exactly like the user's department exists (it deletes all `g` rows of that user and writes one). A link from this script can be removed at that user's next login. If that happens, run step 1 again.

## Users (50)

| # | retina_id | # | retina_id |
|---|---|---|---|
| 1 | AKHMAD.RAMADHANI | 26 | MK.ANISA.NIDYA |
| 2 | ALDY.PAMBUDI | 27 | MK.ARIEF.FERYANTO |
| 3 | ANANTA.FATURRAHMAN | 28 | MK.DANY.PRADANA |
| 4 | ANGGA.PRADIPTA | 29 | MK.IRA.PEBRIYANA |
| 5 | ARDE.HENDRAWAN | 30 | MK.KIKI.NURHALIZAH1 |
| 6 | ARDI.SATIAMULYANA | 31 | MK.LILIYANI |
| 7 | ATINA.REZKI | 32 | MK.MELINDA.FERDIANA |
| 8 | DADANG.SOEWARGONO | 33 | MK.NANDA.SATRIA |
| 9 | DAVID.FEBRIYANTO | 34 | MK.NURJANAH |
| 10 | DEDI.SYAHPUTRA1 | 35 | MK.NURJANAH.M |
| 11 | DESI.ARIFIANTO | 36 | MK.RUSDIANA |
| 12 | ELIAN.PUTRA | 37 | MK.TANTI.YULISVA |
| 13 | ENDAH.APSARININGSIH | 38 | NABILLA.OKTAVIANI |
| 14 | HARI.ASMURIANTO | 39 | PUTI.ARDA |
| 15 | HENDRO.TJAHJONO | 40 | R3TEST.ASMGR |
| 16 | KHOIRUL.IRPAN | 41 | R3TEST.MGR |
| 17 | KRISNA.HARYADI | 42 | R3TEST.SRMGR |
| 18 | MK.A.WIDHIYASTUTY | 43 | REFIT.DARFITI |
| 19 | MK.ADI.PERMANA | 44 | RUDI.HENDRATNO |
| 20 | MK.AGUNG.EKAWAHYU | 45 | SAMSUL.HADI1 |
| 21 | MK.AGUNG.NURHIDAYAT | 46 | SELOMITA.ZHAFIIRAH |
| 22 | MK.AGUNG.SEDAYU | 47 | SUPRIADY.SUPRIADY |
| 23 | MK.AKABRITO.S | 48 | TITIK.JAYANTI |
| 24 | MK.AMIEN.GIARSONO | 49 | WOPDM.AGUSSETIAWAN |
| 25 | MK.ANGGARA.WIGUNA | 50 | WOPDM.HENDRAT |

## Steps

Run in this order. Each block is one statement.

### A. Preview (read only): the two roles

Expect 2 rows. Check `permissions`: this is everything the users will get from these roles.

```sql
SET NOCOUNT ON;
SELECT r.id AS role_id, r.name,
       STRING_AGG(c.v2, ',') WITHIN GROUP (ORDER BY CAST(c.v2 AS int)) AS permissions,
       (SELECT COUNT(DISTINCT g.v0) FROM casbin_rule g WHERE g.ptype = 'g' AND g.v1 = 'role' + CAST(r.id AS varchar(20))) AS users_now
FROM (VALUES (N'Subsurface Development Area 1 - Modify'), (N'Subsurface Development Area 2 - Modify')) AS t(name)
JOIN roles r ON r.name = t.name AND r.deleted_at IS NULL
LEFT JOIN casbin_rule c ON c.ptype = 'p' AND c.v0 = 'role' + CAST(r.id AS varchar(20))
GROUP BY r.id, r.name
ORDER BY r.name;
```

### B. Preview (read only): the users

One row per listed id. `found = 0` means no user row on this database; that id is skipped.

```sql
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
```

### 1. Link the users to both roles (`g` rows)

```sql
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
CROSS JOIN (VALUES (N'Subsurface Development Area 1 - Modify'), (N'Subsurface Development Area 2 - Modify')) AS t(name)
JOIN roles r ON r.name = t.name AND r.deleted_at IS NULL
WHERE (SELECT COUNT(*) FROM users u2 WHERE u2.retina_id = u.retina_id AND u2.deleted_at IS NULL) = 1
  AND (SELECT COUNT(*) FROM roles r2 WHERE r2.name = r.name AND r2.deleted_at IS NULL) = 1
  AND NOT EXISTS (SELECT 1 FROM casbin_rule c
                  WHERE c.ptype = 'g' AND c.v0 = 'user' + LOWER(CAST(u.id AS varchar(36))) AND c.v1 = 'role' + CAST(r.id AS varchar(20)));
```

### 2. Check (read only)

Every user found in preview B must show `has_154` ≥ 1 and `has_156` ≥ 1.

```sql
SELECT l.retina_id,
       SUM(CASE WHEN p.v2 = '154' THEN 1 ELSE 0 END) AS has_154,
       SUM(CASE WHEN p.v2 = '156' THEN 1 ELSE 0 END) AS has_156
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
LEFT JOIN casbin_rule g ON g.ptype = 'g' AND g.v0 = 'user' + LOWER(CAST(u.id AS varchar(36)))
LEFT JOIN casbin_rule p ON p.ptype = 'p' AND p.v0 = g.v1 AND p.v2 IN ('154', '156')
GROUP BY l.retina_id
ORDER BY l.retina_id;
```

## Make it survive login

Steps 1 and 2 add `g` links. Login removes them for a user whose department has a role with exactly the same name:
`AuthService.AssignDepartmentRoleAsync` deletes all `g` rows of that user and writes one, to that **department role**
(for example `Production Operations`). A user whose department has no such role keeps the links.

So the permission that survives login is the one on the **department role**. This part adds 154 and 156 (`p` rows) to the
department role of every listed user's department. No role is created.

> **Scope:** a `p` row on a department role is for **every user of that department**, not only the 50 listed users.
> Preview C shows how many users each department role covers. Check it before step 3.

> **Why no new role is created:** creating a role named like a department (where none exists yet) would make login
> replace the links of every user of that department, and they would lose their other roles.

> **Not covered:** a leader / Super Admin who picks a department gets `regulator of {department}` instead
> (`ManagerDepartmentService.AssignRegulatorRoleAsync` also deletes all `g` rows). Those roles are not changed here.

### C. Preview (read only): the department roles that will get 154 and 156

One row per department role of the listed users. `all_users_in_department` = users that get 154 / 156 from it.
A listed user whose department has no row here keeps the links from step 1.

```sql
SELECT d.id AS role_id, d.name AS department_role,
       (SELECT STRING_AGG(c.v2, ',') FROM casbin_rule c WHERE c.ptype = 'p' AND c.v0 = 'role' + CAST(d.id AS varchar(20)) AND c.v2 IN ('154', '156')) AS has_now,
       (SELECT COUNT(*) FROM users u WHERE u.deleted_at IS NULL AND u.department = d.name) AS all_users_in_department,
       (SELECT COUNT(DISTINCT g.v0) FROM casbin_rule g WHERE g.ptype = 'g' AND g.v1 = 'role' + CAST(d.id AS varchar(20))) AS users_linked_now
FROM (SELECT DISTINCT r.id, r.name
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
          JOIN roles r ON r.name = u.department AND r.deleted_at IS NULL
          WHERE (SELECT COUNT(*) FROM roles r2 WHERE r2.name = r.name AND r2.deleted_at IS NULL) = 1) d
ORDER BY d.name;
```

### 3. Add 154 and 156 to those department roles (`p` rows)

```sql
INSERT INTO casbin_rule (ptype, v0, v1, v2)
SELECT 'p', 'role' + CAST(d.id AS varchar(20)), CAST(p.permission_group_id AS varchar(20)), CAST(p.id AS varchar(20))
FROM (SELECT DISTINCT r.id, r.name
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
          JOIN roles r ON r.name = u.department AND r.deleted_at IS NULL
          WHERE (SELECT COUNT(*) FROM roles r2 WHERE r2.name = r.name AND r2.deleted_at IS NULL) = 1) d
JOIN permissions p ON p.id IN (154, 156) AND p.deleted_at IS NULL
WHERE NOT EXISTS (SELECT 1 FROM casbin_rule c
                  WHERE c.ptype = 'p' AND c.v0 = 'role' + CAST(d.id AS varchar(20)) AND c.v2 = CAST(p.id AS varchar(20)));
```

### 4. Check (read only)

Every row must show `154,156` (any order) in `has_now`.

```sql
SELECT d.id AS role_id, d.name AS department_role,
       (SELECT STRING_AGG(c.v2, ',') FROM casbin_rule c WHERE c.ptype = 'p' AND c.v0 = 'role' + CAST(d.id AS varchar(20)) AND c.v2 IN ('154', '156')) AS has_now
FROM (SELECT DISTINCT r.id, r.name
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
          JOIN roles r ON r.name = u.department AND r.deleted_at IS NULL
          WHERE (SELECT COUNT(*) FROM roles r2 WHERE r2.name = r.name AND r2.deleted_at IS NULL) = 1) d
ORDER BY d.name;
```


```json
[{"key":"Project","value":"Projects","note":""},{"key":"PROJECTS","value":"Projects","note":""},{"key":"PRODUCTION OPERATIONS","value":"Production Operations","note":""},{"key":"OPERATION & SURFACE FACILITIES","value":"Operation & Surface Facilities","note":""},{"key":"PRODUCTION & OPERATIONS","value":"Production Operations","note":""},{"key":"PRODUCTION & PROJECTS","value":"Production Operations","note":""}]
```

`
```
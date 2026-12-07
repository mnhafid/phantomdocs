# PHI-2119 (Pertamina dev): Grant 154 and 156 to the userict users

**Database: Phantom on Pertamina dev.** Same steps as `24-phantom-casbin-phss-pep-modify-users.md`, for the users of the
ICT snapshots in `docs/PHI-2119-sysrole-department-picker/userict/`.

Gives the users below these two Phantom permissions:

| id | Permission | Group |
|---|---|---|
| 154 | Modify PHSS Wells | 19 Well Monitoring |
| 156 | Modify PEP Wells | 19 Well Monitoring |

An Action Plan approval route level (artificial lift, well test) approves or rejects with the source's own permission: PHSS 153 / 154, PEP 155 / 156 (PHI-3473).

## How it works

- **No role is created.** Steps 1–2 insert only `g` rows (user → role); steps C–4 add 154 / 156 to department roles so it survives login.
- Casbin checks a permission through a role: `p` rows belong to `role{id}`, and a user has a permission only through a `g` row to that role. A `p` row on a user is never read.
- The users are linked to the two roles that hold 154 / 156 in the package (found by name; the ids on Pertamina dev may differ,
  preview A shows them):

| Role | 154 / 156 before the swap | 154 / 156 after the swap (current script 19) |
|---|---|---|
| Subsurface Development Area 1 - Modify | 154 | 156 |
| Subsurface Development Area 2 - Modify | 156 | 154 |

- So each user is linked to **both** roles. Together they give 154 and 156, **plus the other permissions of these two roles** (preview A lists them; on the package these are 129 / 130 / 131 Custom Configurations, 137 Manage Subscription, 139 Modify Well Data, 153 Read PHSS Wells, 155 Read PEP Wells).
- The roles are found by name, so the ids do not have to be the same on every database.
- `g` row format, same as script 20: `g, user{users.id lower case}, role{roles.id}, {users.department}`.
- The users' other roles are not changed. Insert only, safe to run again. No temp table, no transaction. Database: Phantom (SQL Server).

> **Note:** run script 19 on Pertamina dev first (it creates these roles and their permissions). If it ran before the PHSS / PEP swap, 1 - Modify has 154 and 2 - Modify has 156. Running the current script 19 again adds 156 to `Subsurface Development Area 1 - Modify` and 154 to `Subsurface Development Area 2 - Modify` (insert only); these users then get both permissions from either role.

> **Warning:** login rewrites the `g` rows of a user when a role named exactly like the user's department exists (it deletes all `g` rows of that user and writes one). A link from this script can be removed at that user's next login. If that happens, run step 1 again.

## Users (7)

| # | retina_id | ICT snapshot: Dept - Action SYSROLEs (PHANTOM) |
|---|---|---|
| 1 | MK.AGUNG.EKAWAHYU | Projects - Read / Modify / Approval / WO, Subsurface Development Area 1 - Read |
| 2 | MK.AGUNG.SEDAYU | Projects - Read / Modify / Approval / WO, Subsurface Development Area 1 - Read, Subsurface Development Area 2 - Read |
| 3 | MK.ARIEF.FERYANTO | none (only Team Lead / Manager / Coordinator / Team Member SYSROLEs) |
| 4 | MK.DANY.PRADANA | snapshot file is empty |
| 5 | TESTER1.ZONA9 | Subsurface Development Area 1 - Approval Action Plan, Subsurface Development Area 1 - WO |
| 6 | TESTER2.ZONA9 | Subsurface Development Area 2 - Approval Action Plan, Subsurface Development Area 2 - WO |
| 7 | TESTER3.ZONA9 | Production Operations - Approval Action Plan, Production Operations - WO |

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
    (N'MK.AGUNG.EKAWAHYU'), (N'MK.AGUNG.SEDAYU'), (N'MK.ARIEF.FERYANTO'), (N'MK.DANY.PRADANA'),
    (N'TESTER1.ZONA9'), (N'TESTER2.ZONA9'), (N'TESTER3.ZONA9')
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
    (N'MK.AGUNG.EKAWAHYU'), (N'MK.AGUNG.SEDAYU'), (N'MK.ARIEF.FERYANTO'), (N'MK.DANY.PRADANA'),
    (N'TESTER1.ZONA9'), (N'TESTER2.ZONA9'), (N'TESTER3.ZONA9')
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
    (N'MK.AGUNG.EKAWAHYU'), (N'MK.AGUNG.SEDAYU'), (N'MK.ARIEF.FERYANTO'), (N'MK.DANY.PRADANA'),
    (N'TESTER1.ZONA9'), (N'TESTER2.ZONA9'), (N'TESTER3.ZONA9')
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
              (N'MK.AGUNG.EKAWAHYU'), (N'MK.AGUNG.SEDAYU'), (N'MK.ARIEF.FERYANTO'), (N'MK.DANY.PRADANA'),
              (N'TESTER1.ZONA9'), (N'TESTER2.ZONA9'), (N'TESTER3.ZONA9')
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
              (N'MK.AGUNG.EKAWAHYU'), (N'MK.AGUNG.SEDAYU'), (N'MK.ARIEF.FERYANTO'), (N'MK.DANY.PRADANA'),
              (N'TESTER1.ZONA9'), (N'TESTER2.ZONA9'), (N'TESTER3.ZONA9')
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
              (N'MK.AGUNG.EKAWAHYU'), (N'MK.AGUNG.SEDAYU'), (N'MK.ARIEF.FERYANTO'), (N'MK.DANY.PRADANA'),
              (N'TESTER1.ZONA9'), (N'TESTER2.ZONA9'), (N'TESTER3.ZONA9')
          ) AS l(retina_id)
          JOIN users u ON u.retina_id = l.retina_id AND u.deleted_at IS NULL
          JOIN roles r ON r.name = u.department AND r.deleted_at IS NULL
          WHERE (SELECT COUNT(*) FROM roles r2 WHERE r2.name = r.name AND r2.deleted_at IS NULL) = 1) d
ORDER BY d.name;
```

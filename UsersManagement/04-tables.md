# 04 - Tables: User management data in the Phantom database

Database: Phantom, SQL Server. This document lists the tables, the important columns and the queries that you use often.

## 1. Table map

```mermaid
erDiagram
    users ||--o{ casbin_rule : "g row: v0 = user{id}"
    roles ||--o{ casbin_rule : "g row v1 / p row v0 = role{id}"
    permissions ||--o{ casbin_rule : "p row: v2 = permissions.id"
    permission_groups ||--o{ permissions : "permission_group_id"
    organizations ||--o{ organizations : "parent_id"
```

`casbin_rule` has no foreign keys. The links are text values, for example `role1198`.

## 2. Tables

### 2.1 users

| Column | Meaning |
|---|---|
| `id` | GUID of the user. Casbin uses `user{id}` in lower case. |
| `retina_id` | The Retina user name, for example `MK.AGUNG.SEDAYU`. Use it to find a user. |
| `username`, `email`, `full_name` | User data |
| `status` | `active` or another value. `/users/by-permission` returns only `active` users. |
| `department` | The current department. Empty for a picker user before the selection. |
| `subdivision`, `division` | Organization data from Retina |
| `position_name`, `pos_name` | Position from Retina |
| `role_id` | The main Phantom role |
| `deleted_at` | Not NULL = the user is deleted |

### 2.2 roles

| Column | Meaning |
|---|---|
| `id` | Identity. Casbin uses `role{id}`. |
| `name` | Role name. Login looks for a role with the same name as `users.department`. |
| `is_system_role` | 1 = regulator or system role |
| `deleted_at` | Not NULL = the role is deleted |

### 2.3 permissions and permission_groups

| Table | Columns | Meaning |
|---|---|---|
| `permissions` | `id`, `permission_group_id`, `name`, `description`, `deleted_at` | One permission. `id` = SEQ in Retina. |
| `permission_groups` | `id`, `name`, `description`, `deleted_at` | A group of permissions. Casbin stores it in `v1` of a p row. |

### 2.4 casbin_rule

| Column | p row (role → permission) | g row (user → role) |
|---|---|---|
| `id` | Identity | Identity |
| `ptype` | `p` | `g` |
| `v0` | `role{roles.id}` | `user{users.id}` (lower case GUID) |
| `v1` | `permission_group_id` | `role{roles.id}` |
| `v2` | `permissions.id` | Domain = `users.department` |
| `v3`, `v4`, `v5` | Not used | Not used |

### 2.5 custom_configurations

| Column | Meaning |
|---|---|
| `name` | The configuration name. Phantom reads the active row with the latest `updated_at`. |
| `detail` | JSON list: `[{"key": "...", "value": "...", "note": ""}]`. Phantom finds the `key` without case sensitivity. |
| `deleted_at` | Not NULL = not active |

Configurations for user management:

| name | key → value | Use |
|---|---|---|
| `users.department_display_name` | department name → name to store and show | Picker, login with one SYSROLE department |
| `organization.retina_department_mapping` | Retina SUBFUNGSI → department name | Login without a department SYSROLE |
| `action_plan_review_permission_id` | `permission_id` → SEQ | The review permission of the action plan (default 161) |
| `work_order_department_short_names` | department → short name | Work order number |

### 2.6 organizations

| Column | Meaning |
|---|---|
| `id`, `code`, `name` | The node. `name` must be the same as the department name in the configurations. |
| `type` | `company`, `regional`, `zona`, `division`, `department` |
| `parent_id` | The parent node. The division of a department is the parent with `type = 'division'`. |
| `path`, `level` | Example: `/PHE/REG3/Z9/PNP/PROJECT`, level 5 |
| `is_active`, `deleted_at` | State |

The organization sync from Retina changes `name` of an existing row by `code`.

## 3. Queries

All queries are read only.

### 3.1 The roles and permissions of one user

```sql
SELECT u.retina_id, g.v1 AS role_subject, r.name AS role_name, g.v2 AS domain,
       STRING_AGG(p.v2, ',') AS permissions
FROM users u
JOIN casbin_rule g ON g.ptype = 'g' AND g.v0 = 'user' + LOWER(CAST(u.id AS varchar(36)))
LEFT JOIN roles r ON g.v1 = 'role' + CAST(r.id AS varchar(20))
LEFT JOIN casbin_rule p ON p.ptype = 'p' AND p.v0 = g.v1
WHERE u.retina_id = 'MK.AGUNG.SEDAYU' AND u.deleted_at IS NULL
GROUP BY u.retina_id, g.v1, r.name, g.v2;
```

### 3.2 The users who have one permission (same as `/users/by-permission/{id}`)

```sql
SELECT DISTINCT u.retina_id, u.department, r.name AS through_role
FROM casbin_rule p
JOIN casbin_rule g ON g.ptype = 'g' AND g.v1 = p.v0
JOIN users u ON g.v0 = 'user' + LOWER(CAST(u.id AS varchar(36))) AND u.status = 'active' AND u.deleted_at IS NULL
LEFT JOIN roles r ON p.v0 = 'role' + CAST(r.id AS varchar(20))
WHERE p.ptype = 'p' AND p.v2 = '154'
ORDER BY u.retina_id;
```

### 3.3 The roles that have one permission

```sql
SELECT r.id, r.name, COUNT(*) AS total_permissions
FROM casbin_rule c
JOIN roles r ON c.v0 = 'role' + CAST(r.id AS varchar(20)) AND r.deleted_at IS NULL
WHERE c.ptype = 'p'
  AND c.v0 IN (SELECT v0 FROM casbin_rule WHERE ptype = 'p' AND v2 = '154')
GROUP BY r.id, r.name
ORDER BY total_permissions;
```

### 3.4 The division of each department

```sql
SELECT o.name AS department, o.code, d.code AS division
FROM organizations o
LEFT JOIN organizations d ON d.id = o.parent_id AND d.type = 'division'
WHERE o.type = 'department' AND o.deleted_at IS NULL
ORDER BY d.code, o.name;
```

A department with `division` NULL shows under `OTHER` in the picker.

### 3.5 One configuration as rows

```sql
SELECT e.[key], e.[value]
FROM custom_configurations c
CROSS APPLY OPENJSON(CAST(c.detail AS nvarchar(max)))
     WITH ([key] nvarchar(400) '$.key', [value] nvarchar(400) '$.value') e
WHERE c.name = 'users.department_display_name' AND c.deleted_at IS NULL;
```

## 4. Scripts for changes

The change scripts are in `docs/PHI-2119-sysrole-department-picker/prod/`.

| Script | What it does |
|---|---|
| `18-organization-division-parent.sql` | Adds the divisions PNP and SSDP and their departments to `organizations` |
| `19-phantom-roles-casbin-from-sysrole.sql` | Creates the `Dept - Action` roles and their p rows |
| `20-phantom-casbin-user-roles-by-retina-id.sql` | Adds g rows for one user, by `retina_id` |
| `21-phantom-department-display-name-project.sql` | Sets `PROJECT` and `PROJECTS` in `users.department_display_name` |
| `22-phantom-organization-rename-project-to-projects.sql` | Renames the department row `Project` to `Projects` |
| `24-phantom-casbin-phss-pep-modify-users.md` | Adds g rows so that a list of users gets 154 and 156 |

Rules for every change script:

1. Run the preview first. Read the result.
2. The scripts only add rows. They do not delete rows.
3. You can run a script again. It skips the rows that exist.
4. Login can delete a g row that a script added (see 01-Knowledge, section 6).

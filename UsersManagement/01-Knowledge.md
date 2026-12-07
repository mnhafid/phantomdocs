# 01 - Knowledge: User management in Phantom

This document explains how Phantom knows a user, the user's department, and the user's permissions.
The text uses ASD-STE100 style: short sentences, active voice, one meaning for each word.

## 1. Glossary

Each term has one meaning in all four documents.

| Term | Meaning |
|---|---|
| Retina (R3TINA) | The identity system of the company. It keeps users, roles and permissions for each application. |
| SYSNAME | The application name in Retina. For Phantom, SYSNAME is `PHANTOM`. |
| SYSROLE | A role name in Retina, for example `Projects - Modify`. |
| ACL | The list of permissions that Retina gives to one SYSROLE. One ACL row has one SEQ. |
| SEQ | The number of a permission. SEQ in Retina is the same number as `permissions.id` in Phantom. |
| Department | The work unit of the user, for example `Production Operations`. Phantom keeps it in `users.department`. |
| Division | The parent of a department in the organization tree, for example `PNP` or `SSDP`. |
| Phantom role | A row in the `roles` table. |
| Casbin | The library that keeps the link between users, Phantom roles and permissions, in the `casbin_rule` table. |
| p row | A casbin row with `ptype = 'p'`. It gives one permission to one Phantom role. |
| g row | A casbin row with `ptype = 'g'`. It links one user to one Phantom role. |
| ACL cache | A copy of the user's Retina SEQs in Redis. Key: `PHI:RETINA:{username}`. |
| Picker | The screen where a user selects the department to work in. |
| Regulator | A user with a SYSROLE that contains `super admin`, `superadmin` or `leader`. |

## 2. The two permission sources

Phantom reads permissions from two different places. Know which place a feature reads.

| Source | What it holds | Who reads it |
|---|---|---|
| Retina ACL (through the ACL cache) | The SEQs of the user's SYSROLEs | `GET /users/permissions`, the route checks, the Action Plan approval checks |
| Casbin (`casbin_rule`) | p rows (role → permission) and g rows (user → role) | `GET /users/by-permission/{id}`, approver lists, `PermissionService` |

Important:

1. Retina is the source of truth for what a user can do.
2. Casbin is a local copy that Phantom uses to find "all users who have permission X".
3. Phantom does not sync casbin from Retina automatically. A SYSROLE in Retina does not create a p row or a g row.
4. If a user has a SEQ in Retina but has no casbin link, the user can use the feature, but the user is not in the approver lists.

## 3. SYSROLE name pattern

The department SYSROLEs use the pattern `Department - Action`.

- Example: `Production Operations - Modify`, `Projects - WO`, `Subsurface Development Area 1 - Approval Action Plan`.
- Phantom reads the part before the first ` - ` as the department.
- Phantom changes two Retina names to the stored department name:
  - `Projects` → `Project`
  - `Operations & Surface Facilities` → `Operation & Surface Facilities`
- Then Phantom applies the custom configuration `users.department_display_name` to get the name that it stores and shows.

Known problem: Retina also has SYSROLEs like `Team Lead - Planning` and `Manager - Project`. Phantom reads `Team Lead` and `Manager` as departments. These values show under division `OTHER` in the picker.

## 4. Actions in the SYSROLE name

| Action | Meaning |
|---|---|
| Read | The user can see the department data. |
| Modify | The user can create, change and delete the department data. |
| Approval | The user can approve the department data. |
| Approval Action Plan | The user can review, approve and reject an action plan (SEQ 154, 156, 161, 162, 163). |
| WO | The user can work on work orders (SEQ 273, 274, 275, 277, 278, 279). |

## 5. How Phantom sets the department at login

Phantom selects one of three paths:

1. **Picker path.** The user is a Super Admin, a Senior Manager or a General Manager, or the user has SYSROLEs in two or more departments. Phantom clears `users.department`. The user selects a department in the picker.
2. **One SYSROLE department.** The user has SYSROLEs in one department only. Phantom stores that department.
3. **No department SYSROLE.** Phantom reads `SUBFUNGSI` from Retina. Phantom maps it with the custom configuration `organization.retina_department_mapping`.

## 6. How Phantom writes casbin rows

| Event | What Phantom writes |
|---|---|
| Admin sets the permissions of a role | Phantom replaces all p rows of that role. |
| Admin adds a role to a user | Phantom adds one g row. |
| Login: the role from the Retina session | Phantom adds one g row if it does not exist. |
| Login: a role exists with the same name as the user's department | Phantom **deletes all g rows of the user** and adds one g row for that role. |
| Picker: the user selects a department | Phantom stores the department. A regulator gets the role `regulator of {department}`, and Phantom replaces all g rows of that user. |
| Phantom creates a regulator role | Phantom copies the p rows from a template role. |

**Warning:** A g row that you add with SQL can disappear at the next login of that user. This occurs when a Phantom role has the same name as the user's department.

## 7. Department and division in the picker

1. Phantom gets the user's departments from the SYSROLEs in the ACL cache.
2. Phantom changes each name with `users.department_display_name`.
3. Phantom finds the division: it looks for an `organizations` row of type `department` with the same name. The division is the `code` of its parent row of type `division`.
4. If Phantom does not find a row, the department goes under division `OTHER`.

To prevent `OTHER`, keep these three names the same:

- the value in `users.department_display_name`,
- the value in `organization.retina_department_mapping`,
- `organizations.name` of the department row.

## 8. Permission IDs that you will use often

| SEQ | Permission | Group |
|---|---|---|
| 128 | Read Custom Configurations | 17 |
| 129 / 130 / 131 | Update / Delete / Create Custom Configurations | 17 |
| 153 / 154 | Read / Modify PHSS Wells | 19 Well Monitoring |
| 155 / 156 | Read / Modify PEP Wells | 19 Well Monitoring |
| 159 | Read Data Config (the minimum for every known user) | 28 |
| 160 | Process Action Plan Request | 29 Action Plan |
| 161 / 162 / 163 | Review / Approve / Reject Action Plan | 30 Action Plan Approval |
| 273 / 274 / 275 | Read / Create / Process Work Order | 31 Work Order |
| 276 / 277 | Approve Work Order Layer 1 / Approve Work Order | 32 Work Order Approval |
| 278 / 279 | Set Approval Flow / Transfer Work Order | 31 Work Order |

An Action Plan approval level approves or rejects with the permission of the source: PHSS 153 or 154, PEP 155 or 156 (PHI-3473). The review step uses SEQ 161, or the SEQ in the custom configuration `action_plan_review_permission_id`.

## 9. Rules for operators

1. Do not change Retina data from Phantom. Ask the R3 team to add a SYSROLE to a user.
2. Run SQL changes on the Phantom database only with a preview first.
3. Do not put a password or a token in a document or a script.
4. After a casbin change, call `GET /users/by-permission/{id}` to check the result.

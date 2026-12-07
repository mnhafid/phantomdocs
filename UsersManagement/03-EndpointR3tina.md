# 03 - Endpoint R3tina: Retina calls and Phantom endpoints

This document lists the Retina endpoints that Phantom calls, and the Phantom endpoints for user management.
Host names are not in this document. The base URLs are in `appsettings.json`, section `R3tinaConfig` and the R3 OAuth section.

## 1. Configuration keys

| Key | Use |
|---|---|
| `AppName` | The SYSNAME of Phantom in Retina. Value: `PHANTOM`. |
| `R3OAuth` / `AuthServerUrl` + `RealmName` | The Retina OAuth server (token, introspect, logout). |
| `R3DataManagement` | The Retina data service (user session, employee, structure, global query). |
| `R3tinaApi` | The Retina API for the organization structure (cascader). |
| `IAM` | `r3tina` = read roles from Retina. Another value = read roles from Aiman. |

## 2. Retina endpoints that Phantom calls

| Retina endpoint | Method | Base | Phantom code | What Phantom gets |
|---|---|---|---|---|
| `{realm}/token` | POST | AuthServerUrl | `R3OAuthService.Login`, refresh | Access token, refresh token, roles in the login response |
| `{realm}/token/introspect` | POST | AuthServerUrl | `R3OAuthService` | Token state |
| `{realm}/logout` | POST | AuthServerUrl | `R3OAuthService` | Ends the Retina session |
| `getUserSessionRest/session/{user}/{AppName}` | GET | R3DataManagement | `R3DataManagementService.GetUserAppData` | The SYSROLEs of the user for PHANTOM, with ACL (SEQ list), and `userInformation` (FUNGSI, SUBFUNGSI) |
| `getEmployeeRest/employee/{userId}` | GET | R3DataManagement | `GetEmployee` | Employee data |
| `getStructuralRest/structural` | GET | R3DataManagement | `GetStructural` | The structure of the user |
| `globalQueryRest/query` | POST | R3DataManagement | `GetGlobalQuery` | Rows from a stored Retina query (by query id) |
| `Lov/GetCascaderPositionByFilter` | GET | R3tinaApi | `GetCascaderHierarchy` | Positions in the organization |
| `Lov/GetR3tinaCascaderRaw` | GET | R3tinaApi | `GetCascaderRaw` | The raw organization tree |
| `Lov/GetR3tinaCascaderFullStructure` | GET | R3tinaApi | `GetCascaderFullStructure` | The full organization tree (used by the organization sync) |

### 2.1 Shape of the user session (roles part)

```json
{
  "role": [
    {
      "sysName": "PHANTOM",
      "sysRole": "Production Operations - Modify",
      "seqrole": "...",
      "company": "...",
      "acl": [
        { "seq": 154, "componentId": "Well Monitoring", "urlPath": "Well Monitoring", "hidden": false }
      ]
    }
  ]
}
```

Phantom uses only the roles with `sysName = PHANTOM`.

### 2.2 Retina tables behind the ACL (Oracle, schema R3TINA)

| Table | Columns | Meaning |
|---|---|---|
| `ROLEACL` | ACLID, SYSNAME, SYSROLE, SEQ_ROLE | One SYSROLE of one application |
| `ACL` | ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE | One permission of that SYSROLE. URLPATH = COMPONENTID = permission group. PAGE = permission name. SEQ = `permissions.id` in Phantom. |

The R3 team changes these tables. Phantom only reads them through the endpoints above.

## 3. Phantom endpoints that call Retina directly

Prefix: `/api/r3`.

| Endpoint | Method | Use |
|---|---|---|
| `/api/r3/oauth/login` | POST | Login (see 02-Flowchart, section 1) |
| `/api/r3/oauth/refresh_token` | POST | New access token. Phantom also writes the ACL cache again. |
| `/api/r3/oauth/introspect` | POST | Check a token |
| `/api/r3/oauth/logout` | POST | Logout |
| `/api/r3/datamanagement/usersession` | GET | The Retina session of the current user |
| `/api/r3/datamanagement/appuserdata` | GET | The application data of the current user |
| `/api/r3/datamanagement/employee/{userId}` | GET | Employee data |
| `/api/r3/datamanagement/structural/{userId}/{structuralType}` | GET | Structure data |
| `/api/r3/datamanagement/globalquery` | POST | Run a Retina global query |
| `/api/r3/datamanagement/cascaderhierarchy`, `cascaderraw`, `cascaderfullstructure` | GET | Organization tree |
| `/api/r3/R3Tenant/getall`, `getallbystructure`, `getroletenantpair` | GET | Tenant data |

## 4. Phantom endpoints for users, roles and permissions

Prefix: `/api/v1`.

| Endpoint | Method | Reads from | Use |
|---|---|---|---|
| `/users/permissions` | GET | ACL cache (Retina SEQs) | The permissions of the current user. The frontend uses this list to show or hide features. |
| `/users/by-permission/{permissionId}` | GET | casbin p rows → g rows → `users` | All active users who have the permission through a Phantom role. Used for approver lists. |
| `/users/me/department/options` | GET | ACL cache, `custom_configurations`, `organizations` | The departments that the user can select, grouped by division |
| `/users/me/department` | POST | ACL cache, `roles`, `casbin_rule` | Store the selected department |
| `/users`, `/users/{id}`, `/users/all` | GET | `users` | User list and details |
| `/users/profile` | GET | `users` | The profile of the current user |
| `/users/{userId}/roles` | GET | casbin g rows | The Phantom roles of a user |
| `/users/{userId}/roles`, `/users/{userId}/roles/{roleId}` | POST | casbin g rows | Add a Phantom role to a user |
| `/users/{id}/role` | POST | `users.role_id`, casbin | Set the main role of a user |
| `/roles/{id}/permissions` | GET | casbin p rows | The permissions of a Phantom role |
| `/roles/{id}/permissions` | POST | casbin p rows | Replace all permissions of a Phantom role |

## 5. Examples

Get the users who have permission 154:

```bash
curl -s "$PHANTOM_API/api/v1/users/by-permission/154" \
  -H "Authorization: Bearer $TOKEN"
```

Get the department options of the current user:

```bash
curl -s "$PHANTOM_API/api/v1/users/me/department/options" \
  -H "Authorization: Bearer $TOKEN"
```

Set the variables `PHANTOM_API` and `TOKEN` in your shell. Do not write a real token in a document.

# 02 - Flowchart: User management in Phantom

The diagrams use Mermaid. Each diagram has a short text explanation.

## 1. Login

```mermaid
flowchart TD
    A[User sends username and password<br/>POST /api/r3/oauth/login] --> B[Phantom sends credentials to Retina OAuth<br/>POST {realm}/token]
    B -->|Fail| X[401 Invalid credentials]
    B -->|OK| C{User has a role for SYSNAME PHANTOM?}
    C -->|No| Y[401 Not authorized for this application]
    C -->|Yes| D[Sync user and role from the login response<br/>users row, g row user to role]
    D --> E[Get the user session from Retina<br/>getUserSessionRest/session/user/PHANTOM]
    E --> F[Write the ACL cache<br/>Redis PHI:RETINA:username]
    F --> G[Store the position name]
    G --> H{Set the department}
    H -->|Super Admin, SM, GM,<br/>or SYSROLEs in 2+ departments| H1[Clear users.department<br/>user must use the picker]
    H -->|SYSROLEs in 1 department| H2[Store that department<br/>through users.department_display_name]
    H -->|No department SYSROLE| H3[Map SUBFUNGSI<br/>through organization.retina_department_mapping]
    H1 --> I
    H2 --> I
    H3 --> I
    I[Settle the regulator role] --> J{A role has the same name<br/>as users.department?}
    J -->|Yes| J1[Delete ALL g rows of the user<br/>Add one g row for that role]
    J -->|No| K
    J1 --> K{User is a regulator?}
    K -->|Yes| K1[Link the user to 'regulator of department'<br/>replaces the g rows again]
    K -->|No| L
    K1 --> L[Log out old sessions, store refresh token]
    L --> M[Return the login response]
```

Notes:

1. Step J deletes g rows that you added by SQL. Add the link again after the user logs in, or change the login code.
2. Step F stores the SEQs of all SYSROLEs of the user. A later request reads the SEQs from the cache, not from Retina.

## 2. Department picker

```mermaid
flowchart TD
    A[Frontend: GET /api/v1/users/me/department/options] --> B[Read SYSROLEs from the ACL cache]
    B --> C[Take the department part of each 'Dept - Action' SYSROLE]
    C --> D[Change the name: alias, then users.department_display_name]
    D --> E{organizations has a department row<br/>with this name and a division parent?}
    E -->|Yes| F[Put the department under the division code<br/>PNP, SSDP, ...]
    E -->|No| G[Put the department under OTHER]
    F --> H[Return the groups]
    G --> H
    H --> I[User selects a department<br/>POST /api/v1/users/me/department]
    I --> J{User can select this department?}
    J -->|No| K[Error: department is not available]
    J -->|Yes| L[Change the name: alias, then users.department_display_name]
    L --> M{User is a regulator?}
    M -->|No| N[Store users.department]
    M -->|Yes| O[Store users.department<br/>Replace the g rows with 'regulator of department']
    N --> P[Clear the ACL cache of the user]
    O --> P
```

## 3. Permission check

```mermaid
flowchart LR
    subgraph Retina ACL
      R1[Request with a session] --> R2[Read SEQs from the ACL cache]
      R2 --> R3{SEQ in the set?}
      R3 -->|Yes| R4[Allow]
      R3 -->|No| R5[Deny]
    end
    subgraph Casbin
      C1[GET /users/by-permission/id] --> C2[p rows with v2 = id → role subjects]
      C2 --> C3[g rows with v1 = role subject → user subjects]
      C3 --> C4[users with status active]
    end
```

The left path decides what the user can do. The right path builds the user lists, for example the approver list.

## 4. Grant a permission to a user (operator procedure)

```mermaid
flowchart TD
    A[Request: user X needs permission N] --> B[Ask the R3 team to add the SYSROLE that has SEQ N]
    B --> C{Must user X show in<br/>GET /users/by-permission/N?}
    C -->|No| D[Done after the next login of user X]
    C -->|Yes| E{A Phantom role with p row N exists?}
    E -->|No| F[Run script 19: roles and p rows from the package]
    E -->|Yes| G
    F --> G[Add the g row: user X → that role<br/>script 20 or script 24]
    G --> H[Check GET /users/by-permission/N]
    H --> I{User X shows?}
    I -->|Yes| J[Done]
    I -->|No, after a login| G
```

# Tickets: `view_only` param on the projects list

Jira: PHI-____ (fill in) · Base: `phi-dev` @ 7658dccd + pull 2026-11-30
Requested: 2026-11-30 — "view is for other department that only have read project permission sequence".

| ID | Title | Size | Blocked by |
|---|---|---|---|
| T-01 | `view_only` query param on `GET /projects` and `GET /projects/list` | S | — |
| T-02 | Let read-only users open a project from the `view_only` list (detail GET) | S | T-01, Q2 |

---

## T-01 — `view_only` query param on the projects list

**Size:** S · **Blocked by:** —

### Context

Today every project read is department-scoped. The list only shows projects whose `department_id` is in the caller's `ActiveDepartments`:

- `src-be/Logics/Services/Projects/ProjectsService.cs:366` — `GetProjectsListAsync` (serves both `GET /api/v1/projects` and `GET /api/v1/projects/list`).
- Same filter on `GetAllProjectsAsync` (`:706`), detail (`:840`), overview cards (`:4324`, `:4353`).

A user in another department (for example Production Operations, SDA 1/2) who holds only the Project **Read** privilege sees no projects. That department has no projects of its own.

Project privileges (Privilege Group 9, Retina ACL `SEQ`, from `docs/organization-structure/PhantomRoles_6Roles.oracle.sql`):

| Category | SEQ |
|---|---|
| View | 37 Read, 46 Get Project Task, 52 Get Project Task BoQ, 101 Read Project Document |
| Modify | 38 Create, 39 Update, 40 Delete, 45 Upload Project Tasks, 50 Create Project Task, 51 Set Project Task BoQ, 53 Submit Project, 54 Project Approval, 59 Cancel Project, 61 Finish Project |

The current user's SEQs come from `IRetinaAclCacheService.GetCurrentUserAclAsync()` (`src-be/Logics/Services/Permissions/IRetinaAclCacheService.cs:37`). On dev, the SEQs come from the `mock_auth_sessions` stage='session' payload.

### Work

1. `src-be/Logics/Services/Projects/ProjectsDto.cs:597` `ProjectFilter`: add
   ```csharp
   [FromQuery(Name = "view_only")]
   public string? ViewOnly { get; set; }
   ```
   Use `string?`, not `bool?` — an empty value on a `bool?` minimal-API binding throws `BadHttpRequestException` (500). Parse with `bool.TryParse`; anything not `true` = off.
2. `ProjectsService.GetProjectsListAsync`: extract the department predicate to a helper, e.g. `ApplyProjectListScope(query, viewOnly, ct)` (keep CC ≤ 15):
   - `view_only` off → current behaviour (own `ActiveDepartments`). No change.
   - `view_only=true` and caller holds SEQ 37 and **no** Project Modify SEQ → drop the department filter. Return projects of **all** departments (see Q1).
   - `view_only=true` and caller does not qualify → keep the current department filter (no error, no widening).
   - ACL cache returns `null` (Retina down) → keep the current department filter.
3. Inject `IRetinaAclCacheService` into `ProjectsService` (check `AppServiceSetup.cs` registration already exists; it does for ActionPlanPhss).
4. Put the SEQ lists in one static class (e.g. `ProjectPrivileges.Read = 37`, `ProjectPrivileges.Modify = [...]`), not magic numbers inline.
5. Writes do not change. They still load through `ActiveDepartments`, so a view-only caller cannot update, submit, approve, cancel, or delete another department's project.
6. Update the endpoint `.WithDescription(...)` for `/projects` and `/projects/list` to document `view_only`.
7. Add a Bruno request with `view_only=true`.

### Acceptance criteria

```gherkin
Given a Production Operations user whose ACL holds SEQ 37 and no Project Modify SEQ
When they call GET /api/v1/projects?view_only=true
Then the list holds projects of other departments (e.g. Project)
And count matches the unscoped total for the same filters

Given the same user
When they call GET /api/v1/projects (no view_only)
Then the result is the same as before this change

Given a Project department user who holds SEQ 37 and SEQ 39
When they call GET /api/v1/projects?view_only=true
Then the result is the same as without view_only (own departments only)

Given a user without SEQ 37
When they call GET /api/v1/projects?view_only=true
Then the result is the same as without view_only

Given view_only=true and the other filters (status, category, search, page, page_size)
When the list is read
Then all other filters and paging still apply

Given a view-only user
When they POST /api/v1/projects/{id} for another department's project
Then the response is 404 as before (no write widening)
```

### Tests

- Unit: the scope helper for the 4 cases above (qualifies / has modify / no read / ACL null). Use the in-memory DB with projects in 2 departments and a mocked `IRetinaAclCacheService`.
- Manual on dev: a Production Operations mock user (patch `mock_auth_sessions` session ACL to SEQ 37 only, then re-login).

### Done

- [ ] Param bound as `string?`, parsed safely.
- [ ] Scope helper extracted; `GetProjectsListAsync` CC ≤ 15.
- [ ] Default behaviour unchanged (existing tests green).
- [ ] Bruno request added.
- [ ] Release log entry if it ships with a release.

---

## T-02 — Let read-only users open a project from the `view_only` list

**Size:** S · **Blocked by:** T-01, Q2

### Context

`GET /api/v1/projects/{projectId}` uses the same department filter (`ProjectsService.cs:840`). After T-01, a view-only user sees a row in the list but gets 404 when they open it. Task, BoQ, and document reads (SEQ 46, 52, 101) have the same problem.

### Work

Apply the same rule (`view_only=true` + SEQ 37 + no Modify SEQ → no department filter) to the detail read, and to the task / BoQ / document GETs the FE opens from the detail page. Read-only routes only; never on writes.

### Acceptance criteria

```gherkin
Given a view-only user and a project of another department
When they call GET /api/v1/projects/{id}?view_only=true
Then they get 200 with the project detail

Given the same user and the same project
When they call any write route on it
Then the response is 404 as before
```

---

## Open questions

- **Q1.** With `view_only=true`, return **all** departments' projects, or **only the other** departments' (exclude the caller's own)? Ticket assumes **all**.
- **Q2.** Does the FE need the detail page (T-02) in this ticket, or only the list?
- **Q3.** Is "no Project Modify SEQ" the right gate? Alternative: any holder of SEQ 37 can use `view_only` (then a Project user could also see other departments). Ticket assumes the strict rule, per "only have read project permission".
- **Q4.** Should each row also return `view_only: true` so the FE hides edit buttons, or does the FE decide from `/users/permissions`?
- **Q5.** Apply the same param to `GET /projects/all` (dropdowns), `/projects/export`, and the overview cards?

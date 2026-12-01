# 19 — Enhancement: permissions 161 / 162 / 163 for `r3test.indana`

- **Ticket / PR:** PHI-2243 (Action Plan approval), no code change
- **Recorded:** 27 Nov 2026
- **Status:** dev done and tested on phantom-api.inproms.com (27 Nov 2026); prod waits for the R3 team (Retina)

## Why

The user asked to give `r3test.indana` (R3 Test indana, Senior Manager, department `Production Operations`) the Action Plan permissions.
Before the change, no role of `r3test.indana` had SEQ 161, 162 or 163. Same case as entry 15 (`r3test.gm`).

## Changes

### Dev (done, 27 Nov 2026)

SEQ 161, 162, 163 added to every role in the 4 `mock_auth_sessions` rows of stage `session`:

| id | username | Roles |
|---|---|---|
| `43225d83-7e09-4afc-a6ca-63ff564526d9` | `r3test.indana` | `Team Member General`, `Subsurface Development Area 1`, `Subsurface Development Area 2` |
| `9276f49f-031d-4204-b311-929edf4cb55d` | `r3test.indana\|regulator of production operations` | `regulator of production operations` |
| `82e09bc7-8167-4ce7-87ea-332f950f4458` | `r3test.indana\|regulator of Subsurface Development Area 1` | `regulator of Subsurface Development Area 1` |
| `256d9aa4-13a2-41e5-b958-cc2f5a2ce596` | `r3test.indana\|regulator of Subsurface Development Area 2` | `regulator of Subsurface Development Area 2` |

The mock uses the `{user}|{role}` row when the user picks one role, and the main row in other cases.
Adding the SEQs to all rows keeps the permissions after a role or department change.

```json
{"COMPONENTID":"PHANTOM_Action_Plan_Approval","URLPATH":"Action Plan Approval","HIDDEN":0,"READONLY":0,"DISABLED":0,"PAGE":"Review Action Plan","SEQ":161}
{"COMPONENTID":"PHANTOM_Action_Plan_Approval","URLPATH":"Action Plan Approval","HIDDEN":0,"READONLY":0,"DISABLED":0,"PAGE":"Approve Action Plan","SEQ":162}
{"COMPONENTID":"PHANTOM_Action_Plan_Approval","URLPATH":"Action Plan Approval","HIDDEN":0,"READONLY":0,"DISABLED":0,"PAGE":"Reject Action Plan","SEQ":163}
```

Backup of the old payloads: session scratchpad `mock_backup_indana/<id>.json` (can be lost when the scratchpad is cleaned).

### Prod (deploy step, R3 team)

Confirm with the business that indana must review / approve / reject Action Plans. If yes, add SEQ 161 / 162 / 163 to indana's role(s) in Retina:

```sql
-- {ACLID} = the EXISTING ROLEACL.ACLID of the role (SELECT ACLID, SYSROLE FROM R3TINA.ROLEACL WHERE SYSNAME = 'PHANTOM').
INSERT INTO R3TINA.ACL (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE) VALUES({ACLID},'Action Plan Approval','Action Plan Approval',0,0,0,161,'Review Action Plan');
INSERT INTO R3TINA.ACL (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE) VALUES({ACLID},'Action Plan Approval','Action Plan Approval',0,0,0,162,'Approve Action Plan');
INSERT INTO R3TINA.ACL (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE) VALUES({ACLID},'Action Plan Approval','Action Plan Approval',0,0,0,163,'Reject Action Plan');
COMMIT;
```

## Verification

1. `r3test.indana` logs out and logs in again (the Redis ACL cache `PHI:RETINA:<user>` refills at login).
2. Set the department again if needed: `POST /api/v1/users/me/department` `{"department":"Production Operations"}`.
3. `GET /api/v1/users/permissions` → keys `"161"`, `"162"`, `"163"`.

## Test result (phantom-api.inproms.com, 27 Nov 2026)

| Call | Result |
|---|---|
| `POST /auth/login` (mock) | 200 |
| `POST /users/me/department` `Production Operations` | 200 |
| `GET /users/permissions` | 153 keys; `161`, `162`, `163` present |

### Well test check (27 Nov 2026, read only)

| Call | Result |
|---|---|
| `GET /my-task-list` → `action_plan_review` | 33 plans, 13 of them `well_test` (3 `on_track`, 10 `delayed`); `action_plan_approval` empty |
| Detail PEP `0112/WO/SDA1/2026` | `waiting_review`; `can_review`, `can_reject`, `can_action` = true |
| Detail PHSS `0014/WO/SDA2/2026` | `waiting_review`; `can_review`, `can_reject`, `can_action` = true |
| Detail PHSS `0015/WO/SDA2/2026` (reject round) | `can_review`, `can_action` = true; `can_reject` = false (correct after a Reject round) |
| Detail PEP `0035/WO/SDA1/2026` (reject round) | same as `0015` |
| List of each well | the row has `can_action = true` |

# 15 — Enhancement: permissions 161 / 162 / 163 for `r3test.gm`

- **Ticket / PR:** PHI-2243 (Action Plan approval), no code change
- **Recorded:** 26 Nov 2026
- **Status:** dev done and tested on phantom-api.inproms.com (26 Nov 2026); prod waits for the R3 team (Retina)

## Why

The tester submitted Action Plan well test `0013/WO/SDA2/2026` (PHSS `1ca314c2-f33a-45cd-a0f2-c9a2a3a50238`) with PIC R3 Test GM.
The plan is `waiting_review`, but the GM dashboard (`/my-task-list` → `action_plan_review`) was empty and `is_can_review` was `false`.

Cause: the review queue shows `waiting_review` plans only to the PO review pool (permission 161). PIC does not put a plan in the queue.
The ACL of `r3test.gm` had 1–159, with no 161 / 162 / 163. Same cause as entry 01 (`r3test.po`).

## Changes

### Dev (done, 26 Nov 2026)

`mock_auth_sessions` id `fc5af4ad-b685-4b25-8e58-0283db4200ef` (`r3test.gm`, stage `session`): SEQ 161, 162, 163 added to all 4 roles:
`Team Member General`, `Production Operations`, `Subsurface Development Area 1`, `Subsurface Development Area 2`.

The GM is a department picker: its ACL is the role named the same as `users.department` (now `Production Operations`).
Adding to every role keeps the permissions after a department switch.

```json
{"COMPONENTID":"PHANTOM_Action_Plan_Approval","URLPATH":"Action Plan Approval","HIDDEN":0,"READONLY":0,"DISABLED":0,"PAGE":"Review Action Plan","SEQ":161}
{"COMPONENTID":"PHANTOM_Action_Plan_Approval","URLPATH":"Action Plan Approval","HIDDEN":0,"READONLY":0,"DISABLED":0,"PAGE":"Approve Action Plan","SEQ":162}
{"COMPONENTID":"PHANTOM_Action_Plan_Approval","URLPATH":"Action Plan Approval","HIDDEN":0,"READONLY":0,"DISABLED":0,"PAGE":"Reject Action Plan","SEQ":163}
```

Backup of the old payload: session scratchpad `mock_backup_gm/fc5af4ad-b685-4b25-8e58-0283db4200ef.json` (can be lost when the scratchpad is cleaned).

### Prod (deploy step, R3 team)

Confirm with the business that the GM is in the PO review pool and is a level approver. If yes, add SEQ 161 / 162 / 163 to the GM's role(s) in Retina:

```sql
-- {ACLID_GM} = the EXISTING ROLEACL.ACLID of the GM's role (SELECT ACLID, SYSROLE FROM R3TINA.ROLEACL WHERE SYSNAME = 'PHANTOM').
INSERT INTO R3TINA.ACL (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE) VALUES({ACLID_GM},'Action Plan Approval','Action Plan Approval',0,0,0,161,'Review Action Plan');
INSERT INTO R3TINA.ACL (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE) VALUES({ACLID_GM},'Action Plan Approval','Action Plan Approval',0,0,0,162,'Approve Action Plan');
INSERT INTO R3TINA.ACL (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE) VALUES({ACLID_GM},'Action Plan Approval','Action Plan Approval',0,0,0,163,'Reject Action Plan');
COMMIT;
```

## Verification

1. `r3test.gm` logs out and logs in again (the Redis ACL cache `PHI:RETINA:<user>` refills at login).
2. `GET /api/v1/users/permissions` → keys `"161"`, `"162"`, `"163"`.
3. `GET /api/v1/my-task-list` → `action_plan_review` has `0013/WO/SDA2/2026`.
4. PHSS list of the well → `is_can_review = true` for that plan.

## Test result (phantom-api.inproms.com, 26 Nov 2026)

Tester: `r3test.gm` (mock login `POST /auth/login`, then `POST /users/me/department` `{"department":"Production Operations"}`).

| Call | Result |
|---|---|
| `GET /users/permissions` | 200; 153 keys; `161`, `162`, `163` present (before login: 150 keys, none of them) |
| `GET /my-task-list` → `action_plan_review` | 200; 30 plans; `0013/WO/SDA2/2026` in `delayed` |
| `GET /well-surveilence/action-plans/phss/1ca314c2-…` | 200; `waiting_review`, `can_review=true`, `can_reject=true` |
| `GET /well-surveilence/0a1e7000-0000-0000-0000-000000000002/action-plans/phss` | 200; `0013/WO/SDA2/2026` `is_can_review=true` |

# 08 — Fix: a well remark is saved with the user who wrote it

- **Ticket / PR:** [PHI-2991](https://digiitphi.atlassian.net/browse/PHI-2991), phantom PR [#1701](https://github.com/oceaninov/phantom/pull/1701), branch `fix/PHI-2991-remark-created-by` (commit `322e3d01`). Bruno: [#280](https://github.com/oceaninov/phi-phantom-collections/pull/280).
- **Recorded:** 16 Dec 2026
- **Status:** PR open. 7 new tests pass; full suite 7148, only the 27 known baseline failures. Curl on a local WebApi with the dev DB passed 16 Dec.

## Why

QA (reopened 14 Dec): every remark from Well Detail > Add Remark had `created_by` = Super Admin. A real login sends the Retina username, not a GUID, and the code then took the oldest user of `users` (Super Admin). Update and delete had the same fault.

## Changes

- Add / Update / Delete remark: `created_by`, `updated_by`, `deleted_by` = the user of the token (by id, or by the Retina login on a live `users` row).
- No `users` row for the caller: **401** "User '<login>' was not found". Nothing is saved.

## FE note

- No request or response field change. Show the message of a 401 as an error toast.

## Data / migration

None. The 32 old remarks on dev keep Super Admin; the real authors are not in this table.

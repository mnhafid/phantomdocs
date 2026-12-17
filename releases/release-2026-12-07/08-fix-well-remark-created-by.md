# 08 — Fix: a well remark is saved with the user who wrote it

- **Ticket / PR:** [PHI-2991](https://digiitphi.atlassian.net/browse/PHI-2991), phantom PR [#1701](https://github.com/oceaninov/phantom/pull/1701), branch `fix/PHI-2991-remark-created-by` (commits `b6160860`, `26349e3e`). Bruno: [#280](https://github.com/oceaninov/phi-phantom-collections/pull/280).
- **Recorded:** 16 Dec 2026
- **Status:** PR open. 17 Dec: review fix pushed (403, not 401; shared `ICurrentUserResolver`). 9 remark tests pass; full suite 7181, only the 27 known baseline failures. Curl on a local WebApi with the dev DB passed 16 Dec and 17 Dec.

## Why

QA (reopened 14 Dec): every remark from Well Detail > Add Remark had `created_by` = Super Admin. A real login sends the Retina username, not a GUID, and the code then took the oldest user of `users` (Super Admin). Update and delete had the same fault.

## Changes

- Add / Update / Delete remark: `created_by`, `updated_by`, `deleted_by` = the user of the token. The service uses the shared `ICurrentUserResolver`: a GUID is `users.id`, else `users.username` or `users.retina_id`; live rows only.
- No live `users` row for the caller: **403** "The current user is not an active Phantom user" (code `01`). Nothing is saved.
- Why 403 and not 401 (review of #1701): the FE axios interceptor logs the user out on any 401.
- When no row has the caller's `retina_id`, `R3ComponentFilter` already answers 401 "User not provisioned for this application" before the endpoint. This fix does not change that.

## FE note

- No request or response field change. Show the message of a 403 as an error toast.

## Data / migration

None. The 32 old remarks on dev keep Super Admin; the real authors are not in this table.

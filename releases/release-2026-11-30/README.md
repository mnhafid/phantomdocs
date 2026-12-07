# Release `release/20261130`

Summary of all code on `oceaninov/phantom` `release/20261130`, made 2 Dec 2026 at `af7fe027`.

- Compared with the common base with `release/20261125`: `d82534ae` (26 Oct).
- 434 commits that are not merges, in 49 changes on the main line. 753 files changed.
- Most of the added lines are seed and data files. The code change is much smaller.
- The tickets and counts come from the commit subjects. Not every diff was read.

## Modules

| Module | Commits | Main changes |
|---|---|---|
| **Work Order** (new module) | 66 | Full module: tables `work_orders`, approvers, PICs, histories, attachments, sequences; PEP and PHSS endpoints; Level 0/1/2 approval; Modify / Reject / Transfer / Disposition; overview cards (TD56); Modify of `request_to` and field (TD55); history and detail fixes (WO-T29 to WO-T31). PHI-2993, 2996, 2997, 3107, 3149, 3153, 3632, 3668 |
| **Production Accounting** | 48 | Network tables and entries, plant filters / network list, daily table, split percent and rollup edges, terminal plants, exports, Production/Send/Receive as a total. PHI-2522 to 2529 |
| **Well Histories** | 33 | Processed table defaults, History modal export with row selection and a chart sheet (PHI-2234, 2238), MTU usage temporarily off, inactive histories |
| **Action Plan** | 32 | Approval schema and migration, SRP/ESP on PEP artificial lift, execution PICs, ESP frequency fix. PHI-2243, 2494, 3141, 3233, 3473 and others |
| **Water Flood** | 23 | Injection well restored as producer, computed Cumulative/Daily Injected, multi-zone producers, detail 400 fixes. PHI-1918, 2133, 2136 |
| **Alert** | 22 | In-app and email notifications for Sprint 2; QA findings TC004, TC013–014, TC029 |
| **LPO Reports** | 16 | Reports, currency conversion, source remarks, submissions, ICF → ICP rename, plant / unit well, submitter position and role, multi-submission export (PR #1611) |
| **Production Report / Production Gain Report** | 22 | Input target, Production Gain report and activity, prices dropped. PHI-2804, 3128 |
| **EUR** (update, export, cumprod, monitoring) | 36 | `approval_route_id` required, reminder hidden while a request is open, automatic `cpid` / decline rate, import rejections as 400. PHI-1919, 1921, 2128, 2131, 2230, 2284, 2288 |
| **Project / Project Tasks / Rebaseline** | 20 | Task filter `/all` (PHI-2264), `allow_reset_boq`, draft and on-hold SPK lines excluded, LPO potential, work type, production impact, simple schedule columns, On Stream rebaseline. PHI-2263, 2267, 3618, 3631 |
| **NWD / Rig** | 4 | Master rigs, `rig_id` on projects, NWD Gantt and export. PHI-2265 |
| **SPK / BOQ / Contract** | 13 | SPK dates within the contract period, value snapshot, remark as `nvarchar(max)`, decimal BOQ quantities, skip schedule refresh when task weights did not change |
| **Highlight / Well Surveillance / Wells** | 21 | QA defects on the well highlight (PHI-1987 to 2007), decline chart, well bulk upload sets PIC, production mode, Submergence / Pump Intake (PHI-2226) |
| **Audit Trail** | 4 | Activity and department columns; Work Order and Production Report modules mapped |
| **Auth / Users / Roles** | 5 | SYSROLE department picker (PHI-2119), users |

## Database

**52 EF migrations**, from `20261026091353_AddInjectionWellProducerReadings` to `20261129155841_AddIsRollupToProductionAccountingNetworkEdges`:

| Group | Count |
|---|---|
| Production Accounting | about 20 |
| LPO | 7 |
| Action Plan | 4 |
| Project | 5 |
| Well and Water Flood | 5 |
| Work Order | 3 |

**Run by hand after the migrations** (`src-be/DataAccess/Database/`):

| Area | Scripts |
|---|---|
| Work Order | `seed_work_order_permissions.sql`, `seed_work_order_config.sql`, `seed_work_order_casbin.sql`, `seed_work_order_notification_templates.sql`, `retina_work_order_roles.oracle.sql` |
| Action Plan | `seed_action_plan_approval.sql`, `seed_action_plan_notification_templates.sql`, `retina_action_plan_approval.oracle.sql`, `patch_action_plan_modify_returned.sql` |
| LPO | `seed_lpo_conversion_rate_config.sql`, `seed_lpo_level_options_config.sql`, `seed_lpo_project_defaults_config.sql`, the LPO SQL migrations |
| Other seeds | `seed_highlight_templates.sql`, `seed_spk_date_within_contract_period_config.sql`, `seed_rebaseline_approval_notification_template.sql` |
| Backfills | `backfill_projects_on_stream_dates.sql`, `backfill_spk_export_value_snapshot.sql`, `fix_spk_snapshot_undo_finish_delta.sql`, `scripts/backfill-audit-trails-activity-action.sql` |

## Not on the branch yet

| PR | Change | Status |
|---|---|---|
| #1613 | Work Order `request_to` may be the requestor department (PHI-3668, cherry-pick of #1614) | Open |
| #1607 | BOQs accept a non-numeric `origin_n…` | Open |

## Watch

- `seed_work_order_config.sql` has an UPDATE that changes "Project" to "Projects" (WO-T34). Dev users have the department "Project", so this breaks the Incoming tab for Projects users. Check the production department name before you run it.
- The new Work Order seqs 273–279 must also be in Retina. Use the PHI-2119 scripts (`docs/PHI-2119-sysrole-department-picker/prod/`), and `prod/17-r3tina-sysroles-data-config.sql` if the SYSROLEs need the Data Config seqs.
- Production permission rows for Work Order: `seed_work_order_permissions.sql` (groups 31 / 32, permissions 273–275, 277–279).

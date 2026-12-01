-- 02 R3TINA preflight (Oracle, READ ONLY). Run before 03/04. Every check must show the stated result.
-- Stop if any check does not match. Nothing here changes data.
SET DEFINE OFF
SET SQLBLANKLINE ON
WHENEVER SQLERROR EXIT SQL.SQLCODE ROLLBACK

-- A. Column types. ROLEACL.ACLID / ACL.ACLID may be NUMBER or VARCHAR2; 03 and 04 quote or leave ACLID to match.
SELECT table_name, column_name, data_type, data_length
FROM all_tab_columns
WHERE owner = 'R3TINA' AND table_name IN ('ROLEACL','ACL')
ORDER BY table_name, column_name;
-- Expect: ROLEACL has ACLID, SYSNAME, SYSROLE, SEQ_ROLE. ACL has ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE.

-- B. The new SYSROLEs must not exist yet (15 package, 5 Action Plan, 5 WO per 10). Expect 0 rows.
SELECT SYSROLE, COUNT(*) AS existing_rows
FROM R3TINA.ROLEACL
WHERE SYSNAME = 'PHANTOM'
  AND SYSROLE IN (
  'Operations & Surface Facilities - Approval',
  'Operations & Surface Facilities - Modify',
  'Operations & Surface Facilities - Read',
  'Production Operations - Approval',
  'Production Operations - Modify',
  'Production Operations - Read',
  'Projects - Approval',
  'Projects - Modify',
  'Projects - Read',
  'Subsurface Development Area 1 - Approval',
  'Subsurface Development Area 1 - Modify',
  'Subsurface Development Area 1 - Read',
  'Subsurface Development Area 2 - Approval',
  'Subsurface Development Area 2 - Modify',
  'Subsurface Development Area 2 - Read',
  'Subsurface Development Area 1 - Approval Action Plan',
  'Subsurface Development Area 2 - Approval Action Plan',
  'Projects - Approval Action Plan',
  'Operations & Surface Facilities - Approval Action Plan',
  'Production Operations - Approval Action Plan',
  'Projects - WO',
  'Operations & Surface Facilities - WO',
  'Production Operations - WO',
  'Subsurface Development Area 1 - WO',
  'Subsurface Development Area 2 - WO'
)
GROUP BY SYSROLE;

-- C. The ACLIDs for the new roles (01-37) must be unused. Expect 0 rows from each query. (18-20 are the Action Plan roles, 23-27 the WO roles per 10.)
-- Replace each {ACLID_nn} with the value from the runbook mapping table before running.
SELECT ACLID, SYSROLE FROM R3TINA.ROLEACL WHERE ACLID IN ({ACLID_01}, {ACLID_02}, {ACLID_03}, {ACLID_04}, {ACLID_05}, {ACLID_06}, {ACLID_07}, {ACLID_08}, {ACLID_09}, {ACLID_10}, {ACLID_11}, {ACLID_12}, {ACLID_13}, {ACLID_14}, {ACLID_15}, {ACLID_16}, {ACLID_17}, {ACLID_18}, {ACLID_19}, {ACLID_20}, {ACLID_21}, {ACLID_22}, {ACLID_23}, {ACLID_24}, {ACLID_25}, {ACLID_26}, {ACLID_27}, {ACLID_28}, {ACLID_29}, {ACLID_30}, {ACLID_31}, {ACLID_32}, {ACLID_33}, {ACLID_34}, {ACLID_35}, {ACLID_36}, {ACLID_37});
SELECT ACLID, SEQ FROM R3TINA.ACL WHERE ACLID IN ({ACLID_01}, {ACLID_02}, {ACLID_03}, {ACLID_04}, {ACLID_05}, {ACLID_06}, {ACLID_07}, {ACLID_08}, {ACLID_09}, {ACLID_10}, {ACLID_11}, {ACLID_12}, {ACLID_13}, {ACLID_14}, {ACLID_15}, {ACLID_16}, {ACLID_17}, {ACLID_18}, {ACLID_19}, {ACLID_20}, {ACLID_21}, {ACLID_22}, {ACLID_23}, {ACLID_24}, {ACLID_25}, {ACLID_26}, {ACLID_27}, {ACLID_28}, {ACLID_29}, {ACLID_30}, {ACLID_31}, {ACLID_32}, {ACLID_33}, {ACLID_34}, {ACLID_35}, {ACLID_36}, {ACLID_37});

-- D. Department names as stored in Retina. Expect one row per department that exists in Retina.
-- Check that 'Subsurface Development Area 1/2' and 'Operations & Surface Facilities' match the CSV spelling exactly.
SELECT DISTINCT SYSROLE FROM R3TINA.ROLEACL
WHERE SYSNAME = 'PHANTOM'
  AND (SYSROLE LIKE 'Projects%' OR SYSROLE LIKE 'Operations%' OR SYSROLE LIKE 'Production%' OR SYSROLE LIKE 'Subsurface%' OR SYSROLE = 'PO')
ORDER BY 1;

-- E. The PO reviewer role (SEQ 161). Confirm which existing SYSROLE the PO users carry in prod ('PO' in dev).
-- 161 goes to 'Production Operations - Approval'. Expect the PO users' SYSROLE to be listed here.
SELECT DISTINCT r.SYSROLE FROM R3TINA.ROLEACL r WHERE r.SYSNAME = 'PHANTOM' AND r.SYSROLE LIKE 'Production%' ORDER BY 1;

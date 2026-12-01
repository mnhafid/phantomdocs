-- 05 R3TINA verify (READ ONLY). Run after 04. Each count must equal the expected count below.
-- The 'ACL' column counts distinct seqs granted per SYSROLE.
SET DEFINE OFF
SET SQLBLANKLINE ON
WHENEVER SQLERROR EXIT SQL.SQLCODE ROLLBACK

SELECT r.SYSROLE, COUNT(DISTINCT a.SEQ) AS granted_seqs, COUNT(r.ACLID) AS roleacl_rows
FROM R3TINA.ROLEACL r
LEFT JOIN R3TINA.ACL a ON a.ACLID = r.ACLID
WHERE r.SYSNAME = 'PHANTOM'
  AND r.SYSROLE IN (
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
  'Subsurface Development Area 2 - Read'
)
GROUP BY r.SYSROLE
ORDER BY r.SYSROLE;

-- Expected granted_seqs (from 10-four-type-sysrole-acl.csv):
  --    38  Operations & Surface Facilities - Approval
  --   125  Operations & Surface Facilities - Modify
  --     35  Operations & Surface Facilities - Read
  --    21  Production Operations - Approval
  --     64  Production Operations - Modify
  --     18  Production Operations - Read
  --    38  Projects - Approval
  --   125  Projects - Modify
  --     35  Projects - Read
  --     4  Subsurface Development Area 1 - Approval
  --       7  Subsurface Development Area 1 - Modify
  --       3  Subsurface Development Area 1 - Read
  --     4  Subsurface Development Area 2 - Approval
  --       7  Subsurface Development Area 2 - Modify
  --       3  Subsurface Development Area 2 - Read

-- Each new SYSROLE must have exactly one ROLEACL row. Expect 0 rows.
SELECT SYSROLE, COUNT(*) FROM R3TINA.ROLEACL WHERE SYSNAME = 'PHANTOM' AND SYSROLE IN (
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
  'Subsurface Development Area 2 - Read'
) GROUP BY SYSROLE HAVING COUNT(*) <> 1;

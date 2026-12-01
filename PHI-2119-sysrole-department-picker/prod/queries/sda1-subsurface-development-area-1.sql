-- READ ONLY. Source: R3TINA.ROLEACL + R3TINA.ACL (PHANTOM).
-- Department: Subsurface Development Area 1
-- Part 1: live ACL seqs per SYSROLE.
-- Part 2: expected seqs from 10-four-type-sysrole-acl.csv (three types, no Admin).
-- Part 3: rows expected but missing in R3TINA.
-- Part 4: rows in R3TINA but not expected.
-- Run only in an approved environment. Nothing here changes data.
SET DEFINE OFF
SET SQLBLANKLINE ON
SET PAGESIZE 200
SET LINESIZE 200

-- Part 1: live
SELECT ra.SYSROLE, a.SEQ, a.COMPONENTID, a.URLPATH, a.PAGE
  FROM R3TINA.ROLEACL ra
  JOIN R3TINA.ACL a ON a.ACLID = ra.ACLID
 WHERE ra.SYSNAME = 'PHANTOM'
   AND ra.SYSROLE IN (
    'Subsurface Development Area 1 - Read',
    'Subsurface Development Area 1 - Modify',
    'Subsurface Development Area 1 - Approval'
  )
 ORDER BY ra.SYSROLE, a.SEQ;

-- Part 2 + 3: expected but missing in R3TINA
WITH expected(sysrole, seq) AS (
  SELECT 'Subsurface Development Area 1 - Approval', 137 FROM dual UNION ALL
  SELECT 'Subsurface Development Area 1 - Approval', 153 FROM dual UNION ALL
  SELECT 'Subsurface Development Area 1 - Approval', 162 FROM dual UNION ALL
  SELECT 'Subsurface Development Area 1 - Approval', 163 FROM dual UNION ALL
  SELECT 'Subsurface Development Area 1 - Modify', 137 FROM dual UNION ALL
  SELECT 'Subsurface Development Area 1 - Modify', 139 FROM dual UNION ALL
  SELECT 'Subsurface Development Area 1 - Modify', 153 FROM dual UNION ALL
  SELECT 'Subsurface Development Area 1 - Modify', 154 FROM dual UNION ALL
  SELECT 'Subsurface Development Area 1 - Read', 137 FROM dual UNION ALL
  SELECT 'Subsurface Development Area 1 - Read', 153 FROM dual
)
SELECT e.sysrole, e.seq FROM expected e
MINUS
SELECT ra.SYSROLE, a.SEQ
  FROM R3TINA.ROLEACL ra
  JOIN R3TINA.ACL a ON a.ACLID = ra.ACLID
 WHERE ra.SYSNAME = 'PHANTOM'
   AND ra.SYSROLE IN (
    'Subsurface Development Area 1 - Read',
    'Subsurface Development Area 1 - Modify',
    'Subsurface Development Area 1 - Approval'
  )
 ORDER BY 1, 2;

-- Part 4: in R3TINA but not expected
WITH expected(sysrole, seq) AS (
  SELECT 'Subsurface Development Area 1 - Approval', 137 FROM dual UNION ALL
  SELECT 'Subsurface Development Area 1 - Approval', 153 FROM dual UNION ALL
  SELECT 'Subsurface Development Area 1 - Approval', 162 FROM dual UNION ALL
  SELECT 'Subsurface Development Area 1 - Approval', 163 FROM dual UNION ALL
  SELECT 'Subsurface Development Area 1 - Modify', 137 FROM dual UNION ALL
  SELECT 'Subsurface Development Area 1 - Modify', 139 FROM dual UNION ALL
  SELECT 'Subsurface Development Area 1 - Modify', 153 FROM dual UNION ALL
  SELECT 'Subsurface Development Area 1 - Modify', 154 FROM dual UNION ALL
  SELECT 'Subsurface Development Area 1 - Read', 137 FROM dual UNION ALL
  SELECT 'Subsurface Development Area 1 - Read', 153 FROM dual
)
SELECT ra.SYSROLE, a.SEQ
  FROM R3TINA.ROLEACL ra
  JOIN R3TINA.ACL a ON a.ACLID = ra.ACLID
 WHERE ra.SYSNAME = 'PHANTOM'
   AND ra.SYSROLE IN (
    'Subsurface Development Area 1 - Read',
    'Subsurface Development Area 1 - Modify',
    'Subsurface Development Area 1 - Approval'
  )
MINUS
SELECT e.sysrole, e.seq FROM expected e
 ORDER BY 1, 2;

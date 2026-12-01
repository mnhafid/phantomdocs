-- READ ONLY. Source: R3TINA.ROLEACL + R3TINA.ACL (PHANTOM).
-- Department: Production Operations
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
    'Production Operations - Read',
    'Production Operations - Modify',
    'Production Operations - Approval'
  )
 ORDER BY ra.SYSROLE, a.SEQ;

-- Part 2 + 3: expected but missing in R3TINA
WITH expected(sysrole, seq) AS (
  SELECT 'Production Operations - Approval', 11 FROM dual UNION ALL
  SELECT 'Production Operations - Approval', 15 FROM dual UNION ALL
  SELECT 'Production Operations - Approval', 19 FROM dual UNION ALL
  SELECT 'Production Operations - Approval', 23 FROM dual UNION ALL
  SELECT 'Production Operations - Approval', 27 FROM dual UNION ALL
  SELECT 'Production Operations - Approval', 32 FROM dual UNION ALL
  SELECT 'Production Operations - Approval', 33 FROM dual UNION ALL
  SELECT 'Production Operations - Approval', 41 FROM dual UNION ALL
  SELECT 'Production Operations - Approval', 58 FROM dual UNION ALL
  SELECT 'Production Operations - Approval', 63 FROM dual UNION ALL
  SELECT 'Production Operations - Approval', 68 FROM dual UNION ALL
  SELECT 'Production Operations - Approval', 70 FROM dual UNION ALL
  SELECT 'Production Operations - Approval', 97 FROM dual UNION ALL
  SELECT 'Production Operations - Approval', 105 FROM dual UNION ALL
  SELECT 'Production Operations - Approval', 109 FROM dual UNION ALL
  SELECT 'Production Operations - Approval', 125 FROM dual UNION ALL
  SELECT 'Production Operations - Approval', 133 FROM dual UNION ALL
  SELECT 'Production Operations - Approval', 137 FROM dual UNION ALL
  SELECT 'Production Operations - Approval', 153 FROM dual UNION ALL
  SELECT 'Production Operations - Approval', 155 FROM dual UNION ALL
  SELECT 'Production Operations - Approval', 161 FROM dual UNION ALL
  SELECT 'Production Operations - Modify', 11 FROM dual UNION ALL
  SELECT 'Production Operations - Modify', 12 FROM dual UNION ALL
  SELECT 'Production Operations - Modify', 13 FROM dual UNION ALL
  SELECT 'Production Operations - Modify', 14 FROM dual UNION ALL
  SELECT 'Production Operations - Modify', 15 FROM dual UNION ALL
  SELECT 'Production Operations - Modify', 16 FROM dual UNION ALL
  SELECT 'Production Operations - Modify', 17 FROM dual UNION ALL
  SELECT 'Production Operations - Modify', 18 FROM dual UNION ALL
  SELECT 'Production Operations - Modify', 19 FROM dual UNION ALL
  SELECT 'Production Operations - Modify', 20 FROM dual UNION ALL
  SELECT 'Production Operations - Modify', 21 FROM dual UNION ALL
  SELECT 'Production Operations - Modify', 22 FROM dual UNION ALL
  SELECT 'Production Operations - Modify', 23 FROM dual UNION ALL
  SELECT 'Production Operations - Modify', 24 FROM dual UNION ALL
  SELECT 'Production Operations - Modify', 25 FROM dual UNION ALL
  SELECT 'Production Operations - Modify', 26 FROM dual UNION ALL
  SELECT 'Production Operations - Modify', 27 FROM dual UNION ALL
  SELECT 'Production Operations - Modify', 28 FROM dual UNION ALL
  SELECT 'Production Operations - Modify', 29 FROM dual UNION ALL
  SELECT 'Production Operations - Modify', 30 FROM dual UNION ALL
  SELECT 'Production Operations - Modify', 31 FROM dual UNION ALL
  SELECT 'Production Operations - Modify', 32 FROM dual UNION ALL
  SELECT 'Production Operations - Modify', 33 FROM dual UNION ALL
  SELECT 'Production Operations - Modify', 34 FROM dual UNION ALL
  SELECT 'Production Operations - Modify', 35 FROM dual UNION ALL
  SELECT 'Production Operations - Modify', 36 FROM dual UNION ALL
  SELECT 'Production Operations - Modify', 41 FROM dual UNION ALL
  SELECT 'Production Operations - Modify', 42 FROM dual UNION ALL
  SELECT 'Production Operations - Modify', 43 FROM dual UNION ALL
  SELECT 'Production Operations - Modify', 44 FROM dual UNION ALL
  SELECT 'Production Operations - Modify', 57 FROM dual UNION ALL
  SELECT 'Production Operations - Modify', 60 FROM dual UNION ALL
  SELECT 'Production Operations - Modify', 62 FROM dual UNION ALL
  SELECT 'Production Operations - Modify', 64 FROM dual UNION ALL
  SELECT 'Production Operations - Modify', 65 FROM dual UNION ALL
  SELECT 'Production Operations - Modify', 66 FROM dual UNION ALL
  SELECT 'Production Operations - Modify', 67 FROM dual UNION ALL
  SELECT 'Production Operations - Modify', 68 FROM dual UNION ALL
  SELECT 'Production Operations - Modify', 69 FROM dual UNION ALL
  SELECT 'Production Operations - Modify', 87 FROM dual UNION ALL
  SELECT 'Production Operations - Modify', 96 FROM dual UNION ALL
  SELECT 'Production Operations - Modify', 97 FROM dual UNION ALL
  SELECT 'Production Operations - Modify', 98 FROM dual UNION ALL
  SELECT 'Production Operations - Modify', 99 FROM dual UNION ALL
  SELECT 'Production Operations - Modify', 104 FROM dual UNION ALL
  SELECT 'Production Operations - Modify', 105 FROM dual UNION ALL
  SELECT 'Production Operations - Modify', 106 FROM dual UNION ALL
  SELECT 'Production Operations - Modify', 107 FROM dual UNION ALL
  SELECT 'Production Operations - Modify', 108 FROM dual UNION ALL
  SELECT 'Production Operations - Modify', 109 FROM dual UNION ALL
  SELECT 'Production Operations - Modify', 110 FROM dual UNION ALL
  SELECT 'Production Operations - Modify', 111 FROM dual UNION ALL
  SELECT 'Production Operations - Modify', 124 FROM dual UNION ALL
  SELECT 'Production Operations - Modify', 125 FROM dual UNION ALL
  SELECT 'Production Operations - Modify', 126 FROM dual UNION ALL
  SELECT 'Production Operations - Modify', 132 FROM dual UNION ALL
  SELECT 'Production Operations - Modify', 133 FROM dual UNION ALL
  SELECT 'Production Operations - Modify', 134 FROM dual UNION ALL
  SELECT 'Production Operations - Modify', 137 FROM dual UNION ALL
  SELECT 'Production Operations - Modify', 153 FROM dual UNION ALL
  SELECT 'Production Operations - Modify', 155 FROM dual UNION ALL
  SELECT 'Production Operations - Read', 11 FROM dual UNION ALL
  SELECT 'Production Operations - Read', 15 FROM dual UNION ALL
  SELECT 'Production Operations - Read', 19 FROM dual UNION ALL
  SELECT 'Production Operations - Read', 23 FROM dual UNION ALL
  SELECT 'Production Operations - Read', 27 FROM dual UNION ALL
  SELECT 'Production Operations - Read', 32 FROM dual UNION ALL
  SELECT 'Production Operations - Read', 33 FROM dual UNION ALL
  SELECT 'Production Operations - Read', 41 FROM dual UNION ALL
  SELECT 'Production Operations - Read', 68 FROM dual UNION ALL
  SELECT 'Production Operations - Read', 97 FROM dual UNION ALL
  SELECT 'Production Operations - Read', 105 FROM dual UNION ALL
  SELECT 'Production Operations - Read', 109 FROM dual UNION ALL
  SELECT 'Production Operations - Read', 125 FROM dual UNION ALL
  SELECT 'Production Operations - Read', 133 FROM dual UNION ALL
  SELECT 'Production Operations - Read', 137 FROM dual UNION ALL
  SELECT 'Production Operations - Read', 153 FROM dual UNION ALL
  SELECT 'Production Operations - Read', 155 FROM dual
)
SELECT e.sysrole, e.seq FROM expected e
MINUS
SELECT ra.SYSROLE, a.SEQ
  FROM R3TINA.ROLEACL ra
  JOIN R3TINA.ACL a ON a.ACLID = ra.ACLID
 WHERE ra.SYSNAME = 'PHANTOM'
   AND ra.SYSROLE IN (
    'Production Operations - Read',
    'Production Operations - Modify',
    'Production Operations - Approval'
  )
 ORDER BY 1, 2;

-- Part 4: in R3TINA but not expected
WITH expected(sysrole, seq) AS (
  SELECT 'Production Operations - Approval', 11 FROM dual UNION ALL
  SELECT 'Production Operations - Approval', 15 FROM dual UNION ALL
  SELECT 'Production Operations - Approval', 19 FROM dual UNION ALL
  SELECT 'Production Operations - Approval', 23 FROM dual UNION ALL
  SELECT 'Production Operations - Approval', 27 FROM dual UNION ALL
  SELECT 'Production Operations - Approval', 32 FROM dual UNION ALL
  SELECT 'Production Operations - Approval', 33 FROM dual UNION ALL
  SELECT 'Production Operations - Approval', 41 FROM dual UNION ALL
  SELECT 'Production Operations - Approval', 58 FROM dual UNION ALL
  SELECT 'Production Operations - Approval', 63 FROM dual UNION ALL
  SELECT 'Production Operations - Approval', 68 FROM dual UNION ALL
  SELECT 'Production Operations - Approval', 70 FROM dual UNION ALL
  SELECT 'Production Operations - Approval', 97 FROM dual UNION ALL
  SELECT 'Production Operations - Approval', 105 FROM dual UNION ALL
  SELECT 'Production Operations - Approval', 109 FROM dual UNION ALL
  SELECT 'Production Operations - Approval', 125 FROM dual UNION ALL
  SELECT 'Production Operations - Approval', 133 FROM dual UNION ALL
  SELECT 'Production Operations - Approval', 137 FROM dual UNION ALL
  SELECT 'Production Operations - Approval', 153 FROM dual UNION ALL
  SELECT 'Production Operations - Approval', 155 FROM dual UNION ALL
  SELECT 'Production Operations - Approval', 161 FROM dual UNION ALL
  SELECT 'Production Operations - Modify', 11 FROM dual UNION ALL
  SELECT 'Production Operations - Modify', 12 FROM dual UNION ALL
  SELECT 'Production Operations - Modify', 13 FROM dual UNION ALL
  SELECT 'Production Operations - Modify', 14 FROM dual UNION ALL
  SELECT 'Production Operations - Modify', 15 FROM dual UNION ALL
  SELECT 'Production Operations - Modify', 16 FROM dual UNION ALL
  SELECT 'Production Operations - Modify', 17 FROM dual UNION ALL
  SELECT 'Production Operations - Modify', 18 FROM dual UNION ALL
  SELECT 'Production Operations - Modify', 19 FROM dual UNION ALL
  SELECT 'Production Operations - Modify', 20 FROM dual UNION ALL
  SELECT 'Production Operations - Modify', 21 FROM dual UNION ALL
  SELECT 'Production Operations - Modify', 22 FROM dual UNION ALL
  SELECT 'Production Operations - Modify', 23 FROM dual UNION ALL
  SELECT 'Production Operations - Modify', 24 FROM dual UNION ALL
  SELECT 'Production Operations - Modify', 25 FROM dual UNION ALL
  SELECT 'Production Operations - Modify', 26 FROM dual UNION ALL
  SELECT 'Production Operations - Modify', 27 FROM dual UNION ALL
  SELECT 'Production Operations - Modify', 28 FROM dual UNION ALL
  SELECT 'Production Operations - Modify', 29 FROM dual UNION ALL
  SELECT 'Production Operations - Modify', 30 FROM dual UNION ALL
  SELECT 'Production Operations - Modify', 31 FROM dual UNION ALL
  SELECT 'Production Operations - Modify', 32 FROM dual UNION ALL
  SELECT 'Production Operations - Modify', 33 FROM dual UNION ALL
  SELECT 'Production Operations - Modify', 34 FROM dual UNION ALL
  SELECT 'Production Operations - Modify', 35 FROM dual UNION ALL
  SELECT 'Production Operations - Modify', 36 FROM dual UNION ALL
  SELECT 'Production Operations - Modify', 41 FROM dual UNION ALL
  SELECT 'Production Operations - Modify', 42 FROM dual UNION ALL
  SELECT 'Production Operations - Modify', 43 FROM dual UNION ALL
  SELECT 'Production Operations - Modify', 44 FROM dual UNION ALL
  SELECT 'Production Operations - Modify', 57 FROM dual UNION ALL
  SELECT 'Production Operations - Modify', 60 FROM dual UNION ALL
  SELECT 'Production Operations - Modify', 62 FROM dual UNION ALL
  SELECT 'Production Operations - Modify', 64 FROM dual UNION ALL
  SELECT 'Production Operations - Modify', 65 FROM dual UNION ALL
  SELECT 'Production Operations - Modify', 66 FROM dual UNION ALL
  SELECT 'Production Operations - Modify', 67 FROM dual UNION ALL
  SELECT 'Production Operations - Modify', 68 FROM dual UNION ALL
  SELECT 'Production Operations - Modify', 69 FROM dual UNION ALL
  SELECT 'Production Operations - Modify', 87 FROM dual UNION ALL
  SELECT 'Production Operations - Modify', 96 FROM dual UNION ALL
  SELECT 'Production Operations - Modify', 97 FROM dual UNION ALL
  SELECT 'Production Operations - Modify', 98 FROM dual UNION ALL
  SELECT 'Production Operations - Modify', 99 FROM dual UNION ALL
  SELECT 'Production Operations - Modify', 104 FROM dual UNION ALL
  SELECT 'Production Operations - Modify', 105 FROM dual UNION ALL
  SELECT 'Production Operations - Modify', 106 FROM dual UNION ALL
  SELECT 'Production Operations - Modify', 107 FROM dual UNION ALL
  SELECT 'Production Operations - Modify', 108 FROM dual UNION ALL
  SELECT 'Production Operations - Modify', 109 FROM dual UNION ALL
  SELECT 'Production Operations - Modify', 110 FROM dual UNION ALL
  SELECT 'Production Operations - Modify', 111 FROM dual UNION ALL
  SELECT 'Production Operations - Modify', 124 FROM dual UNION ALL
  SELECT 'Production Operations - Modify', 125 FROM dual UNION ALL
  SELECT 'Production Operations - Modify', 126 FROM dual UNION ALL
  SELECT 'Production Operations - Modify', 132 FROM dual UNION ALL
  SELECT 'Production Operations - Modify', 133 FROM dual UNION ALL
  SELECT 'Production Operations - Modify', 134 FROM dual UNION ALL
  SELECT 'Production Operations - Modify', 137 FROM dual UNION ALL
  SELECT 'Production Operations - Modify', 153 FROM dual UNION ALL
  SELECT 'Production Operations - Modify', 155 FROM dual UNION ALL
  SELECT 'Production Operations - Read', 11 FROM dual UNION ALL
  SELECT 'Production Operations - Read', 15 FROM dual UNION ALL
  SELECT 'Production Operations - Read', 19 FROM dual UNION ALL
  SELECT 'Production Operations - Read', 23 FROM dual UNION ALL
  SELECT 'Production Operations - Read', 27 FROM dual UNION ALL
  SELECT 'Production Operations - Read', 32 FROM dual UNION ALL
  SELECT 'Production Operations - Read', 33 FROM dual UNION ALL
  SELECT 'Production Operations - Read', 41 FROM dual UNION ALL
  SELECT 'Production Operations - Read', 68 FROM dual UNION ALL
  SELECT 'Production Operations - Read', 97 FROM dual UNION ALL
  SELECT 'Production Operations - Read', 105 FROM dual UNION ALL
  SELECT 'Production Operations - Read', 109 FROM dual UNION ALL
  SELECT 'Production Operations - Read', 125 FROM dual UNION ALL
  SELECT 'Production Operations - Read', 133 FROM dual UNION ALL
  SELECT 'Production Operations - Read', 137 FROM dual UNION ALL
  SELECT 'Production Operations - Read', 153 FROM dual UNION ALL
  SELECT 'Production Operations - Read', 155 FROM dual
)
SELECT ra.SYSROLE, a.SEQ
  FROM R3TINA.ROLEACL ra
  JOIN R3TINA.ACL a ON a.ACLID = ra.ACLID
 WHERE ra.SYSNAME = 'PHANTOM'
   AND ra.SYSROLE IN (
    'Production Operations - Read',
    'Production Operations - Modify',
    'Production Operations - Approval'
  )
MINUS
SELECT e.sysrole, e.seq FROM expected e
 ORDER BY 1, 2;

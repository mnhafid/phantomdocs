-- READ ONLY. Source: R3TINA.ROLEACL + R3TINA.ACL (PHANTOM).
-- Department: Projects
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
    'Projects - Read',
    'Projects - Modify',
    'Projects - Approval'
  )
 ORDER BY ra.SYSROLE, a.SEQ;

-- Part 2 + 3: expected but missing in R3TINA
WITH expected(sysrole, seq) AS (
  SELECT 'Projects - Approval', 11 FROM dual UNION ALL
  SELECT 'Projects - Approval', 15 FROM dual UNION ALL
  SELECT 'Projects - Approval', 19 FROM dual UNION ALL
  SELECT 'Projects - Approval', 23 FROM dual UNION ALL
  SELECT 'Projects - Approval', 27 FROM dual UNION ALL
  SELECT 'Projects - Approval', 32 FROM dual UNION ALL
  SELECT 'Projects - Approval', 33 FROM dual UNION ALL
  SELECT 'Projects - Approval', 37 FROM dual UNION ALL
  SELECT 'Projects - Approval', 41 FROM dual UNION ALL
  SELECT 'Projects - Approval', 46 FROM dual UNION ALL
  SELECT 'Projects - Approval', 52 FROM dual UNION ALL
  SELECT 'Projects - Approval', 54 FROM dual UNION ALL
  SELECT 'Projects - Approval', 55 FROM dual UNION ALL
  SELECT 'Projects - Approval', 58 FROM dual UNION ALL
  SELECT 'Projects - Approval', 63 FROM dual UNION ALL
  SELECT 'Projects - Approval', 68 FROM dual UNION ALL
  SELECT 'Projects - Approval', 70 FROM dual UNION ALL
  SELECT 'Projects - Approval', 71 FROM dual UNION ALL
  SELECT 'Projects - Approval', 75 FROM dual UNION ALL
  SELECT 'Projects - Approval', 79 FROM dual UNION ALL
  SELECT 'Projects - Approval', 85 FROM dual UNION ALL
  SELECT 'Projects - Approval', 88 FROM dual UNION ALL
  SELECT 'Projects - Approval', 92 FROM dual UNION ALL
  SELECT 'Projects - Approval', 97 FROM dual UNION ALL
  SELECT 'Projects - Approval', 101 FROM dual UNION ALL
  SELECT 'Projects - Approval', 105 FROM dual UNION ALL
  SELECT 'Projects - Approval', 109 FROM dual UNION ALL
  SELECT 'Projects - Approval', 114 FROM dual UNION ALL
  SELECT 'Projects - Approval', 125 FROM dual UNION ALL
  SELECT 'Projects - Approval', 133 FROM dual UNION ALL
  SELECT 'Projects - Approval', 135 FROM dual UNION ALL
  SELECT 'Projects - Approval', 137 FROM dual UNION ALL
  SELECT 'Projects - Approval', 145 FROM dual UNION ALL
  SELECT 'Projects - Approval', 147 FROM dual UNION ALL
  SELECT 'Projects - Approval', 149 FROM dual UNION ALL
  SELECT 'Projects - Approval', 151 FROM dual UNION ALL
  SELECT 'Projects - Approval', 153 FROM dual UNION ALL
  SELECT 'Projects - Approval', 155 FROM dual UNION ALL
  SELECT 'Projects - Modify', 11 FROM dual UNION ALL
  SELECT 'Projects - Modify', 12 FROM dual UNION ALL
  SELECT 'Projects - Modify', 13 FROM dual UNION ALL
  SELECT 'Projects - Modify', 14 FROM dual UNION ALL
  SELECT 'Projects - Modify', 15 FROM dual UNION ALL
  SELECT 'Projects - Modify', 16 FROM dual UNION ALL
  SELECT 'Projects - Modify', 17 FROM dual UNION ALL
  SELECT 'Projects - Modify', 18 FROM dual UNION ALL
  SELECT 'Projects - Modify', 19 FROM dual UNION ALL
  SELECT 'Projects - Modify', 20 FROM dual UNION ALL
  SELECT 'Projects - Modify', 21 FROM dual UNION ALL
  SELECT 'Projects - Modify', 22 FROM dual UNION ALL
  SELECT 'Projects - Modify', 23 FROM dual UNION ALL
  SELECT 'Projects - Modify', 24 FROM dual UNION ALL
  SELECT 'Projects - Modify', 25 FROM dual UNION ALL
  SELECT 'Projects - Modify', 26 FROM dual UNION ALL
  SELECT 'Projects - Modify', 27 FROM dual UNION ALL
  SELECT 'Projects - Modify', 28 FROM dual UNION ALL
  SELECT 'Projects - Modify', 29 FROM dual UNION ALL
  SELECT 'Projects - Modify', 30 FROM dual UNION ALL
  SELECT 'Projects - Modify', 31 FROM dual UNION ALL
  SELECT 'Projects - Modify', 32 FROM dual UNION ALL
  SELECT 'Projects - Modify', 33 FROM dual UNION ALL
  SELECT 'Projects - Modify', 34 FROM dual UNION ALL
  SELECT 'Projects - Modify', 35 FROM dual UNION ALL
  SELECT 'Projects - Modify', 36 FROM dual UNION ALL
  SELECT 'Projects - Modify', 37 FROM dual UNION ALL
  SELECT 'Projects - Modify', 38 FROM dual UNION ALL
  SELECT 'Projects - Modify', 39 FROM dual UNION ALL
  SELECT 'Projects - Modify', 40 FROM dual UNION ALL
  SELECT 'Projects - Modify', 41 FROM dual UNION ALL
  SELECT 'Projects - Modify', 42 FROM dual UNION ALL
  SELECT 'Projects - Modify', 43 FROM dual UNION ALL
  SELECT 'Projects - Modify', 44 FROM dual UNION ALL
  SELECT 'Projects - Modify', 45 FROM dual UNION ALL
  SELECT 'Projects - Modify', 46 FROM dual UNION ALL
  SELECT 'Projects - Modify', 47 FROM dual UNION ALL
  SELECT 'Projects - Modify', 48 FROM dual UNION ALL
  SELECT 'Projects - Modify', 49 FROM dual UNION ALL
  SELECT 'Projects - Modify', 50 FROM dual UNION ALL
  SELECT 'Projects - Modify', 51 FROM dual UNION ALL
  SELECT 'Projects - Modify', 52 FROM dual UNION ALL
  SELECT 'Projects - Modify', 53 FROM dual UNION ALL
  SELECT 'Projects - Modify', 55 FROM dual UNION ALL
  SELECT 'Projects - Modify', 56 FROM dual UNION ALL
  SELECT 'Projects - Modify', 57 FROM dual UNION ALL
  SELECT 'Projects - Modify', 59 FROM dual UNION ALL
  SELECT 'Projects - Modify', 60 FROM dual UNION ALL
  SELECT 'Projects - Modify', 61 FROM dual UNION ALL
  SELECT 'Projects - Modify', 62 FROM dual UNION ALL
  SELECT 'Projects - Modify', 64 FROM dual UNION ALL
  SELECT 'Projects - Modify', 65 FROM dual UNION ALL
  SELECT 'Projects - Modify', 66 FROM dual UNION ALL
  SELECT 'Projects - Modify', 67 FROM dual UNION ALL
  SELECT 'Projects - Modify', 68 FROM dual UNION ALL
  SELECT 'Projects - Modify', 69 FROM dual UNION ALL
  SELECT 'Projects - Modify', 71 FROM dual UNION ALL
  SELECT 'Projects - Modify', 72 FROM dual UNION ALL
  SELECT 'Projects - Modify', 73 FROM dual UNION ALL
  SELECT 'Projects - Modify', 74 FROM dual UNION ALL
  SELECT 'Projects - Modify', 75 FROM dual UNION ALL
  SELECT 'Projects - Modify', 76 FROM dual UNION ALL
  SELECT 'Projects - Modify', 77 FROM dual UNION ALL
  SELECT 'Projects - Modify', 78 FROM dual UNION ALL
  SELECT 'Projects - Modify', 79 FROM dual UNION ALL
  SELECT 'Projects - Modify', 80 FROM dual UNION ALL
  SELECT 'Projects - Modify', 81 FROM dual UNION ALL
  SELECT 'Projects - Modify', 82 FROM dual UNION ALL
  SELECT 'Projects - Modify', 83 FROM dual UNION ALL
  SELECT 'Projects - Modify', 84 FROM dual UNION ALL
  SELECT 'Projects - Modify', 85 FROM dual UNION ALL
  SELECT 'Projects - Modify', 86 FROM dual UNION ALL
  SELECT 'Projects - Modify', 87 FROM dual UNION ALL
  SELECT 'Projects - Modify', 88 FROM dual UNION ALL
  SELECT 'Projects - Modify', 89 FROM dual UNION ALL
  SELECT 'Projects - Modify', 90 FROM dual UNION ALL
  SELECT 'Projects - Modify', 91 FROM dual UNION ALL
  SELECT 'Projects - Modify', 92 FROM dual UNION ALL
  SELECT 'Projects - Modify', 93 FROM dual UNION ALL
  SELECT 'Projects - Modify', 94 FROM dual UNION ALL
  SELECT 'Projects - Modify', 95 FROM dual UNION ALL
  SELECT 'Projects - Modify', 96 FROM dual UNION ALL
  SELECT 'Projects - Modify', 97 FROM dual UNION ALL
  SELECT 'Projects - Modify', 98 FROM dual UNION ALL
  SELECT 'Projects - Modify', 99 FROM dual UNION ALL
  SELECT 'Projects - Modify', 100 FROM dual UNION ALL
  SELECT 'Projects - Modify', 101 FROM dual UNION ALL
  SELECT 'Projects - Modify', 102 FROM dual UNION ALL
  SELECT 'Projects - Modify', 103 FROM dual UNION ALL
  SELECT 'Projects - Modify', 104 FROM dual UNION ALL
  SELECT 'Projects - Modify', 105 FROM dual UNION ALL
  SELECT 'Projects - Modify', 106 FROM dual UNION ALL
  SELECT 'Projects - Modify', 107 FROM dual UNION ALL
  SELECT 'Projects - Modify', 108 FROM dual UNION ALL
  SELECT 'Projects - Modify', 109 FROM dual UNION ALL
  SELECT 'Projects - Modify', 110 FROM dual UNION ALL
  SELECT 'Projects - Modify', 111 FROM dual UNION ALL
  SELECT 'Projects - Modify', 112 FROM dual UNION ALL
  SELECT 'Projects - Modify', 113 FROM dual UNION ALL
  SELECT 'Projects - Modify', 114 FROM dual UNION ALL
  SELECT 'Projects - Modify', 115 FROM dual UNION ALL
  SELECT 'Projects - Modify', 116 FROM dual UNION ALL
  SELECT 'Projects - Modify', 124 FROM dual UNION ALL
  SELECT 'Projects - Modify', 125 FROM dual UNION ALL
  SELECT 'Projects - Modify', 126 FROM dual UNION ALL
  SELECT 'Projects - Modify', 127 FROM dual UNION ALL
  SELECT 'Projects - Modify', 132 FROM dual UNION ALL
  SELECT 'Projects - Modify', 133 FROM dual UNION ALL
  SELECT 'Projects - Modify', 134 FROM dual UNION ALL
  SELECT 'Projects - Modify', 135 FROM dual UNION ALL
  SELECT 'Projects - Modify', 136 FROM dual UNION ALL
  SELECT 'Projects - Modify', 137 FROM dual UNION ALL
  SELECT 'Projects - Modify', 145 FROM dual UNION ALL
  SELECT 'Projects - Modify', 146 FROM dual UNION ALL
  SELECT 'Projects - Modify', 147 FROM dual UNION ALL
  SELECT 'Projects - Modify', 148 FROM dual UNION ALL
  SELECT 'Projects - Modify', 149 FROM dual UNION ALL
  SELECT 'Projects - Modify', 150 FROM dual UNION ALL
  SELECT 'Projects - Modify', 151 FROM dual UNION ALL
  SELECT 'Projects - Modify', 152 FROM dual UNION ALL
  SELECT 'Projects - Modify', 153 FROM dual UNION ALL
  SELECT 'Projects - Modify', 155 FROM dual UNION ALL
  SELECT 'Projects - Read', 11 FROM dual UNION ALL
  SELECT 'Projects - Read', 15 FROM dual UNION ALL
  SELECT 'Projects - Read', 19 FROM dual UNION ALL
  SELECT 'Projects - Read', 23 FROM dual UNION ALL
  SELECT 'Projects - Read', 27 FROM dual UNION ALL
  SELECT 'Projects - Read', 32 FROM dual UNION ALL
  SELECT 'Projects - Read', 33 FROM dual UNION ALL
  SELECT 'Projects - Read', 37 FROM dual UNION ALL
  SELECT 'Projects - Read', 41 FROM dual UNION ALL
  SELECT 'Projects - Read', 46 FROM dual UNION ALL
  SELECT 'Projects - Read', 52 FROM dual UNION ALL
  SELECT 'Projects - Read', 55 FROM dual UNION ALL
  SELECT 'Projects - Read', 68 FROM dual UNION ALL
  SELECT 'Projects - Read', 71 FROM dual UNION ALL
  SELECT 'Projects - Read', 75 FROM dual UNION ALL
  SELECT 'Projects - Read', 79 FROM dual UNION ALL
  SELECT 'Projects - Read', 85 FROM dual UNION ALL
  SELECT 'Projects - Read', 88 FROM dual UNION ALL
  SELECT 'Projects - Read', 92 FROM dual UNION ALL
  SELECT 'Projects - Read', 97 FROM dual UNION ALL
  SELECT 'Projects - Read', 101 FROM dual UNION ALL
  SELECT 'Projects - Read', 105 FROM dual UNION ALL
  SELECT 'Projects - Read', 109 FROM dual UNION ALL
  SELECT 'Projects - Read', 114 FROM dual UNION ALL
  SELECT 'Projects - Read', 125 FROM dual UNION ALL
  SELECT 'Projects - Read', 133 FROM dual UNION ALL
  SELECT 'Projects - Read', 135 FROM dual UNION ALL
  SELECT 'Projects - Read', 137 FROM dual UNION ALL
  SELECT 'Projects - Read', 145 FROM dual UNION ALL
  SELECT 'Projects - Read', 147 FROM dual UNION ALL
  SELECT 'Projects - Read', 149 FROM dual UNION ALL
  SELECT 'Projects - Read', 151 FROM dual UNION ALL
  SELECT 'Projects - Read', 153 FROM dual UNION ALL
  SELECT 'Projects - Read', 155 FROM dual
)
SELECT e.sysrole, e.seq FROM expected e
MINUS
SELECT ra.SYSROLE, a.SEQ
  FROM R3TINA.ROLEACL ra
  JOIN R3TINA.ACL a ON a.ACLID = ra.ACLID
 WHERE ra.SYSNAME = 'PHANTOM'
   AND ra.SYSROLE IN (
    'Projects - Read',
    'Projects - Modify',
    'Projects - Approval'
  )
 ORDER BY 1, 2;

-- Part 4: in R3TINA but not expected
WITH expected(sysrole, seq) AS (
  SELECT 'Projects - Approval', 11 FROM dual UNION ALL
  SELECT 'Projects - Approval', 15 FROM dual UNION ALL
  SELECT 'Projects - Approval', 19 FROM dual UNION ALL
  SELECT 'Projects - Approval', 23 FROM dual UNION ALL
  SELECT 'Projects - Approval', 27 FROM dual UNION ALL
  SELECT 'Projects - Approval', 32 FROM dual UNION ALL
  SELECT 'Projects - Approval', 33 FROM dual UNION ALL
  SELECT 'Projects - Approval', 37 FROM dual UNION ALL
  SELECT 'Projects - Approval', 41 FROM dual UNION ALL
  SELECT 'Projects - Approval', 46 FROM dual UNION ALL
  SELECT 'Projects - Approval', 52 FROM dual UNION ALL
  SELECT 'Projects - Approval', 54 FROM dual UNION ALL
  SELECT 'Projects - Approval', 55 FROM dual UNION ALL
  SELECT 'Projects - Approval', 58 FROM dual UNION ALL
  SELECT 'Projects - Approval', 63 FROM dual UNION ALL
  SELECT 'Projects - Approval', 68 FROM dual UNION ALL
  SELECT 'Projects - Approval', 70 FROM dual UNION ALL
  SELECT 'Projects - Approval', 71 FROM dual UNION ALL
  SELECT 'Projects - Approval', 75 FROM dual UNION ALL
  SELECT 'Projects - Approval', 79 FROM dual UNION ALL
  SELECT 'Projects - Approval', 85 FROM dual UNION ALL
  SELECT 'Projects - Approval', 88 FROM dual UNION ALL
  SELECT 'Projects - Approval', 92 FROM dual UNION ALL
  SELECT 'Projects - Approval', 97 FROM dual UNION ALL
  SELECT 'Projects - Approval', 101 FROM dual UNION ALL
  SELECT 'Projects - Approval', 105 FROM dual UNION ALL
  SELECT 'Projects - Approval', 109 FROM dual UNION ALL
  SELECT 'Projects - Approval', 114 FROM dual UNION ALL
  SELECT 'Projects - Approval', 125 FROM dual UNION ALL
  SELECT 'Projects - Approval', 133 FROM dual UNION ALL
  SELECT 'Projects - Approval', 135 FROM dual UNION ALL
  SELECT 'Projects - Approval', 137 FROM dual UNION ALL
  SELECT 'Projects - Approval', 145 FROM dual UNION ALL
  SELECT 'Projects - Approval', 147 FROM dual UNION ALL
  SELECT 'Projects - Approval', 149 FROM dual UNION ALL
  SELECT 'Projects - Approval', 151 FROM dual UNION ALL
  SELECT 'Projects - Approval', 153 FROM dual UNION ALL
  SELECT 'Projects - Approval', 155 FROM dual UNION ALL
  SELECT 'Projects - Modify', 11 FROM dual UNION ALL
  SELECT 'Projects - Modify', 12 FROM dual UNION ALL
  SELECT 'Projects - Modify', 13 FROM dual UNION ALL
  SELECT 'Projects - Modify', 14 FROM dual UNION ALL
  SELECT 'Projects - Modify', 15 FROM dual UNION ALL
  SELECT 'Projects - Modify', 16 FROM dual UNION ALL
  SELECT 'Projects - Modify', 17 FROM dual UNION ALL
  SELECT 'Projects - Modify', 18 FROM dual UNION ALL
  SELECT 'Projects - Modify', 19 FROM dual UNION ALL
  SELECT 'Projects - Modify', 20 FROM dual UNION ALL
  SELECT 'Projects - Modify', 21 FROM dual UNION ALL
  SELECT 'Projects - Modify', 22 FROM dual UNION ALL
  SELECT 'Projects - Modify', 23 FROM dual UNION ALL
  SELECT 'Projects - Modify', 24 FROM dual UNION ALL
  SELECT 'Projects - Modify', 25 FROM dual UNION ALL
  SELECT 'Projects - Modify', 26 FROM dual UNION ALL
  SELECT 'Projects - Modify', 27 FROM dual UNION ALL
  SELECT 'Projects - Modify', 28 FROM dual UNION ALL
  SELECT 'Projects - Modify', 29 FROM dual UNION ALL
  SELECT 'Projects - Modify', 30 FROM dual UNION ALL
  SELECT 'Projects - Modify', 31 FROM dual UNION ALL
  SELECT 'Projects - Modify', 32 FROM dual UNION ALL
  SELECT 'Projects - Modify', 33 FROM dual UNION ALL
  SELECT 'Projects - Modify', 34 FROM dual UNION ALL
  SELECT 'Projects - Modify', 35 FROM dual UNION ALL
  SELECT 'Projects - Modify', 36 FROM dual UNION ALL
  SELECT 'Projects - Modify', 37 FROM dual UNION ALL
  SELECT 'Projects - Modify', 38 FROM dual UNION ALL
  SELECT 'Projects - Modify', 39 FROM dual UNION ALL
  SELECT 'Projects - Modify', 40 FROM dual UNION ALL
  SELECT 'Projects - Modify', 41 FROM dual UNION ALL
  SELECT 'Projects - Modify', 42 FROM dual UNION ALL
  SELECT 'Projects - Modify', 43 FROM dual UNION ALL
  SELECT 'Projects - Modify', 44 FROM dual UNION ALL
  SELECT 'Projects - Modify', 45 FROM dual UNION ALL
  SELECT 'Projects - Modify', 46 FROM dual UNION ALL
  SELECT 'Projects - Modify', 47 FROM dual UNION ALL
  SELECT 'Projects - Modify', 48 FROM dual UNION ALL
  SELECT 'Projects - Modify', 49 FROM dual UNION ALL
  SELECT 'Projects - Modify', 50 FROM dual UNION ALL
  SELECT 'Projects - Modify', 51 FROM dual UNION ALL
  SELECT 'Projects - Modify', 52 FROM dual UNION ALL
  SELECT 'Projects - Modify', 53 FROM dual UNION ALL
  SELECT 'Projects - Modify', 55 FROM dual UNION ALL
  SELECT 'Projects - Modify', 56 FROM dual UNION ALL
  SELECT 'Projects - Modify', 57 FROM dual UNION ALL
  SELECT 'Projects - Modify', 59 FROM dual UNION ALL
  SELECT 'Projects - Modify', 60 FROM dual UNION ALL
  SELECT 'Projects - Modify', 61 FROM dual UNION ALL
  SELECT 'Projects - Modify', 62 FROM dual UNION ALL
  SELECT 'Projects - Modify', 64 FROM dual UNION ALL
  SELECT 'Projects - Modify', 65 FROM dual UNION ALL
  SELECT 'Projects - Modify', 66 FROM dual UNION ALL
  SELECT 'Projects - Modify', 67 FROM dual UNION ALL
  SELECT 'Projects - Modify', 68 FROM dual UNION ALL
  SELECT 'Projects - Modify', 69 FROM dual UNION ALL
  SELECT 'Projects - Modify', 71 FROM dual UNION ALL
  SELECT 'Projects - Modify', 72 FROM dual UNION ALL
  SELECT 'Projects - Modify', 73 FROM dual UNION ALL
  SELECT 'Projects - Modify', 74 FROM dual UNION ALL
  SELECT 'Projects - Modify', 75 FROM dual UNION ALL
  SELECT 'Projects - Modify', 76 FROM dual UNION ALL
  SELECT 'Projects - Modify', 77 FROM dual UNION ALL
  SELECT 'Projects - Modify', 78 FROM dual UNION ALL
  SELECT 'Projects - Modify', 79 FROM dual UNION ALL
  SELECT 'Projects - Modify', 80 FROM dual UNION ALL
  SELECT 'Projects - Modify', 81 FROM dual UNION ALL
  SELECT 'Projects - Modify', 82 FROM dual UNION ALL
  SELECT 'Projects - Modify', 83 FROM dual UNION ALL
  SELECT 'Projects - Modify', 84 FROM dual UNION ALL
  SELECT 'Projects - Modify', 85 FROM dual UNION ALL
  SELECT 'Projects - Modify', 86 FROM dual UNION ALL
  SELECT 'Projects - Modify', 87 FROM dual UNION ALL
  SELECT 'Projects - Modify', 88 FROM dual UNION ALL
  SELECT 'Projects - Modify', 89 FROM dual UNION ALL
  SELECT 'Projects - Modify', 90 FROM dual UNION ALL
  SELECT 'Projects - Modify', 91 FROM dual UNION ALL
  SELECT 'Projects - Modify', 92 FROM dual UNION ALL
  SELECT 'Projects - Modify', 93 FROM dual UNION ALL
  SELECT 'Projects - Modify', 94 FROM dual UNION ALL
  SELECT 'Projects - Modify', 95 FROM dual UNION ALL
  SELECT 'Projects - Modify', 96 FROM dual UNION ALL
  SELECT 'Projects - Modify', 97 FROM dual UNION ALL
  SELECT 'Projects - Modify', 98 FROM dual UNION ALL
  SELECT 'Projects - Modify', 99 FROM dual UNION ALL
  SELECT 'Projects - Modify', 100 FROM dual UNION ALL
  SELECT 'Projects - Modify', 101 FROM dual UNION ALL
  SELECT 'Projects - Modify', 102 FROM dual UNION ALL
  SELECT 'Projects - Modify', 103 FROM dual UNION ALL
  SELECT 'Projects - Modify', 104 FROM dual UNION ALL
  SELECT 'Projects - Modify', 105 FROM dual UNION ALL
  SELECT 'Projects - Modify', 106 FROM dual UNION ALL
  SELECT 'Projects - Modify', 107 FROM dual UNION ALL
  SELECT 'Projects - Modify', 108 FROM dual UNION ALL
  SELECT 'Projects - Modify', 109 FROM dual UNION ALL
  SELECT 'Projects - Modify', 110 FROM dual UNION ALL
  SELECT 'Projects - Modify', 111 FROM dual UNION ALL
  SELECT 'Projects - Modify', 112 FROM dual UNION ALL
  SELECT 'Projects - Modify', 113 FROM dual UNION ALL
  SELECT 'Projects - Modify', 114 FROM dual UNION ALL
  SELECT 'Projects - Modify', 115 FROM dual UNION ALL
  SELECT 'Projects - Modify', 116 FROM dual UNION ALL
  SELECT 'Projects - Modify', 124 FROM dual UNION ALL
  SELECT 'Projects - Modify', 125 FROM dual UNION ALL
  SELECT 'Projects - Modify', 126 FROM dual UNION ALL
  SELECT 'Projects - Modify', 127 FROM dual UNION ALL
  SELECT 'Projects - Modify', 132 FROM dual UNION ALL
  SELECT 'Projects - Modify', 133 FROM dual UNION ALL
  SELECT 'Projects - Modify', 134 FROM dual UNION ALL
  SELECT 'Projects - Modify', 135 FROM dual UNION ALL
  SELECT 'Projects - Modify', 136 FROM dual UNION ALL
  SELECT 'Projects - Modify', 137 FROM dual UNION ALL
  SELECT 'Projects - Modify', 145 FROM dual UNION ALL
  SELECT 'Projects - Modify', 146 FROM dual UNION ALL
  SELECT 'Projects - Modify', 147 FROM dual UNION ALL
  SELECT 'Projects - Modify', 148 FROM dual UNION ALL
  SELECT 'Projects - Modify', 149 FROM dual UNION ALL
  SELECT 'Projects - Modify', 150 FROM dual UNION ALL
  SELECT 'Projects - Modify', 151 FROM dual UNION ALL
  SELECT 'Projects - Modify', 152 FROM dual UNION ALL
  SELECT 'Projects - Modify', 153 FROM dual UNION ALL
  SELECT 'Projects - Modify', 155 FROM dual UNION ALL
  SELECT 'Projects - Read', 11 FROM dual UNION ALL
  SELECT 'Projects - Read', 15 FROM dual UNION ALL
  SELECT 'Projects - Read', 19 FROM dual UNION ALL
  SELECT 'Projects - Read', 23 FROM dual UNION ALL
  SELECT 'Projects - Read', 27 FROM dual UNION ALL
  SELECT 'Projects - Read', 32 FROM dual UNION ALL
  SELECT 'Projects - Read', 33 FROM dual UNION ALL
  SELECT 'Projects - Read', 37 FROM dual UNION ALL
  SELECT 'Projects - Read', 41 FROM dual UNION ALL
  SELECT 'Projects - Read', 46 FROM dual UNION ALL
  SELECT 'Projects - Read', 52 FROM dual UNION ALL
  SELECT 'Projects - Read', 55 FROM dual UNION ALL
  SELECT 'Projects - Read', 68 FROM dual UNION ALL
  SELECT 'Projects - Read', 71 FROM dual UNION ALL
  SELECT 'Projects - Read', 75 FROM dual UNION ALL
  SELECT 'Projects - Read', 79 FROM dual UNION ALL
  SELECT 'Projects - Read', 85 FROM dual UNION ALL
  SELECT 'Projects - Read', 88 FROM dual UNION ALL
  SELECT 'Projects - Read', 92 FROM dual UNION ALL
  SELECT 'Projects - Read', 97 FROM dual UNION ALL
  SELECT 'Projects - Read', 101 FROM dual UNION ALL
  SELECT 'Projects - Read', 105 FROM dual UNION ALL
  SELECT 'Projects - Read', 109 FROM dual UNION ALL
  SELECT 'Projects - Read', 114 FROM dual UNION ALL
  SELECT 'Projects - Read', 125 FROM dual UNION ALL
  SELECT 'Projects - Read', 133 FROM dual UNION ALL
  SELECT 'Projects - Read', 135 FROM dual UNION ALL
  SELECT 'Projects - Read', 137 FROM dual UNION ALL
  SELECT 'Projects - Read', 145 FROM dual UNION ALL
  SELECT 'Projects - Read', 147 FROM dual UNION ALL
  SELECT 'Projects - Read', 149 FROM dual UNION ALL
  SELECT 'Projects - Read', 151 FROM dual UNION ALL
  SELECT 'Projects - Read', 153 FROM dual UNION ALL
  SELECT 'Projects - Read', 155 FROM dual
)
SELECT ra.SYSROLE, a.SEQ
  FROM R3TINA.ROLEACL ra
  JOIN R3TINA.ACL a ON a.ACLID = ra.ACLID
 WHERE ra.SYSNAME = 'PHANTOM'
   AND ra.SYSROLE IN (
    'Projects - Read',
    'Projects - Modify',
    'Projects - Approval'
  )
MINUS
SELECT e.sysrole, e.seq FROM expected e
 ORDER BY 1, 2;

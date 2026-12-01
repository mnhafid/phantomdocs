-- READ ONLY. Source: R3TINA.ROLEACL + R3TINA.ACL (PHANTOM).
-- Department: Operations & Surface Facilities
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
    'Operations & Surface Facilities - Read',
    'Operations & Surface Facilities - Modify',
    'Operations & Surface Facilities - Approval'
  )
 ORDER BY ra.SYSROLE, a.SEQ;

-- Part 2 + 3: expected but missing in R3TINA
WITH expected(sysrole, seq) AS (
  SELECT 'Operations & Surface Facilities - Approval', 11 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Approval', 15 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Approval', 19 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Approval', 23 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Approval', 27 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Approval', 32 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Approval', 33 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Approval', 37 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Approval', 41 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Approval', 46 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Approval', 52 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Approval', 54 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Approval', 55 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Approval', 58 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Approval', 63 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Approval', 68 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Approval', 70 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Approval', 71 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Approval', 75 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Approval', 79 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Approval', 85 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Approval', 88 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Approval', 92 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Approval', 97 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Approval', 101 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Approval', 105 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Approval', 109 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Approval', 114 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Approval', 125 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Approval', 133 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Approval', 135 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Approval', 137 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Approval', 145 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Approval', 147 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Approval', 149 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Approval', 151 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Approval', 153 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Approval', 155 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Modify', 11 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Modify', 12 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Modify', 13 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Modify', 14 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Modify', 15 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Modify', 16 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Modify', 17 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Modify', 18 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Modify', 19 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Modify', 20 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Modify', 21 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Modify', 22 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Modify', 23 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Modify', 24 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Modify', 25 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Modify', 26 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Modify', 27 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Modify', 28 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Modify', 29 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Modify', 30 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Modify', 31 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Modify', 32 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Modify', 33 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Modify', 34 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Modify', 35 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Modify', 36 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Modify', 37 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Modify', 38 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Modify', 39 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Modify', 40 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Modify', 41 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Modify', 42 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Modify', 43 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Modify', 44 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Modify', 45 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Modify', 46 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Modify', 47 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Modify', 48 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Modify', 49 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Modify', 50 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Modify', 51 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Modify', 52 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Modify', 53 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Modify', 55 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Modify', 56 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Modify', 57 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Modify', 59 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Modify', 60 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Modify', 61 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Modify', 62 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Modify', 64 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Modify', 65 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Modify', 66 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Modify', 67 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Modify', 68 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Modify', 69 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Modify', 71 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Modify', 72 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Modify', 73 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Modify', 74 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Modify', 75 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Modify', 76 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Modify', 77 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Modify', 78 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Modify', 79 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Modify', 80 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Modify', 81 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Modify', 82 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Modify', 83 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Modify', 84 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Modify', 85 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Modify', 86 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Modify', 87 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Modify', 88 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Modify', 89 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Modify', 90 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Modify', 91 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Modify', 92 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Modify', 93 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Modify', 94 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Modify', 95 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Modify', 96 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Modify', 97 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Modify', 98 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Modify', 99 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Modify', 100 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Modify', 101 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Modify', 102 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Modify', 103 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Modify', 104 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Modify', 105 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Modify', 106 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Modify', 107 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Modify', 108 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Modify', 109 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Modify', 110 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Modify', 111 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Modify', 112 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Modify', 113 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Modify', 114 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Modify', 115 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Modify', 116 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Modify', 124 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Modify', 125 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Modify', 126 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Modify', 127 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Modify', 132 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Modify', 133 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Modify', 134 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Modify', 135 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Modify', 136 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Modify', 137 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Modify', 145 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Modify', 146 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Modify', 147 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Modify', 148 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Modify', 149 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Modify', 150 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Modify', 151 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Modify', 152 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Modify', 153 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Modify', 155 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Read', 11 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Read', 15 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Read', 19 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Read', 23 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Read', 27 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Read', 32 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Read', 33 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Read', 37 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Read', 41 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Read', 46 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Read', 52 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Read', 55 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Read', 68 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Read', 71 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Read', 75 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Read', 79 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Read', 85 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Read', 88 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Read', 92 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Read', 97 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Read', 101 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Read', 105 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Read', 109 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Read', 114 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Read', 125 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Read', 133 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Read', 135 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Read', 137 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Read', 145 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Read', 147 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Read', 149 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Read', 151 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Read', 153 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Read', 155 FROM dual
)
SELECT e.sysrole, e.seq FROM expected e
MINUS
SELECT ra.SYSROLE, a.SEQ
  FROM R3TINA.ROLEACL ra
  JOIN R3TINA.ACL a ON a.ACLID = ra.ACLID
 WHERE ra.SYSNAME = 'PHANTOM'
   AND ra.SYSROLE IN (
    'Operations & Surface Facilities - Read',
    'Operations & Surface Facilities - Modify',
    'Operations & Surface Facilities - Approval'
  )
 ORDER BY 1, 2;

-- Part 4: in R3TINA but not expected
WITH expected(sysrole, seq) AS (
  SELECT 'Operations & Surface Facilities - Approval', 11 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Approval', 15 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Approval', 19 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Approval', 23 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Approval', 27 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Approval', 32 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Approval', 33 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Approval', 37 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Approval', 41 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Approval', 46 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Approval', 52 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Approval', 54 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Approval', 55 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Approval', 58 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Approval', 63 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Approval', 68 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Approval', 70 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Approval', 71 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Approval', 75 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Approval', 79 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Approval', 85 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Approval', 88 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Approval', 92 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Approval', 97 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Approval', 101 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Approval', 105 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Approval', 109 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Approval', 114 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Approval', 125 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Approval', 133 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Approval', 135 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Approval', 137 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Approval', 145 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Approval', 147 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Approval', 149 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Approval', 151 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Approval', 153 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Approval', 155 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Modify', 11 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Modify', 12 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Modify', 13 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Modify', 14 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Modify', 15 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Modify', 16 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Modify', 17 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Modify', 18 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Modify', 19 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Modify', 20 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Modify', 21 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Modify', 22 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Modify', 23 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Modify', 24 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Modify', 25 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Modify', 26 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Modify', 27 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Modify', 28 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Modify', 29 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Modify', 30 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Modify', 31 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Modify', 32 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Modify', 33 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Modify', 34 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Modify', 35 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Modify', 36 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Modify', 37 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Modify', 38 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Modify', 39 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Modify', 40 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Modify', 41 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Modify', 42 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Modify', 43 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Modify', 44 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Modify', 45 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Modify', 46 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Modify', 47 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Modify', 48 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Modify', 49 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Modify', 50 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Modify', 51 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Modify', 52 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Modify', 53 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Modify', 55 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Modify', 56 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Modify', 57 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Modify', 59 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Modify', 60 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Modify', 61 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Modify', 62 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Modify', 64 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Modify', 65 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Modify', 66 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Modify', 67 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Modify', 68 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Modify', 69 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Modify', 71 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Modify', 72 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Modify', 73 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Modify', 74 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Modify', 75 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Modify', 76 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Modify', 77 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Modify', 78 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Modify', 79 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Modify', 80 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Modify', 81 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Modify', 82 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Modify', 83 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Modify', 84 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Modify', 85 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Modify', 86 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Modify', 87 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Modify', 88 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Modify', 89 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Modify', 90 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Modify', 91 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Modify', 92 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Modify', 93 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Modify', 94 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Modify', 95 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Modify', 96 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Modify', 97 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Modify', 98 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Modify', 99 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Modify', 100 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Modify', 101 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Modify', 102 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Modify', 103 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Modify', 104 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Modify', 105 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Modify', 106 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Modify', 107 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Modify', 108 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Modify', 109 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Modify', 110 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Modify', 111 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Modify', 112 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Modify', 113 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Modify', 114 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Modify', 115 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Modify', 116 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Modify', 124 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Modify', 125 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Modify', 126 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Modify', 127 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Modify', 132 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Modify', 133 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Modify', 134 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Modify', 135 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Modify', 136 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Modify', 137 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Modify', 145 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Modify', 146 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Modify', 147 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Modify', 148 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Modify', 149 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Modify', 150 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Modify', 151 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Modify', 152 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Modify', 153 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Modify', 155 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Read', 11 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Read', 15 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Read', 19 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Read', 23 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Read', 27 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Read', 32 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Read', 33 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Read', 37 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Read', 41 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Read', 46 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Read', 52 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Read', 55 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Read', 68 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Read', 71 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Read', 75 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Read', 79 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Read', 85 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Read', 88 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Read', 92 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Read', 97 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Read', 101 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Read', 105 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Read', 109 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Read', 114 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Read', 125 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Read', 133 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Read', 135 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Read', 137 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Read', 145 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Read', 147 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Read', 149 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Read', 151 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Read', 153 FROM dual UNION ALL
  SELECT 'Operations & Surface Facilities - Read', 155 FROM dual
)
SELECT ra.SYSROLE, a.SEQ
  FROM R3TINA.ROLEACL ra
  JOIN R3TINA.ACL a ON a.ACLID = ra.ACLID
 WHERE ra.SYSNAME = 'PHANTOM'
   AND ra.SYSROLE IN (
    'Operations & Surface Facilities - Read',
    'Operations & Surface Facilities - Modify',
    'Operations & Surface Facilities - Approval'
  )
MINUS
SELECT e.sysrole, e.seq FROM expected e
 ORDER BY 1, 2;

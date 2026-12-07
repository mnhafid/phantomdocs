-- 14 R3TINA verify for the 5 Action Plan SYSROLEs (READ ONLY). Run after 13.
-- Expect: the 4 roles other than Production Operations with granted_seqs 5 (154, 156, 161, 162, 163); Production Operations with granted_seqs 6 (+160); roleacl_rows 1 each. Extra-seq check returns 0 rows.
SET DEFINE OFF
SET SQLBLANKLINE ON
WHENEVER SQLERROR EXIT SQL.SQLCODE ROLLBACK

SELECT r.SYSROLE, COUNT(DISTINCT a.SEQ) AS granted_seqs, COUNT(r.ACLID) AS roleacl_rows
FROM R3TINA.ROLEACL r
LEFT JOIN R3TINA.ACL a ON a.ACLID = r.ACLID
WHERE r.SYSNAME = 'PHANTOM'
  AND r.SYSROLE IN ('Subsurface Development Area 1 - Approval Action Plan', 'Subsurface Development Area 2 - Approval Action Plan', 'Projects - Approval Action Plan', 'Operations & Surface Facilities - Approval Action Plan', 'Production Operations - Approval Action Plan')
GROUP BY r.SYSROLE
ORDER BY r.SYSROLE;

-- Expect 0 rows: no Action Plan role may hold a seq outside its set.
SELECT r.SYSROLE, a.SEQ FROM R3TINA.ROLEACL r JOIN R3TINA.ACL a ON a.ACLID = r.ACLID
WHERE r.SYSNAME = 'PHANTOM'
  AND r.SYSROLE IN ('Subsurface Development Area 1 - Approval Action Plan', 'Subsurface Development Area 2 - Approval Action Plan', 'Projects - Approval Action Plan', 'Operations & Surface Facilities - Approval Action Plan', 'Production Operations - Approval Action Plan')
  AND NOT (a.SEQ IN (154, 156, 161, 162, 163) OR (a.SEQ = 160 AND r.SYSROLE = 'Production Operations - Approval Action Plan'));

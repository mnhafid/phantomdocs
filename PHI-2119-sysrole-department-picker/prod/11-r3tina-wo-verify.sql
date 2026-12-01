-- 11 R3TINA verify for the 5 WO SYSROLEs (READ ONLY). Run after 10.
-- Expect: 'Projects - WO', 'Operations & Surface Facilities - WO', 'Production Operations - WO', 'Subsurface Development Area 1 - WO', 'Subsurface Development Area 2 - WO' each with granted_seqs 6 and roleacl_rows 1. Extra-seq check returns 0 rows.
SET DEFINE OFF
SET SQLBLANKLINE ON
WHENEVER SQLERROR EXIT SQL.SQLCODE ROLLBACK

SELECT r.SYSROLE, COUNT(DISTINCT a.SEQ) AS granted_seqs, COUNT(r.ACLID) AS roleacl_rows
FROM R3TINA.ROLEACL r
LEFT JOIN R3TINA.ACL a ON a.ACLID = r.ACLID
WHERE r.SYSNAME = 'PHANTOM'
  AND r.SYSROLE IN ('Projects - WO', 'Operations & Surface Facilities - WO', 'Production Operations - WO', 'Subsurface Development Area 1 - WO', 'Subsurface Development Area 2 - WO')
GROUP BY r.SYSROLE
ORDER BY r.SYSROLE;

-- Expect 0 rows: no WO role may hold a seq outside its set.
SELECT r.SYSROLE, a.SEQ FROM R3TINA.ROLEACL r JOIN R3TINA.ACL a ON a.ACLID = r.ACLID
WHERE r.SYSNAME = 'PHANTOM'
  AND r.SYSROLE IN ('Projects - WO', 'Operations & Surface Facilities - WO', 'Production Operations - WO', 'Subsurface Development Area 1 - WO', 'Subsurface Development Area 2 - WO')
  AND a.SEQ NOT IN (273, 274, 275, 277, 278, 279);

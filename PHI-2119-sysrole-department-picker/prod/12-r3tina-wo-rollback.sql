-- 12 R3TINA rollback for the 5 WO SYSROLEs (DML). Manual only. Removes only these roles and their ACL rows.
SET DEFINE OFF
SET SQLBLANKLINE ON
WHENEVER SQLERROR EXIT SQL.SQLCODE ROLLBACK

DELETE FROM R3TINA.ACL WHERE ACLID IN ({ACLID_23}, {ACLID_24}, {ACLID_25}, {ACLID_26}, {ACLID_27});
DELETE FROM R3TINA.ROLEACL WHERE SYSNAME = 'PHANTOM' AND ACLID IN ({ACLID_23}, {ACLID_24}, {ACLID_25}, {ACLID_26}, {ACLID_27}) AND SYSROLE IN ('Projects - WO', 'Operations & Surface Facilities - WO', 'Production Operations - WO', 'Subsurface Development Area 1 - WO', 'Subsurface Development Area 2 - WO');
-- Check the row counts Oracle reports (30 ACL, 5 ROLEACL) before COMMIT. Then:
COMMIT;

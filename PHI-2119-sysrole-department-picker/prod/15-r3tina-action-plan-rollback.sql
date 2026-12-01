-- 15 R3TINA rollback for the 5 Action Plan SYSROLEs (DML). Manual only. Removes only these roles and their ACL rows.
SET DEFINE OFF
SET SQLBLANKLINE ON
WHENEVER SQLERROR EXIT SQL.SQLCODE ROLLBACK

DELETE FROM R3TINA.ACL WHERE ACLID IN ({ACLID_16}, {ACLID_17}, {ACLID_18}, {ACLID_19}, {ACLID_20});
DELETE FROM R3TINA.ROLEACL WHERE SYSNAME = 'PHANTOM' AND ACLID IN ({ACLID_16}, {ACLID_17}, {ACLID_18}, {ACLID_19}, {ACLID_20}) AND SYSROLE IN ('Subsurface Development Area 1 - Approval Action Plan', 'Subsurface Development Area 2 - Approval Action Plan', 'Projects - Approval Action Plan', 'Operations & Surface Facilities - Approval Action Plan', 'Production Operations - Approval Action Plan');
-- Check the row counts Oracle reports (15 ACL, 5 ROLEACL) before COMMIT. Then:
COMMIT;

-- 06 R3TINA rollback (DML). Manual only. Removes ONLY the 15 new SYSROLEs and their ACL rows.
-- Run only if 03/04 must be undone. Does not touch any existing SYSROLE.
SET DEFINE OFF
SET SQLBLANKLINE ON
WHENEVER SQLERROR EXIT SQL.SQLCODE ROLLBACK

DELETE FROM R3TINA.ACL WHERE ACLID IN ({ACLID_01}, {ACLID_02}, {ACLID_03}, {ACLID_04}, {ACLID_05}, {ACLID_06}, {ACLID_07}, {ACLID_08}, {ACLID_09}, {ACLID_10}, {ACLID_11}, {ACLID_12}, {ACLID_13}, {ACLID_14}, {ACLID_15});
DELETE FROM R3TINA.ROLEACL WHERE SYSNAME = 'PHANTOM' AND ACLID IN ({ACLID_01}, {ACLID_02}, {ACLID_03}, {ACLID_04}, {ACLID_05}, {ACLID_06}, {ACLID_07}, {ACLID_08}, {ACLID_09}, {ACLID_10}, {ACLID_11}, {ACLID_12}, {ACLID_13}, {ACLID_14}, {ACLID_15}) AND SYSROLE IN (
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
  'Subsurface Development Area 2 - Read');
-- Check the row counts Oracle reports before COMMIT. Then:
COMMIT;

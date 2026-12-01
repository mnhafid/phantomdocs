-- 10 R3TINA: create the 5 Work Order SYSROLEs (ROLEACL) and grant their seqs (ACL). Manual, run once.
-- One SYSROLE per department, each with all six WO permissions:
--   273 Read Work Order, 274 Create Work Order, 275 Process Work Order (group 'Work Order'),
--   277 Approve Work Order (group 'Work Order Approval'), 278 Set Approval Flow, 279 Transfer Work Order (group 'Work Order').
-- 276 is not granted (single approval layer, 27 Nov).
-- Role names: 'Projects - WO', 'Operations & Surface Facilities - WO', 'Production Operations - WO', 'Subsurface Development Area 1 - WO', 'Subsurface Development Area 2 - WO'.
-- Replace each {ACLID_nn} with the ACLID from the runbook table (assigned by the R3 team). Do not reuse an ACLID.
-- Run 02 first (preflight C must return 0 rows). Verify with 11. Rollback with 12.
SET DEFINE OFF
SET SQLBLANKLINE ON
WHENEVER SQLERROR EXIT SQL.SQLCODE ROLLBACK

INSERT INTO R3TINA.ROLEACL (ACLID, SYSNAME, SYSROLE, SEQ_ROLE)
SELECT '{ACLID_23}', 'PHANTOM', 'Projects - WO', NULL FROM dual
WHERE NOT EXISTS (SELECT 1 FROM R3TINA.ROLEACL WHERE SYSNAME = 'PHANTOM' AND SYSROLE = 'Projects - WO');
INSERT INTO R3TINA.ROLEACL (ACLID, SYSNAME, SYSROLE, SEQ_ROLE)
SELECT '{ACLID_24}', 'PHANTOM', 'Operations & Surface Facilities - WO', NULL FROM dual
WHERE NOT EXISTS (SELECT 1 FROM R3TINA.ROLEACL WHERE SYSNAME = 'PHANTOM' AND SYSROLE = 'Operations & Surface Facilities - WO');
INSERT INTO R3TINA.ROLEACL (ACLID, SYSNAME, SYSROLE, SEQ_ROLE)
SELECT '{ACLID_25}', 'PHANTOM', 'Production Operations - WO', NULL FROM dual
WHERE NOT EXISTS (SELECT 1 FROM R3TINA.ROLEACL WHERE SYSNAME = 'PHANTOM' AND SYSROLE = 'Production Operations - WO');
INSERT INTO R3TINA.ROLEACL (ACLID, SYSNAME, SYSROLE, SEQ_ROLE)
SELECT '{ACLID_26}', 'PHANTOM', 'Subsurface Development Area 1 - WO', NULL FROM dual
WHERE NOT EXISTS (SELECT 1 FROM R3TINA.ROLEACL WHERE SYSNAME = 'PHANTOM' AND SYSROLE = 'Subsurface Development Area 1 - WO');
INSERT INTO R3TINA.ROLEACL (ACLID, SYSNAME, SYSROLE, SEQ_ROLE)
SELECT '{ACLID_27}', 'PHANTOM', 'Subsurface Development Area 2 - WO', NULL FROM dual
WHERE NOT EXISTS (SELECT 1 FROM R3TINA.ROLEACL WHERE SYSNAME = 'PHANTOM' AND SYSROLE = 'Subsurface Development Area 2 - WO');

-- Projects - WO ({ACLID_23}), 6 seqs
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_23}, 'Work Order', 'Work Order', 0, 0, 0, 273, 'Read Work Order');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_23}, 'Work Order', 'Work Order', 0, 0, 0, 274, 'Create Work Order');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_23}, 'Work Order', 'Work Order', 0, 0, 0, 275, 'Process Work Order');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_23}, 'Work Order Approval', 'Work Order Approval', 0, 0, 0, 277, 'Approve Work Order');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_23}, 'Work Order', 'Work Order', 0, 0, 0, 278, 'Set Approval Flow');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_23}, 'Work Order', 'Work Order', 0, 0, 0, 279, 'Transfer Work Order');

-- Operations & Surface Facilities - WO ({ACLID_24}), 6 seqs
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_24}, 'Work Order', 'Work Order', 0, 0, 0, 273, 'Read Work Order');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_24}, 'Work Order', 'Work Order', 0, 0, 0, 274, 'Create Work Order');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_24}, 'Work Order', 'Work Order', 0, 0, 0, 275, 'Process Work Order');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_24}, 'Work Order Approval', 'Work Order Approval', 0, 0, 0, 277, 'Approve Work Order');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_24}, 'Work Order', 'Work Order', 0, 0, 0, 278, 'Set Approval Flow');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_24}, 'Work Order', 'Work Order', 0, 0, 0, 279, 'Transfer Work Order');

-- Production Operations - WO ({ACLID_25}), 6 seqs
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_25}, 'Work Order', 'Work Order', 0, 0, 0, 273, 'Read Work Order');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_25}, 'Work Order', 'Work Order', 0, 0, 0, 274, 'Create Work Order');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_25}, 'Work Order', 'Work Order', 0, 0, 0, 275, 'Process Work Order');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_25}, 'Work Order Approval', 'Work Order Approval', 0, 0, 0, 277, 'Approve Work Order');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_25}, 'Work Order', 'Work Order', 0, 0, 0, 278, 'Set Approval Flow');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_25}, 'Work Order', 'Work Order', 0, 0, 0, 279, 'Transfer Work Order');

-- Subsurface Development Area 1 - WO ({ACLID_26}), 6 seqs
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_26}, 'Work Order', 'Work Order', 0, 0, 0, 273, 'Read Work Order');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_26}, 'Work Order', 'Work Order', 0, 0, 0, 274, 'Create Work Order');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_26}, 'Work Order', 'Work Order', 0, 0, 0, 275, 'Process Work Order');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_26}, 'Work Order Approval', 'Work Order Approval', 0, 0, 0, 277, 'Approve Work Order');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_26}, 'Work Order', 'Work Order', 0, 0, 0, 278, 'Set Approval Flow');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_26}, 'Work Order', 'Work Order', 0, 0, 0, 279, 'Transfer Work Order');

-- Subsurface Development Area 2 - WO ({ACLID_27}), 6 seqs
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_27}, 'Work Order', 'Work Order', 0, 0, 0, 273, 'Read Work Order');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_27}, 'Work Order', 'Work Order', 0, 0, 0, 274, 'Create Work Order');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_27}, 'Work Order', 'Work Order', 0, 0, 0, 275, 'Process Work Order');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_27}, 'Work Order Approval', 'Work Order Approval', 0, 0, 0, 277, 'Approve Work Order');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_27}, 'Work Order', 'Work Order', 0, 0, 0, 278, 'Set Approval Flow');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_27}, 'Work Order', 'Work Order', 0, 0, 0, 279, 'Transfer Work Order');

COMMIT;

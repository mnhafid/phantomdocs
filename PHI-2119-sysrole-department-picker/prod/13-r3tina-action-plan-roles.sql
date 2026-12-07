-- 13 R3TINA: create the 5 Action Plan SYSROLEs (ROLEACL) and grant their seqs (ACL). Manual, run once.
-- One SYSROLE per department, each with the three Action Plan permissions:
--   161 Review Action Plan, 162 Approve Action Plan, 163 Reject Action Plan (group 'Action Plan Approval'),
--   154 Modify PHSS Wells, 156 Modify PEP Wells (group 'Well Monitoring'; PHI-3473: a route level decides with these).
--   Production Operations also gets 160 Process Action Plan Request (group 'Action Plan').
-- Role names: 'Subsurface Development Area 1 - Approval Action Plan', 'Subsurface Development Area 2 - Approval Action Plan', 'Projects - Approval Action Plan', 'Operations & Surface Facilities - Approval Action Plan', 'Production Operations - Approval Action Plan'.
-- Replace each {ACLID_nn} with the ACLID from the runbook table (assigned by the R3 team). Do not reuse an ACLID.
-- Run 02 first (preflight C must return 0 rows). Verify with 14. Rollback with 15.
SET DEFINE OFF
SET SQLBLANKLINE ON
WHENEVER SQLERROR EXIT SQL.SQLCODE ROLLBACK

INSERT INTO R3TINA.ROLEACL (ACLID, SYSNAME, SYSROLE, SEQ_ROLE)
SELECT '{ACLID_16}', 'PHANTOM', 'Subsurface Development Area 1 - Approval Action Plan', NULL FROM dual
WHERE NOT EXISTS (SELECT 1 FROM R3TINA.ROLEACL WHERE SYSNAME = 'PHANTOM' AND SYSROLE = 'Subsurface Development Area 1 - Approval Action Plan');
INSERT INTO R3TINA.ROLEACL (ACLID, SYSNAME, SYSROLE, SEQ_ROLE)
SELECT '{ACLID_17}', 'PHANTOM', 'Subsurface Development Area 2 - Approval Action Plan', NULL FROM dual
WHERE NOT EXISTS (SELECT 1 FROM R3TINA.ROLEACL WHERE SYSNAME = 'PHANTOM' AND SYSROLE = 'Subsurface Development Area 2 - Approval Action Plan');
INSERT INTO R3TINA.ROLEACL (ACLID, SYSNAME, SYSROLE, SEQ_ROLE)
SELECT '{ACLID_18}', 'PHANTOM', 'Projects - Approval Action Plan', NULL FROM dual
WHERE NOT EXISTS (SELECT 1 FROM R3TINA.ROLEACL WHERE SYSNAME = 'PHANTOM' AND SYSROLE = 'Projects - Approval Action Plan');
INSERT INTO R3TINA.ROLEACL (ACLID, SYSNAME, SYSROLE, SEQ_ROLE)
SELECT '{ACLID_19}', 'PHANTOM', 'Operations & Surface Facilities - Approval Action Plan', NULL FROM dual
WHERE NOT EXISTS (SELECT 1 FROM R3TINA.ROLEACL WHERE SYSNAME = 'PHANTOM' AND SYSROLE = 'Operations & Surface Facilities - Approval Action Plan');
INSERT INTO R3TINA.ROLEACL (ACLID, SYSNAME, SYSROLE, SEQ_ROLE)
SELECT '{ACLID_20}', 'PHANTOM', 'Production Operations - Approval Action Plan', NULL FROM dual
WHERE NOT EXISTS (SELECT 1 FROM R3TINA.ROLEACL WHERE SYSNAME = 'PHANTOM' AND SYSROLE = 'Production Operations - Approval Action Plan');

-- Subsurface Development Area 1 - Approval Action Plan ({ACLID_16}), 5 seqs
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_16}, 'Action Plan Approval', 'Action Plan Approval', 0, 0, 0, 161, 'Review Action Plan');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_16}, 'Action Plan Approval', 'Action Plan Approval', 0, 0, 0, 162, 'Approve Action Plan');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_16}, 'Action Plan Approval', 'Action Plan Approval', 0, 0, 0, 163, 'Reject Action Plan');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_16}, 'Well Monitoring', 'Well Monitoring', 0, 0, 0, 154, 'Modify PHSS Wells');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_16}, 'Well Monitoring', 'Well Monitoring', 0, 0, 0, 156, 'Modify PEP Wells');

-- Subsurface Development Area 2 - Approval Action Plan ({ACLID_17}), 5 seqs
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_17}, 'Action Plan Approval', 'Action Plan Approval', 0, 0, 0, 161, 'Review Action Plan');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_17}, 'Action Plan Approval', 'Action Plan Approval', 0, 0, 0, 162, 'Approve Action Plan');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_17}, 'Action Plan Approval', 'Action Plan Approval', 0, 0, 0, 163, 'Reject Action Plan');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_17}, 'Well Monitoring', 'Well Monitoring', 0, 0, 0, 154, 'Modify PHSS Wells');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_17}, 'Well Monitoring', 'Well Monitoring', 0, 0, 0, 156, 'Modify PEP Wells');

-- Projects - Approval Action Plan ({ACLID_18}), 5 seqs
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_18}, 'Action Plan Approval', 'Action Plan Approval', 0, 0, 0, 161, 'Review Action Plan');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_18}, 'Action Plan Approval', 'Action Plan Approval', 0, 0, 0, 162, 'Approve Action Plan');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_18}, 'Action Plan Approval', 'Action Plan Approval', 0, 0, 0, 163, 'Reject Action Plan');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_18}, 'Well Monitoring', 'Well Monitoring', 0, 0, 0, 154, 'Modify PHSS Wells');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_18}, 'Well Monitoring', 'Well Monitoring', 0, 0, 0, 156, 'Modify PEP Wells');

-- Operations & Surface Facilities - Approval Action Plan ({ACLID_19}), 5 seqs
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_19}, 'Action Plan Approval', 'Action Plan Approval', 0, 0, 0, 161, 'Review Action Plan');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_19}, 'Action Plan Approval', 'Action Plan Approval', 0, 0, 0, 162, 'Approve Action Plan');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_19}, 'Action Plan Approval', 'Action Plan Approval', 0, 0, 0, 163, 'Reject Action Plan');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_19}, 'Well Monitoring', 'Well Monitoring', 0, 0, 0, 154, 'Modify PHSS Wells');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_19}, 'Well Monitoring', 'Well Monitoring', 0, 0, 0, 156, 'Modify PEP Wells');

-- Production Operations - Approval Action Plan ({ACLID_20}), 6 seqs
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_20}, 'Action Plan Approval', 'Action Plan Approval', 0, 0, 0, 161, 'Review Action Plan');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_20}, 'Action Plan Approval', 'Action Plan Approval', 0, 0, 0, 162, 'Approve Action Plan');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_20}, 'Action Plan Approval', 'Action Plan Approval', 0, 0, 0, 163, 'Reject Action Plan');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_20}, 'Well Monitoring', 'Well Monitoring', 0, 0, 0, 154, 'Modify PHSS Wells');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_20}, 'Well Monitoring', 'Well Monitoring', 0, 0, 0, 156, 'Modify PEP Wells');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_20}, 'Action Plan', 'Action Plan', 0, 0, 0, 160, 'Process Action Plan Request');

COMMIT;

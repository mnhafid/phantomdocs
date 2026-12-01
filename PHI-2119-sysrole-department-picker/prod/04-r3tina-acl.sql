-- 04 R3TINA: grant the seqs per SYSROLE (ACL). Run after 03.
-- Format as supplied by the R3 team: one Insert into ACL per seq.
-- URLPATH = COMPONENTID = permission group, PAGE = permission name, SEQ = permission id.
-- Only SEQ is evaluated by the API. Plain inserts: run once. Preflight 02-C guards the ACLIDs; 05 verifies counts.
-- Seqs 161-163 are not in the R3TINA snapshot; their PAGE names come from seed_action_plan_approval.sql. Confirm in R3TINA before prod.
SET DEFINE OFF
SET SQLBLANKLINE ON
WHENEVER SQLERROR EXIT SQL.SQLCODE ROLLBACK

-- Operations & Surface Facilities - Approval ({ACLID_01}), 38 seqs
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_01}, 'Contractor', 'Contractor', 0, 0, 0, 11, 'Read');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_01}, 'Unit', 'Unit', 0, 0, 0, 15, 'Read');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_01}, 'Contract', 'Contract', 0, 0, 0, 19, 'Read');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_01}, 'SPK', 'SPK', 0, 0, 0, 23, 'Read');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_01}, 'Field', 'Field', 0, 0, 0, 27, 'Read');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_01}, 'Contract', 'Contract', 0, 0, 0, 32, 'Read Contract BOQ');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_01}, 'Rkap', 'Rkap', 0, 0, 0, 33, 'Read Single Data');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_01}, 'Project', 'Project', 0, 0, 0, 37, 'Read');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_01}, 'Bank', 'Bank', 0, 0, 0, 41, 'Read');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_01}, 'Project', 'Project', 0, 0, 0, 46, 'Read Project Tasks');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_01}, 'Project', 'Project', 0, 0, 0, 52, 'Get Project Task BoQ');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_01}, 'Project', 'Project', 0, 0, 0, 54, 'Project Approval');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_01}, 'Project', 'Project', 0, 0, 0, 55, 'Read Project Spending Plan');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_01}, 'SPK', 'SPK', 0, 0, 0, 58, 'SPK Approval');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_01}, 'Contract', 'Contract', 0, 0, 0, 63, 'Contract Approval');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_01}, 'Dashboard', 'Dashboard', 0, 0, 0, 68, 'Read Dashboard');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_01}, 'SPK', 'SPK', 0, 0, 0, 70, 'SPK BoQ Progress Approval');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_01}, 'Tender', 'Tender', 0, 0, 0, 71, 'Get tender process categories');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_01}, 'Tender', 'Tender', 0, 0, 0, 75, 'Get tender processes');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_01}, 'Tender', 'Tender', 0, 0, 0, 79, 'Get Tender');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_01}, 'Tender', 'Tender', 0, 0, 0, 85, 'Get Process Histories');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_01}, 'Service Acceptance', 'Service Acceptance', 0, 0, 0, 88, 'Read');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_01}, 'Invoice', 'Invoice', 0, 0, 0, 92, 'Read');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_01}, 'Contract', 'Contract', 0, 0, 0, 97, 'Read Contract Document');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_01}, 'Project', 'Project', 0, 0, 0, 101, 'Read Project Document');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_01}, 'SPK', 'SPK', 0, 0, 0, 105, 'Read SPK Document');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_01}, 'SPK', 'SPK', 0, 0, 0, 109, 'Read SPK BoQ Document');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_01}, 'Service Acceptance', 'Service Acceptance', 0, 0, 0, 114, 'Read Service Acceptance Document');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_01}, 'Trash Bin', 'Trash Bin', 0, 0, 0, 125, 'Read Trash Bin');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_01}, 'Material Monitoring', 'Material Monitoring', 0, 0, 0, 133, 'Read');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_01}, 'Tender', 'Tender', 0, 0, 0, 135, 'Show Tender Value');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_01}, 'Well Monitoring', 'Well Monitoring', 0, 0, 0, 137, 'Read Well Monitoring Overview');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_01}, 'OE Generator', 'OE Generator', 0, 0, 0, 145, 'Read OE Benchmark');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_01}, 'RKS Generator', 'RKS Generator', 0, 0, 0, 147, 'Read RKS Generator');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_01}, 'RKS Master Category', 'RKS Master Category', 0, 0, 0, 149, 'Read RKS Master Category');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_01}, 'RKS Master Clause', 'RKS Master Clause', 0, 0, 0, 151, 'Read RKS Master Clause');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_01}, 'Well Monitoring', 'Well Monitoring', 0, 0, 0, 153, 'Read PHSS Wells');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_01}, 'Well Monitoring', 'Well Monitoring', 0, 0, 0, 155, 'Read PEP Wells');

-- Operations & Surface Facilities - Modify ({ACLID_02}), 125 seqs
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_02}, 'Contractor', 'Contractor', 0, 0, 0, 11, 'Read');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_02}, 'Contractor', 'Contractor', 0, 0, 0, 12, 'Create');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_02}, 'Contractor', 'Contractor', 0, 0, 0, 13, 'Update');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_02}, 'Contractor', 'Contractor', 0, 0, 0, 14, 'Delete');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_02}, 'Unit', 'Unit', 0, 0, 0, 15, 'Read');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_02}, 'Unit', 'Unit', 0, 0, 0, 16, 'Create');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_02}, 'Unit', 'Unit', 0, 0, 0, 17, 'Update');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_02}, 'Unit', 'Unit', 0, 0, 0, 18, 'Delete');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_02}, 'Contract', 'Contract', 0, 0, 0, 19, 'Read');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_02}, 'Contract', 'Contract', 0, 0, 0, 20, 'Create');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_02}, 'Contract', 'Contract', 0, 0, 0, 21, 'Update');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_02}, 'Contract', 'Contract', 0, 0, 0, 22, 'Delete');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_02}, 'SPK', 'SPK', 0, 0, 0, 23, 'Read');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_02}, 'SPK', 'SPK', 0, 0, 0, 24, 'Create');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_02}, 'SPK', 'SPK', 0, 0, 0, 25, 'Update');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_02}, 'SPK', 'SPK', 0, 0, 0, 26, 'Delete');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_02}, 'Field', 'Field', 0, 0, 0, 27, 'Read');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_02}, 'Field', 'Field', 0, 0, 0, 28, 'Create');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_02}, 'Field', 'Field', 0, 0, 0, 29, 'Update');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_02}, 'Field', 'Field', 0, 0, 0, 30, 'Delete');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_02}, 'Contract', 'Contract', 0, 0, 0, 31, 'Upload Contract BOQ');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_02}, 'Contract', 'Contract', 0, 0, 0, 32, 'Read Contract BOQ');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_02}, 'Rkap', 'Rkap', 0, 0, 0, 33, 'Read Single Data');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_02}, 'Rkap', 'Rkap', 0, 0, 0, 34, 'Update Data');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_02}, 'Rkap', 'Rkap', 0, 0, 0, 35, 'Delete');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_02}, 'Rkap', 'Rkap', 0, 0, 0, 36, 'Create');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_02}, 'Project', 'Project', 0, 0, 0, 37, 'Read');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_02}, 'Project', 'Project', 0, 0, 0, 38, 'Create');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_02}, 'Project', 'Project', 0, 0, 0, 39, 'Update');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_02}, 'Project', 'Project', 0, 0, 0, 40, 'Delete');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_02}, 'Bank', 'Bank', 0, 0, 0, 41, 'Read');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_02}, 'Bank', 'Bank', 0, 0, 0, 42, 'Create');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_02}, 'Bank', 'Bank', 0, 0, 0, 43, 'Update');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_02}, 'Bank', 'Bank', 0, 0, 0, 44, 'Delete');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_02}, 'Project', 'Project', 0, 0, 0, 45, 'Upload Project Tasks');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_02}, 'Project', 'Project', 0, 0, 0, 46, 'Read Project Tasks');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_02}, 'Project', 'Project', 0, 0, 0, 47, 'Set Project Task Remarks');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_02}, 'Project', 'Project', 0, 0, 0, 48, 'Update Project Task Status');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_02}, 'Project', 'Project', 0, 0, 0, 49, 'Set Project Task Assignee');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_02}, 'Project', 'Project', 0, 0, 0, 50, 'Create Project Task');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_02}, 'Project', 'Project', 0, 0, 0, 51, 'Set Project Task BoQ');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_02}, 'Project', 'Project', 0, 0, 0, 52, 'Get Project Task BoQ');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_02}, 'Project', 'Project', 0, 0, 0, 53, 'Submit Project');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_02}, 'Project', 'Project', 0, 0, 0, 55, 'Read Project Spending Plan');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_02}, 'Project', 'Project', 0, 0, 0, 56, 'Update Project Spending Plan');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_02}, 'SPK', 'SPK', 0, 0, 0, 57, 'Submit SPK');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_02}, 'Project', 'Project', 0, 0, 0, 59, 'Cancel Project');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_02}, 'SPK', 'SPK', 0, 0, 0, 60, 'Cancel SPK');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_02}, 'Project', 'Project', 0, 0, 0, 61, 'Finish Project');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_02}, 'Contract', 'Contract', 0, 0, 0, 62, 'Submit');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_02}, 'Contract', 'Contract', 0, 0, 0, 64, 'Cancel Contract');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_02}, 'Contract', 'Contract', 0, 0, 0, 65, 'Finish Contract');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_02}, 'SPK', 'SPK', 0, 0, 0, 66, 'Finish SPK');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_02}, 'SPK', 'SPK', 0, 0, 0, 67, 'Input Progress');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_02}, 'Dashboard', 'Dashboard', 0, 0, 0, 68, 'Read Dashboard');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_02}, 'SPK', 'SPK', 0, 0, 0, 69, 'Release SPK');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_02}, 'Tender', 'Tender', 0, 0, 0, 71, 'Get tender process categories');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_02}, 'Tender', 'Tender', 0, 0, 0, 72, 'Create tender process categories');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_02}, 'Tender', 'Tender', 0, 0, 0, 73, 'Update tender process categories');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_02}, 'Tender', 'Tender', 0, 0, 0, 74, 'Delete tender process categories');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_02}, 'Tender', 'Tender', 0, 0, 0, 75, 'Get tender processes');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_02}, 'Tender', 'Tender', 0, 0, 0, 76, 'Create tender processes');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_02}, 'Tender', 'Tender', 0, 0, 0, 77, 'Update tender processes');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_02}, 'Tender', 'Tender', 0, 0, 0, 78, 'Delete tender processes');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_02}, 'Tender', 'Tender', 0, 0, 0, 79, 'Get Tender');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_02}, 'Tender', 'Tender', 0, 0, 0, 80, 'Create Tender');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_02}, 'Tender', 'Tender', 0, 0, 0, 81, 'Update Tender');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_02}, 'Tender', 'Tender', 0, 0, 0, 82, 'Update Tender Contract');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_02}, 'Tender', 'Tender', 0, 0, 0, 83, 'Delete Tender');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_02}, 'Tender', 'Tender', 0, 0, 0, 84, 'Update Tender Actual Timeline');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_02}, 'Tender', 'Tender', 0, 0, 0, 85, 'Get Process Histories');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_02}, 'Tender', 'Tender', 0, 0, 0, 86, 'Skip Process');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_02}, 'SPK', 'SPK', 0, 0, 0, 87, 'Update SPK Remark');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_02}, 'Service Acceptance', 'Service Acceptance', 0, 0, 0, 88, 'Read');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_02}, 'Service Acceptance', 'Service Acceptance', 0, 0, 0, 89, 'Update');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_02}, 'Service Acceptance', 'Service Acceptance', 0, 0, 0, 90, 'Delete');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_02}, 'Service Acceptance', 'Service Acceptance', 0, 0, 0, 91, 'Create');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_02}, 'Invoice', 'Invoice', 0, 0, 0, 92, 'Read');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_02}, 'Invoice', 'Invoice', 0, 0, 0, 93, 'Create');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_02}, 'Invoice', 'Invoice', 0, 0, 0, 94, 'Update');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_02}, 'Invoice', 'Invoice', 0, 0, 0, 95, 'Delete');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_02}, 'Contract', 'Contract', 0, 0, 0, 96, 'Create Contract Document');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_02}, 'Contract', 'Contract', 0, 0, 0, 97, 'Read Contract Document');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_02}, 'Contract', 'Contract', 0, 0, 0, 98, 'Update Contract Document');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_02}, 'Contract', 'Contract', 0, 0, 0, 99, 'Delete Contract Document');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_02}, 'Project', 'Project', 0, 0, 0, 100, 'Create Project Document');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_02}, 'Project', 'Project', 0, 0, 0, 101, 'Read Project Document');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_02}, 'Project', 'Project', 0, 0, 0, 102, 'Update Project Document');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_02}, 'Project', 'Project', 0, 0, 0, 103, 'Delete Project Document');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_02}, 'SPK', 'SPK', 0, 0, 0, 104, 'Create SPK Document');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_02}, 'SPK', 'SPK', 0, 0, 0, 105, 'Read SPK Document');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_02}, 'SPK', 'SPK', 0, 0, 0, 106, 'Update SPK Document');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_02}, 'SPK', 'SPK', 0, 0, 0, 107, 'Delete SPK Document');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_02}, 'SPK', 'SPK', 0, 0, 0, 108, 'Create SPK BoQ Document');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_02}, 'SPK', 'SPK', 0, 0, 0, 109, 'Read SPK BoQ Document');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_02}, 'SPK', 'SPK', 0, 0, 0, 110, 'Update SPK BoQ Document');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_02}, 'SPK', 'SPK', 0, 0, 0, 111, 'Delete SPK BoQ Document');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_02}, 'Project', 'Project', 0, 0, 0, 112, 'Create Project Rebaseline');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_02}, 'Service Acceptance', 'Service Acceptance', 0, 0, 0, 113, 'Create Service Acceptance Document');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_02}, 'Service Acceptance', 'Service Acceptance', 0, 0, 0, 114, 'Read Service Acceptance Document');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_02}, 'Service Acceptance', 'Service Acceptance', 0, 0, 0, 115, 'Update Service Acceptance Document');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_02}, 'Service Acceptance', 'Service Acceptance', 0, 0, 0, 116, 'Delete Service Acceptance Document');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_02}, 'Contract', 'Contract', 0, 0, 0, 124, 'Manage Contract Depletion Value Warning Notification');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_02}, 'Trash Bin', 'Trash Bin', 0, 0, 0, 125, 'Read Trash Bin');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_02}, 'Trash Bin', 'Trash Bin', 0, 0, 0, 126, 'Restore Trash Bin');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_02}, 'Project', 'Project', 0, 0, 0, 127, 'Manage Project Reminder via Email and In App notif');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_02}, 'Material Monitoring', 'Material Monitoring', 0, 0, 0, 132, 'Upload File');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_02}, 'Material Monitoring', 'Material Monitoring', 0, 0, 0, 133, 'Read');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_02}, 'SPK', 'SPK', 0, 0, 0, 134, 'Update SPK Cost Allocation');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_02}, 'Tender', 'Tender', 0, 0, 0, 135, 'Show Tender Value');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_02}, 'Project', 'Project', 0, 0, 0, 136, 'Add Project Task Progress');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_02}, 'Well Monitoring', 'Well Monitoring', 0, 0, 0, 137, 'Read Well Monitoring Overview');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_02}, 'OE Generator', 'OE Generator', 0, 0, 0, 145, 'Read OE Benchmark');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_02}, 'OE Generator', 'OE Generator', 0, 0, 0, 146, 'Generate OE');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_02}, 'RKS Generator', 'RKS Generator', 0, 0, 0, 147, 'Read RKS Generator');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_02}, 'RKS Generator', 'RKS Generator', 0, 0, 0, 148, 'Preview RKS');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_02}, 'RKS Master Category', 'RKS Master Category', 0, 0, 0, 149, 'Read RKS Master Category');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_02}, 'RKS Master Category', 'RKS Master Category', 0, 0, 0, 150, 'Create RKS Master Category');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_02}, 'RKS Master Clause', 'RKS Master Clause', 0, 0, 0, 151, 'Read RKS Master Clause');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_02}, 'RKS Master Clause', 'RKS Master Clause', 0, 0, 0, 152, 'Create RKS Master Clause');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_02}, 'Well Monitoring', 'Well Monitoring', 0, 0, 0, 153, 'Read PHSS Wells');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_02}, 'Well Monitoring', 'Well Monitoring', 0, 0, 0, 155, 'Read PEP Wells');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_02}, 'Manage Custom Configurations', 'Manage Custom Configurations', 0, 0, 0, 129, 'Update');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_02}, 'Manage Custom Configurations', 'Manage Custom Configurations', 0, 0, 0, 130, 'Delete');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_02}, 'Manage Custom Configurations', 'Manage Custom Configurations', 0, 0, 0, 131, 'Create');

-- Operations & Surface Facilities - Read ({ACLID_03}), 35 seqs
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_03}, 'Contractor', 'Contractor', 0, 0, 0, 11, 'Read');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_03}, 'Unit', 'Unit', 0, 0, 0, 15, 'Read');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_03}, 'Contract', 'Contract', 0, 0, 0, 19, 'Read');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_03}, 'SPK', 'SPK', 0, 0, 0, 23, 'Read');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_03}, 'Field', 'Field', 0, 0, 0, 27, 'Read');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_03}, 'Contract', 'Contract', 0, 0, 0, 32, 'Read Contract BOQ');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_03}, 'Rkap', 'Rkap', 0, 0, 0, 33, 'Read Single Data');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_03}, 'Project', 'Project', 0, 0, 0, 37, 'Read');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_03}, 'Bank', 'Bank', 0, 0, 0, 41, 'Read');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_03}, 'Project', 'Project', 0, 0, 0, 46, 'Read Project Tasks');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_03}, 'Project', 'Project', 0, 0, 0, 52, 'Get Project Task BoQ');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_03}, 'Project', 'Project', 0, 0, 0, 55, 'Read Project Spending Plan');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_03}, 'Dashboard', 'Dashboard', 0, 0, 0, 68, 'Read Dashboard');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_03}, 'Tender', 'Tender', 0, 0, 0, 71, 'Get tender process categories');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_03}, 'Tender', 'Tender', 0, 0, 0, 75, 'Get tender processes');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_03}, 'Tender', 'Tender', 0, 0, 0, 79, 'Get Tender');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_03}, 'Tender', 'Tender', 0, 0, 0, 85, 'Get Process Histories');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_03}, 'Service Acceptance', 'Service Acceptance', 0, 0, 0, 88, 'Read');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_03}, 'Invoice', 'Invoice', 0, 0, 0, 92, 'Read');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_03}, 'Contract', 'Contract', 0, 0, 0, 97, 'Read Contract Document');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_03}, 'Project', 'Project', 0, 0, 0, 101, 'Read Project Document');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_03}, 'SPK', 'SPK', 0, 0, 0, 105, 'Read SPK Document');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_03}, 'SPK', 'SPK', 0, 0, 0, 109, 'Read SPK BoQ Document');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_03}, 'Service Acceptance', 'Service Acceptance', 0, 0, 0, 114, 'Read Service Acceptance Document');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_03}, 'Trash Bin', 'Trash Bin', 0, 0, 0, 125, 'Read Trash Bin');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_03}, 'Material Monitoring', 'Material Monitoring', 0, 0, 0, 133, 'Read');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_03}, 'Tender', 'Tender', 0, 0, 0, 135, 'Show Tender Value');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_03}, 'Well Monitoring', 'Well Monitoring', 0, 0, 0, 137, 'Read Well Monitoring Overview');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_03}, 'OE Generator', 'OE Generator', 0, 0, 0, 145, 'Read OE Benchmark');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_03}, 'RKS Generator', 'RKS Generator', 0, 0, 0, 147, 'Read RKS Generator');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_03}, 'RKS Master Category', 'RKS Master Category', 0, 0, 0, 149, 'Read RKS Master Category');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_03}, 'RKS Master Clause', 'RKS Master Clause', 0, 0, 0, 151, 'Read RKS Master Clause');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_03}, 'Well Monitoring', 'Well Monitoring', 0, 0, 0, 153, 'Read PHSS Wells');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_03}, 'Well Monitoring', 'Well Monitoring', 0, 0, 0, 155, 'Read PEP Wells');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_03}, 'Manage Custom Configurations', 'Manage Custom Configurations', 0, 0, 0, 128, 'Read');

-- Production Operations - Approval ({ACLID_04}), 21 seqs
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_04}, 'Contractor', 'Contractor', 0, 0, 0, 11, 'Read');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_04}, 'Unit', 'Unit', 0, 0, 0, 15, 'Read');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_04}, 'Contract', 'Contract', 0, 0, 0, 19, 'Read');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_04}, 'SPK', 'SPK', 0, 0, 0, 23, 'Read');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_04}, 'Field', 'Field', 0, 0, 0, 27, 'Read');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_04}, 'Contract', 'Contract', 0, 0, 0, 32, 'Read Contract BOQ');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_04}, 'Rkap', 'Rkap', 0, 0, 0, 33, 'Read Single Data');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_04}, 'Bank', 'Bank', 0, 0, 0, 41, 'Read');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_04}, 'SPK', 'SPK', 0, 0, 0, 58, 'SPK Approval');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_04}, 'Contract', 'Contract', 0, 0, 0, 63, 'Contract Approval');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_04}, 'Dashboard', 'Dashboard', 0, 0, 0, 68, 'Read Dashboard');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_04}, 'SPK', 'SPK', 0, 0, 0, 70, 'SPK BoQ Progress Approval');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_04}, 'Contract', 'Contract', 0, 0, 0, 97, 'Read Contract Document');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_04}, 'SPK', 'SPK', 0, 0, 0, 105, 'Read SPK Document');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_04}, 'SPK', 'SPK', 0, 0, 0, 109, 'Read SPK BoQ Document');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_04}, 'Trash Bin', 'Trash Bin', 0, 0, 0, 125, 'Read Trash Bin');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_04}, 'Material Monitoring', 'Material Monitoring', 0, 0, 0, 133, 'Read');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_04}, 'Well Monitoring', 'Well Monitoring', 0, 0, 0, 137, 'Read Well Monitoring Overview');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_04}, 'Well Monitoring', 'Well Monitoring', 0, 0, 0, 153, 'Read PHSS Wells');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_04}, 'Well Monitoring', 'Well Monitoring', 0, 0, 0, 155, 'Read PEP Wells');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_04}, 'Action Plan Approval', 'Action Plan Approval', 0, 0, 0, 161, 'Review Action Plan');

-- Production Operations - Modify ({ACLID_05}), 64 seqs
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_05}, 'Contractor', 'Contractor', 0, 0, 0, 11, 'Read');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_05}, 'Contractor', 'Contractor', 0, 0, 0, 12, 'Create');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_05}, 'Contractor', 'Contractor', 0, 0, 0, 13, 'Update');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_05}, 'Contractor', 'Contractor', 0, 0, 0, 14, 'Delete');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_05}, 'Unit', 'Unit', 0, 0, 0, 15, 'Read');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_05}, 'Unit', 'Unit', 0, 0, 0, 16, 'Create');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_05}, 'Unit', 'Unit', 0, 0, 0, 17, 'Update');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_05}, 'Unit', 'Unit', 0, 0, 0, 18, 'Delete');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_05}, 'Contract', 'Contract', 0, 0, 0, 19, 'Read');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_05}, 'Contract', 'Contract', 0, 0, 0, 20, 'Create');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_05}, 'Contract', 'Contract', 0, 0, 0, 21, 'Update');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_05}, 'Contract', 'Contract', 0, 0, 0, 22, 'Delete');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_05}, 'SPK', 'SPK', 0, 0, 0, 23, 'Read');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_05}, 'SPK', 'SPK', 0, 0, 0, 24, 'Create');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_05}, 'SPK', 'SPK', 0, 0, 0, 25, 'Update');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_05}, 'SPK', 'SPK', 0, 0, 0, 26, 'Delete');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_05}, 'Field', 'Field', 0, 0, 0, 27, 'Read');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_05}, 'Field', 'Field', 0, 0, 0, 28, 'Create');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_05}, 'Field', 'Field', 0, 0, 0, 29, 'Update');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_05}, 'Field', 'Field', 0, 0, 0, 30, 'Delete');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_05}, 'Contract', 'Contract', 0, 0, 0, 31, 'Upload Contract BOQ');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_05}, 'Contract', 'Contract', 0, 0, 0, 32, 'Read Contract BOQ');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_05}, 'Rkap', 'Rkap', 0, 0, 0, 33, 'Read Single Data');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_05}, 'Rkap', 'Rkap', 0, 0, 0, 34, 'Update Data');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_05}, 'Rkap', 'Rkap', 0, 0, 0, 35, 'Delete');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_05}, 'Rkap', 'Rkap', 0, 0, 0, 36, 'Create');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_05}, 'Bank', 'Bank', 0, 0, 0, 41, 'Read');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_05}, 'Bank', 'Bank', 0, 0, 0, 42, 'Create');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_05}, 'Bank', 'Bank', 0, 0, 0, 43, 'Update');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_05}, 'Bank', 'Bank', 0, 0, 0, 44, 'Delete');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_05}, 'SPK', 'SPK', 0, 0, 0, 57, 'Submit SPK');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_05}, 'SPK', 'SPK', 0, 0, 0, 60, 'Cancel SPK');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_05}, 'Contract', 'Contract', 0, 0, 0, 62, 'Submit');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_05}, 'Contract', 'Contract', 0, 0, 0, 64, 'Cancel Contract');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_05}, 'Contract', 'Contract', 0, 0, 0, 65, 'Finish Contract');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_05}, 'SPK', 'SPK', 0, 0, 0, 66, 'Finish SPK');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_05}, 'SPK', 'SPK', 0, 0, 0, 67, 'Input Progress');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_05}, 'Dashboard', 'Dashboard', 0, 0, 0, 68, 'Read Dashboard');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_05}, 'SPK', 'SPK', 0, 0, 0, 69, 'Release SPK');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_05}, 'SPK', 'SPK', 0, 0, 0, 87, 'Update SPK Remark');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_05}, 'Contract', 'Contract', 0, 0, 0, 96, 'Create Contract Document');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_05}, 'Contract', 'Contract', 0, 0, 0, 97, 'Read Contract Document');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_05}, 'Contract', 'Contract', 0, 0, 0, 98, 'Update Contract Document');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_05}, 'Contract', 'Contract', 0, 0, 0, 99, 'Delete Contract Document');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_05}, 'SPK', 'SPK', 0, 0, 0, 104, 'Create SPK Document');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_05}, 'SPK', 'SPK', 0, 0, 0, 105, 'Read SPK Document');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_05}, 'SPK', 'SPK', 0, 0, 0, 106, 'Update SPK Document');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_05}, 'SPK', 'SPK', 0, 0, 0, 107, 'Delete SPK Document');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_05}, 'SPK', 'SPK', 0, 0, 0, 108, 'Create SPK BoQ Document');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_05}, 'SPK', 'SPK', 0, 0, 0, 109, 'Read SPK BoQ Document');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_05}, 'SPK', 'SPK', 0, 0, 0, 110, 'Update SPK BoQ Document');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_05}, 'SPK', 'SPK', 0, 0, 0, 111, 'Delete SPK BoQ Document');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_05}, 'Contract', 'Contract', 0, 0, 0, 124, 'Manage Contract Depletion Value Warning Notification');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_05}, 'Trash Bin', 'Trash Bin', 0, 0, 0, 125, 'Read Trash Bin');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_05}, 'Trash Bin', 'Trash Bin', 0, 0, 0, 126, 'Restore Trash Bin');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_05}, 'Material Monitoring', 'Material Monitoring', 0, 0, 0, 132, 'Upload File');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_05}, 'Material Monitoring', 'Material Monitoring', 0, 0, 0, 133, 'Read');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_05}, 'SPK', 'SPK', 0, 0, 0, 134, 'Update SPK Cost Allocation');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_05}, 'Well Monitoring', 'Well Monitoring', 0, 0, 0, 137, 'Read Well Monitoring Overview');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_05}, 'Well Monitoring', 'Well Monitoring', 0, 0, 0, 153, 'Read PHSS Wells');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_05}, 'Well Monitoring', 'Well Monitoring', 0, 0, 0, 155, 'Read PEP Wells');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_05}, 'Manage Custom Configurations', 'Manage Custom Configurations', 0, 0, 0, 129, 'Update');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_05}, 'Manage Custom Configurations', 'Manage Custom Configurations', 0, 0, 0, 130, 'Delete');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_05}, 'Manage Custom Configurations', 'Manage Custom Configurations', 0, 0, 0, 131, 'Create');

-- Production Operations - Read ({ACLID_06}), 18 seqs
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_06}, 'Contractor', 'Contractor', 0, 0, 0, 11, 'Read');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_06}, 'Unit', 'Unit', 0, 0, 0, 15, 'Read');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_06}, 'Contract', 'Contract', 0, 0, 0, 19, 'Read');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_06}, 'SPK', 'SPK', 0, 0, 0, 23, 'Read');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_06}, 'Field', 'Field', 0, 0, 0, 27, 'Read');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_06}, 'Contract', 'Contract', 0, 0, 0, 32, 'Read Contract BOQ');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_06}, 'Rkap', 'Rkap', 0, 0, 0, 33, 'Read Single Data');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_06}, 'Bank', 'Bank', 0, 0, 0, 41, 'Read');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_06}, 'Dashboard', 'Dashboard', 0, 0, 0, 68, 'Read Dashboard');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_06}, 'Contract', 'Contract', 0, 0, 0, 97, 'Read Contract Document');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_06}, 'SPK', 'SPK', 0, 0, 0, 105, 'Read SPK Document');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_06}, 'SPK', 'SPK', 0, 0, 0, 109, 'Read SPK BoQ Document');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_06}, 'Trash Bin', 'Trash Bin', 0, 0, 0, 125, 'Read Trash Bin');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_06}, 'Material Monitoring', 'Material Monitoring', 0, 0, 0, 133, 'Read');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_06}, 'Well Monitoring', 'Well Monitoring', 0, 0, 0, 137, 'Read Well Monitoring Overview');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_06}, 'Well Monitoring', 'Well Monitoring', 0, 0, 0, 153, 'Read PHSS Wells');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_06}, 'Well Monitoring', 'Well Monitoring', 0, 0, 0, 155, 'Read PEP Wells');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_06}, 'Manage Custom Configurations', 'Manage Custom Configurations', 0, 0, 0, 128, 'Read');

-- Projects - Approval ({ACLID_07}), 38 seqs
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_07}, 'Contractor', 'Contractor', 0, 0, 0, 11, 'Read');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_07}, 'Unit', 'Unit', 0, 0, 0, 15, 'Read');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_07}, 'Contract', 'Contract', 0, 0, 0, 19, 'Read');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_07}, 'SPK', 'SPK', 0, 0, 0, 23, 'Read');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_07}, 'Field', 'Field', 0, 0, 0, 27, 'Read');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_07}, 'Contract', 'Contract', 0, 0, 0, 32, 'Read Contract BOQ');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_07}, 'Rkap', 'Rkap', 0, 0, 0, 33, 'Read Single Data');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_07}, 'Project', 'Project', 0, 0, 0, 37, 'Read');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_07}, 'Bank', 'Bank', 0, 0, 0, 41, 'Read');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_07}, 'Project', 'Project', 0, 0, 0, 46, 'Read Project Tasks');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_07}, 'Project', 'Project', 0, 0, 0, 52, 'Get Project Task BoQ');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_07}, 'Project', 'Project', 0, 0, 0, 54, 'Project Approval');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_07}, 'Project', 'Project', 0, 0, 0, 55, 'Read Project Spending Plan');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_07}, 'SPK', 'SPK', 0, 0, 0, 58, 'SPK Approval');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_07}, 'Contract', 'Contract', 0, 0, 0, 63, 'Contract Approval');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_07}, 'Dashboard', 'Dashboard', 0, 0, 0, 68, 'Read Dashboard');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_07}, 'SPK', 'SPK', 0, 0, 0, 70, 'SPK BoQ Progress Approval');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_07}, 'Tender', 'Tender', 0, 0, 0, 71, 'Get tender process categories');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_07}, 'Tender', 'Tender', 0, 0, 0, 75, 'Get tender processes');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_07}, 'Tender', 'Tender', 0, 0, 0, 79, 'Get Tender');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_07}, 'Tender', 'Tender', 0, 0, 0, 85, 'Get Process Histories');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_07}, 'Service Acceptance', 'Service Acceptance', 0, 0, 0, 88, 'Read');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_07}, 'Invoice', 'Invoice', 0, 0, 0, 92, 'Read');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_07}, 'Contract', 'Contract', 0, 0, 0, 97, 'Read Contract Document');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_07}, 'Project', 'Project', 0, 0, 0, 101, 'Read Project Document');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_07}, 'SPK', 'SPK', 0, 0, 0, 105, 'Read SPK Document');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_07}, 'SPK', 'SPK', 0, 0, 0, 109, 'Read SPK BoQ Document');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_07}, 'Service Acceptance', 'Service Acceptance', 0, 0, 0, 114, 'Read Service Acceptance Document');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_07}, 'Trash Bin', 'Trash Bin', 0, 0, 0, 125, 'Read Trash Bin');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_07}, 'Material Monitoring', 'Material Monitoring', 0, 0, 0, 133, 'Read');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_07}, 'Tender', 'Tender', 0, 0, 0, 135, 'Show Tender Value');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_07}, 'Well Monitoring', 'Well Monitoring', 0, 0, 0, 137, 'Read Well Monitoring Overview');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_07}, 'OE Generator', 'OE Generator', 0, 0, 0, 145, 'Read OE Benchmark');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_07}, 'RKS Generator', 'RKS Generator', 0, 0, 0, 147, 'Read RKS Generator');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_07}, 'RKS Master Category', 'RKS Master Category', 0, 0, 0, 149, 'Read RKS Master Category');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_07}, 'RKS Master Clause', 'RKS Master Clause', 0, 0, 0, 151, 'Read RKS Master Clause');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_07}, 'Well Monitoring', 'Well Monitoring', 0, 0, 0, 153, 'Read PHSS Wells');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_07}, 'Well Monitoring', 'Well Monitoring', 0, 0, 0, 155, 'Read PEP Wells');

-- Projects - Modify ({ACLID_08}), 125 seqs
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_08}, 'Contractor', 'Contractor', 0, 0, 0, 11, 'Read');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_08}, 'Contractor', 'Contractor', 0, 0, 0, 12, 'Create');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_08}, 'Contractor', 'Contractor', 0, 0, 0, 13, 'Update');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_08}, 'Contractor', 'Contractor', 0, 0, 0, 14, 'Delete');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_08}, 'Unit', 'Unit', 0, 0, 0, 15, 'Read');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_08}, 'Unit', 'Unit', 0, 0, 0, 16, 'Create');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_08}, 'Unit', 'Unit', 0, 0, 0, 17, 'Update');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_08}, 'Unit', 'Unit', 0, 0, 0, 18, 'Delete');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_08}, 'Contract', 'Contract', 0, 0, 0, 19, 'Read');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_08}, 'Contract', 'Contract', 0, 0, 0, 20, 'Create');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_08}, 'Contract', 'Contract', 0, 0, 0, 21, 'Update');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_08}, 'Contract', 'Contract', 0, 0, 0, 22, 'Delete');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_08}, 'SPK', 'SPK', 0, 0, 0, 23, 'Read');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_08}, 'SPK', 'SPK', 0, 0, 0, 24, 'Create');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_08}, 'SPK', 'SPK', 0, 0, 0, 25, 'Update');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_08}, 'SPK', 'SPK', 0, 0, 0, 26, 'Delete');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_08}, 'Field', 'Field', 0, 0, 0, 27, 'Read');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_08}, 'Field', 'Field', 0, 0, 0, 28, 'Create');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_08}, 'Field', 'Field', 0, 0, 0, 29, 'Update');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_08}, 'Field', 'Field', 0, 0, 0, 30, 'Delete');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_08}, 'Contract', 'Contract', 0, 0, 0, 31, 'Upload Contract BOQ');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_08}, 'Contract', 'Contract', 0, 0, 0, 32, 'Read Contract BOQ');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_08}, 'Rkap', 'Rkap', 0, 0, 0, 33, 'Read Single Data');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_08}, 'Rkap', 'Rkap', 0, 0, 0, 34, 'Update Data');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_08}, 'Rkap', 'Rkap', 0, 0, 0, 35, 'Delete');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_08}, 'Rkap', 'Rkap', 0, 0, 0, 36, 'Create');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_08}, 'Project', 'Project', 0, 0, 0, 37, 'Read');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_08}, 'Project', 'Project', 0, 0, 0, 38, 'Create');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_08}, 'Project', 'Project', 0, 0, 0, 39, 'Update');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_08}, 'Project', 'Project', 0, 0, 0, 40, 'Delete');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_08}, 'Bank', 'Bank', 0, 0, 0, 41, 'Read');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_08}, 'Bank', 'Bank', 0, 0, 0, 42, 'Create');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_08}, 'Bank', 'Bank', 0, 0, 0, 43, 'Update');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_08}, 'Bank', 'Bank', 0, 0, 0, 44, 'Delete');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_08}, 'Project', 'Project', 0, 0, 0, 45, 'Upload Project Tasks');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_08}, 'Project', 'Project', 0, 0, 0, 46, 'Read Project Tasks');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_08}, 'Project', 'Project', 0, 0, 0, 47, 'Set Project Task Remarks');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_08}, 'Project', 'Project', 0, 0, 0, 48, 'Update Project Task Status');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_08}, 'Project', 'Project', 0, 0, 0, 49, 'Set Project Task Assignee');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_08}, 'Project', 'Project', 0, 0, 0, 50, 'Create Project Task');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_08}, 'Project', 'Project', 0, 0, 0, 51, 'Set Project Task BoQ');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_08}, 'Project', 'Project', 0, 0, 0, 52, 'Get Project Task BoQ');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_08}, 'Project', 'Project', 0, 0, 0, 53, 'Submit Project');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_08}, 'Project', 'Project', 0, 0, 0, 55, 'Read Project Spending Plan');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_08}, 'Project', 'Project', 0, 0, 0, 56, 'Update Project Spending Plan');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_08}, 'SPK', 'SPK', 0, 0, 0, 57, 'Submit SPK');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_08}, 'Project', 'Project', 0, 0, 0, 59, 'Cancel Project');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_08}, 'SPK', 'SPK', 0, 0, 0, 60, 'Cancel SPK');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_08}, 'Project', 'Project', 0, 0, 0, 61, 'Finish Project');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_08}, 'Contract', 'Contract', 0, 0, 0, 62, 'Submit');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_08}, 'Contract', 'Contract', 0, 0, 0, 64, 'Cancel Contract');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_08}, 'Contract', 'Contract', 0, 0, 0, 65, 'Finish Contract');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_08}, 'SPK', 'SPK', 0, 0, 0, 66, 'Finish SPK');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_08}, 'SPK', 'SPK', 0, 0, 0, 67, 'Input Progress');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_08}, 'Dashboard', 'Dashboard', 0, 0, 0, 68, 'Read Dashboard');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_08}, 'SPK', 'SPK', 0, 0, 0, 69, 'Release SPK');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_08}, 'Tender', 'Tender', 0, 0, 0, 71, 'Get tender process categories');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_08}, 'Tender', 'Tender', 0, 0, 0, 72, 'Create tender process categories');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_08}, 'Tender', 'Tender', 0, 0, 0, 73, 'Update tender process categories');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_08}, 'Tender', 'Tender', 0, 0, 0, 74, 'Delete tender process categories');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_08}, 'Tender', 'Tender', 0, 0, 0, 75, 'Get tender processes');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_08}, 'Tender', 'Tender', 0, 0, 0, 76, 'Create tender processes');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_08}, 'Tender', 'Tender', 0, 0, 0, 77, 'Update tender processes');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_08}, 'Tender', 'Tender', 0, 0, 0, 78, 'Delete tender processes');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_08}, 'Tender', 'Tender', 0, 0, 0, 79, 'Get Tender');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_08}, 'Tender', 'Tender', 0, 0, 0, 80, 'Create Tender');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_08}, 'Tender', 'Tender', 0, 0, 0, 81, 'Update Tender');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_08}, 'Tender', 'Tender', 0, 0, 0, 82, 'Update Tender Contract');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_08}, 'Tender', 'Tender', 0, 0, 0, 83, 'Delete Tender');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_08}, 'Tender', 'Tender', 0, 0, 0, 84, 'Update Tender Actual Timeline');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_08}, 'Tender', 'Tender', 0, 0, 0, 85, 'Get Process Histories');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_08}, 'Tender', 'Tender', 0, 0, 0, 86, 'Skip Process');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_08}, 'SPK', 'SPK', 0, 0, 0, 87, 'Update SPK Remark');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_08}, 'Service Acceptance', 'Service Acceptance', 0, 0, 0, 88, 'Read');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_08}, 'Service Acceptance', 'Service Acceptance', 0, 0, 0, 89, 'Update');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_08}, 'Service Acceptance', 'Service Acceptance', 0, 0, 0, 90, 'Delete');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_08}, 'Service Acceptance', 'Service Acceptance', 0, 0, 0, 91, 'Create');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_08}, 'Invoice', 'Invoice', 0, 0, 0, 92, 'Read');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_08}, 'Invoice', 'Invoice', 0, 0, 0, 93, 'Create');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_08}, 'Invoice', 'Invoice', 0, 0, 0, 94, 'Update');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_08}, 'Invoice', 'Invoice', 0, 0, 0, 95, 'Delete');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_08}, 'Contract', 'Contract', 0, 0, 0, 96, 'Create Contract Document');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_08}, 'Contract', 'Contract', 0, 0, 0, 97, 'Read Contract Document');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_08}, 'Contract', 'Contract', 0, 0, 0, 98, 'Update Contract Document');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_08}, 'Contract', 'Contract', 0, 0, 0, 99, 'Delete Contract Document');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_08}, 'Project', 'Project', 0, 0, 0, 100, 'Create Project Document');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_08}, 'Project', 'Project', 0, 0, 0, 101, 'Read Project Document');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_08}, 'Project', 'Project', 0, 0, 0, 102, 'Update Project Document');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_08}, 'Project', 'Project', 0, 0, 0, 103, 'Delete Project Document');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_08}, 'SPK', 'SPK', 0, 0, 0, 104, 'Create SPK Document');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_08}, 'SPK', 'SPK', 0, 0, 0, 105, 'Read SPK Document');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_08}, 'SPK', 'SPK', 0, 0, 0, 106, 'Update SPK Document');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_08}, 'SPK', 'SPK', 0, 0, 0, 107, 'Delete SPK Document');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_08}, 'SPK', 'SPK', 0, 0, 0, 108, 'Create SPK BoQ Document');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_08}, 'SPK', 'SPK', 0, 0, 0, 109, 'Read SPK BoQ Document');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_08}, 'SPK', 'SPK', 0, 0, 0, 110, 'Update SPK BoQ Document');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_08}, 'SPK', 'SPK', 0, 0, 0, 111, 'Delete SPK BoQ Document');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_08}, 'Project', 'Project', 0, 0, 0, 112, 'Create Project Rebaseline');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_08}, 'Service Acceptance', 'Service Acceptance', 0, 0, 0, 113, 'Create Service Acceptance Document');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_08}, 'Service Acceptance', 'Service Acceptance', 0, 0, 0, 114, 'Read Service Acceptance Document');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_08}, 'Service Acceptance', 'Service Acceptance', 0, 0, 0, 115, 'Update Service Acceptance Document');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_08}, 'Service Acceptance', 'Service Acceptance', 0, 0, 0, 116, 'Delete Service Acceptance Document');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_08}, 'Contract', 'Contract', 0, 0, 0, 124, 'Manage Contract Depletion Value Warning Notification');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_08}, 'Trash Bin', 'Trash Bin', 0, 0, 0, 125, 'Read Trash Bin');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_08}, 'Trash Bin', 'Trash Bin', 0, 0, 0, 126, 'Restore Trash Bin');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_08}, 'Project', 'Project', 0, 0, 0, 127, 'Manage Project Reminder via Email and In App notif');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_08}, 'Material Monitoring', 'Material Monitoring', 0, 0, 0, 132, 'Upload File');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_08}, 'Material Monitoring', 'Material Monitoring', 0, 0, 0, 133, 'Read');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_08}, 'SPK', 'SPK', 0, 0, 0, 134, 'Update SPK Cost Allocation');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_08}, 'Tender', 'Tender', 0, 0, 0, 135, 'Show Tender Value');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_08}, 'Project', 'Project', 0, 0, 0, 136, 'Add Project Task Progress');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_08}, 'Well Monitoring', 'Well Monitoring', 0, 0, 0, 137, 'Read Well Monitoring Overview');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_08}, 'OE Generator', 'OE Generator', 0, 0, 0, 145, 'Read OE Benchmark');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_08}, 'OE Generator', 'OE Generator', 0, 0, 0, 146, 'Generate OE');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_08}, 'RKS Generator', 'RKS Generator', 0, 0, 0, 147, 'Read RKS Generator');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_08}, 'RKS Generator', 'RKS Generator', 0, 0, 0, 148, 'Preview RKS');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_08}, 'RKS Master Category', 'RKS Master Category', 0, 0, 0, 149, 'Read RKS Master Category');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_08}, 'RKS Master Category', 'RKS Master Category', 0, 0, 0, 150, 'Create RKS Master Category');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_08}, 'RKS Master Clause', 'RKS Master Clause', 0, 0, 0, 151, 'Read RKS Master Clause');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_08}, 'RKS Master Clause', 'RKS Master Clause', 0, 0, 0, 152, 'Create RKS Master Clause');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_08}, 'Well Monitoring', 'Well Monitoring', 0, 0, 0, 153, 'Read PHSS Wells');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_08}, 'Well Monitoring', 'Well Monitoring', 0, 0, 0, 155, 'Read PEP Wells');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_08}, 'Manage Custom Configurations', 'Manage Custom Configurations', 0, 0, 0, 129, 'Update');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_08}, 'Manage Custom Configurations', 'Manage Custom Configurations', 0, 0, 0, 130, 'Delete');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_08}, 'Manage Custom Configurations', 'Manage Custom Configurations', 0, 0, 0, 131, 'Create');

-- Projects - Read ({ACLID_09}), 35 seqs
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_09}, 'Contractor', 'Contractor', 0, 0, 0, 11, 'Read');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_09}, 'Unit', 'Unit', 0, 0, 0, 15, 'Read');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_09}, 'Contract', 'Contract', 0, 0, 0, 19, 'Read');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_09}, 'SPK', 'SPK', 0, 0, 0, 23, 'Read');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_09}, 'Field', 'Field', 0, 0, 0, 27, 'Read');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_09}, 'Contract', 'Contract', 0, 0, 0, 32, 'Read Contract BOQ');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_09}, 'Rkap', 'Rkap', 0, 0, 0, 33, 'Read Single Data');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_09}, 'Project', 'Project', 0, 0, 0, 37, 'Read');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_09}, 'Bank', 'Bank', 0, 0, 0, 41, 'Read');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_09}, 'Project', 'Project', 0, 0, 0, 46, 'Read Project Tasks');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_09}, 'Project', 'Project', 0, 0, 0, 52, 'Get Project Task BoQ');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_09}, 'Project', 'Project', 0, 0, 0, 55, 'Read Project Spending Plan');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_09}, 'Dashboard', 'Dashboard', 0, 0, 0, 68, 'Read Dashboard');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_09}, 'Tender', 'Tender', 0, 0, 0, 71, 'Get tender process categories');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_09}, 'Tender', 'Tender', 0, 0, 0, 75, 'Get tender processes');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_09}, 'Tender', 'Tender', 0, 0, 0, 79, 'Get Tender');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_09}, 'Tender', 'Tender', 0, 0, 0, 85, 'Get Process Histories');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_09}, 'Service Acceptance', 'Service Acceptance', 0, 0, 0, 88, 'Read');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_09}, 'Invoice', 'Invoice', 0, 0, 0, 92, 'Read');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_09}, 'Contract', 'Contract', 0, 0, 0, 97, 'Read Contract Document');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_09}, 'Project', 'Project', 0, 0, 0, 101, 'Read Project Document');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_09}, 'SPK', 'SPK', 0, 0, 0, 105, 'Read SPK Document');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_09}, 'SPK', 'SPK', 0, 0, 0, 109, 'Read SPK BoQ Document');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_09}, 'Service Acceptance', 'Service Acceptance', 0, 0, 0, 114, 'Read Service Acceptance Document');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_09}, 'Trash Bin', 'Trash Bin', 0, 0, 0, 125, 'Read Trash Bin');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_09}, 'Material Monitoring', 'Material Monitoring', 0, 0, 0, 133, 'Read');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_09}, 'Tender', 'Tender', 0, 0, 0, 135, 'Show Tender Value');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_09}, 'Well Monitoring', 'Well Monitoring', 0, 0, 0, 137, 'Read Well Monitoring Overview');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_09}, 'OE Generator', 'OE Generator', 0, 0, 0, 145, 'Read OE Benchmark');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_09}, 'RKS Generator', 'RKS Generator', 0, 0, 0, 147, 'Read RKS Generator');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_09}, 'RKS Master Category', 'RKS Master Category', 0, 0, 0, 149, 'Read RKS Master Category');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_09}, 'RKS Master Clause', 'RKS Master Clause', 0, 0, 0, 151, 'Read RKS Master Clause');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_09}, 'Well Monitoring', 'Well Monitoring', 0, 0, 0, 153, 'Read PHSS Wells');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_09}, 'Well Monitoring', 'Well Monitoring', 0, 0, 0, 155, 'Read PEP Wells');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_09}, 'Manage Custom Configurations', 'Manage Custom Configurations', 0, 0, 0, 128, 'Read');

-- Subsurface Development Area 1 - Approval ({ACLID_10}), 4 seqs
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_10}, 'Well Monitoring', 'Well Monitoring', 0, 0, 0, 137, 'Read Well Monitoring Overview');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_10}, 'Well Monitoring', 'Well Monitoring', 0, 0, 0, 153, 'Read PHSS Wells');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_10}, 'Action Plan Approval', 'Action Plan Approval', 0, 0, 0, 162, 'Approve Action Plan');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_10}, 'Action Plan Approval', 'Action Plan Approval', 0, 0, 0, 163, 'Reject Action Plan');

-- Subsurface Development Area 1 - Modify ({ACLID_11}), 7 seqs
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_11}, 'Well Monitoring', 'Well Monitoring', 0, 0, 0, 137, 'Read Well Monitoring Overview');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_11}, 'PHANTOM_Modify_Well_Data_139', 'PHANTOM_Modify_Well_Data_139', 0, 0, 0, 139, 'Modify Well Data');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_11}, 'Well Monitoring', 'Well Monitoring', 0, 0, 0, 153, 'Read PHSS Wells');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_11}, 'Well Monitoring', 'Well Monitoring', 0, 0, 0, 154, 'Modify PHSS Wells');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_11}, 'Manage Custom Configurations', 'Manage Custom Configurations', 0, 0, 0, 129, 'Update');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_11}, 'Manage Custom Configurations', 'Manage Custom Configurations', 0, 0, 0, 130, 'Delete');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_11}, 'Manage Custom Configurations', 'Manage Custom Configurations', 0, 0, 0, 131, 'Create');

-- Subsurface Development Area 1 - Read ({ACLID_12}), 3 seqs
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_12}, 'Well Monitoring', 'Well Monitoring', 0, 0, 0, 137, 'Read Well Monitoring Overview');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_12}, 'Well Monitoring', 'Well Monitoring', 0, 0, 0, 153, 'Read PHSS Wells');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_12}, 'Manage Custom Configurations', 'Manage Custom Configurations', 0, 0, 0, 128, 'Read');

-- Subsurface Development Area 2 - Approval ({ACLID_13}), 4 seqs
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_13}, 'Well Monitoring', 'Well Monitoring', 0, 0, 0, 137, 'Read Well Monitoring Overview');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_13}, 'Well Monitoring', 'Well Monitoring', 0, 0, 0, 155, 'Read PEP Wells');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_13}, 'Action Plan Approval', 'Action Plan Approval', 0, 0, 0, 162, 'Approve Action Plan');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_13}, 'Action Plan Approval', 'Action Plan Approval', 0, 0, 0, 163, 'Reject Action Plan');

-- Subsurface Development Area 2 - Modify ({ACLID_14}), 7 seqs
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_14}, 'Well Monitoring', 'Well Monitoring', 0, 0, 0, 137, 'Read Well Monitoring Overview');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_14}, 'PHANTOM_Modify_Well_Data_139', 'PHANTOM_Modify_Well_Data_139', 0, 0, 0, 139, 'Modify Well Data');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_14}, 'Well Monitoring', 'Well Monitoring', 0, 0, 0, 155, 'Read PEP Wells');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_14}, 'Well Monitoring', 'Well Monitoring', 0, 0, 0, 156, 'Modify PEP Wells');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_14}, 'Manage Custom Configurations', 'Manage Custom Configurations', 0, 0, 0, 129, 'Update');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_14}, 'Manage Custom Configurations', 'Manage Custom Configurations', 0, 0, 0, 130, 'Delete');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_14}, 'Manage Custom Configurations', 'Manage Custom Configurations', 0, 0, 0, 131, 'Create');

-- Subsurface Development Area 2 - Read ({ACLID_15}), 3 seqs
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_15}, 'Well Monitoring', 'Well Monitoring', 0, 0, 0, 137, 'Read Well Monitoring Overview');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_15}, 'Well Monitoring', 'Well Monitoring', 0, 0, 0, 155, 'Read PEP Wells');
Insert into ACL
   (ACLID, URLPATH, COMPONENTID, HIDDEN, READONLY, DISABLED, SEQ, PAGE)
 Values
   ({ACLID_15}, 'Manage Custom Configurations', 'Manage Custom Configurations', 0, 0, 0, 128, 'Read');


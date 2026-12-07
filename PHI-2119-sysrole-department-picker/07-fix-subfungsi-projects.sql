-- PHI-2119: mock_auth_sessions SUBFUNGSI / subfunc "Project" or "PROJECT" -> "PROJECTS".
-- Why: organization.retina_department_mapping has the key "Projects" (case-insensitive match).
-- "Project" and "PROJECT" do not match it, so the login maps the user to no department.
-- The closing quote in each pattern keeps "PROJECTS" itself unchanged. Rerunning the script is safe.

-- 1. Preview
SELECT username, stage
FROM mock_auth_sessions
WHERE payload COLLATE Latin1_General_CI_AS LIKE '%"SUBFUNGSI":"Project"%'
   OR payload COLLATE Latin1_General_CI_AS LIKE '%"SUBFUNGSI": "Project"%'
   OR payload COLLATE Latin1_General_CI_AS LIKE '%"subfunc":"Project"%'
   OR payload COLLATE Latin1_General_CI_AS LIKE '%"subfunc": "Project"%'
ORDER BY username, stage;

-- 2. Update
BEGIN TRAN;

UPDATE mock_auth_sessions
SET payload =
    REPLACE(REPLACE(REPLACE(REPLACE(payload COLLATE Latin1_General_CI_AS,
        '"SUBFUNGSI":"Project"',  '"SUBFUNGSI":"PROJECTS"'),
        '"SUBFUNGSI": "Project"', '"SUBFUNGSI": "PROJECTS"'),
        '"subfunc":"Project"',    '"subfunc":"PROJECTS"'),
        '"subfunc": "Project"',   '"subfunc": "PROJECTS"')
WHERE payload COLLATE Latin1_General_CI_AS LIKE '%"SUBFUNGSI":"Project"%'
   OR payload COLLATE Latin1_General_CI_AS LIKE '%"SUBFUNGSI": "Project"%'
   OR payload COLLATE Latin1_General_CI_AS LIKE '%"subfunc":"Project"%'
   OR payload COLLATE Latin1_General_CI_AS LIKE '%"subfunc": "Project"%';

SELECT @@ROWCOUNT AS rows_updated;

-- 3. Check: this must return 0 rows, then COMMIT. Otherwise ROLLBACK.
SELECT username, stage
FROM mock_auth_sessions
WHERE payload COLLATE Latin1_General_CI_AS LIKE '%"SUBFUNGSI":"Project"%'
   OR payload COLLATE Latin1_General_CI_AS LIKE '%"SUBFUNGSI": "Project"%'
   OR payload COLLATE Latin1_General_CI_AS LIKE '%"subfunc":"Project"%'
   OR payload COLLATE Latin1_General_CI_AS LIKE '%"subfunc": "Project"%';

-- COMMIT;
-- ROLLBACK;

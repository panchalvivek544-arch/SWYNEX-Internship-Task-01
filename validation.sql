-- Test 1: Expected 4 rows and the four supplied candidate IDs.
SELECT COUNT(*) AS candidate_application_count
FROM JobApplications;

-- Test 2: Verify candidate/job/status mapping.
SELECT c.candidate_id, c.full_name, j.job_title, a.status
FROM JobApplications a
JOIN Candidates c ON c.candidate_id = a.candidate_id
JOIN Jobs j ON j.job_id = a.job_id
ORDER BY a.application_id;

-- Test 3: Foreign-key integrity. Expected: no rows.
PRAGMA foreign_key_check;

-- Test 4: Invalid status should be rejected by CHECK constraint.
-- Run separately; expected error: CHECK constraint failed.
INSERT INTO JobApplications (candidate_id, job_id, status)
VALUES ('C001', 1, 'Unknown Status');

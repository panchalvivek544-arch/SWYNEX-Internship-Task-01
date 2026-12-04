-- Synthetic demo accounts. Password values are placeholders, not usable credentials.
INSERT INTO Users (user_id, email, password_hash, role) VALUES
(1, 'rahul@example.com', 'NOT_FOR_LOGIN_DEMO_ONLY', 'Candidate'),
(2, 'amit@example.com', 'NOT_FOR_LOGIN_DEMO_ONLY', 'Candidate'),
(3, 'neha@example.com', 'NOT_FOR_LOGIN_DEMO_ONLY', 'Candidate'),
(4, 'priya@example.com', 'NOT_FOR_LOGIN_DEMO_ONLY', 'Candidate'),
(5, 'recruiter@example.com', 'NOT_FOR_LOGIN_DEMO_ONLY', 'Recruiter');

INSERT INTO Candidates (candidate_id, user_id, full_name) VALUES
('C001', 1, 'Rahul'),
('C002', 2, 'Amit'),
('C003', 3, 'Neha'),
('C004', 4, 'Priya');

INSERT INTO Recruiters (recruiter_id, user_id, full_name, department) VALUES
('R001', 5, 'Demo Recruiter', 'HR');

INSERT INTO Jobs (job_id, job_title, description) VALUES
(1, 'Python Developer', 'Python development role'),
(2, 'Web Developer', 'Web development role'),
(3, '.NET Developer', '.NET development role'),
(4, 'UI Designer', 'UI design role');

INSERT INTO JobApplications (application_id, candidate_id, job_id, status) VALUES
(1, 'C001', 1, 'Applied'),
(2, 'C002', 2, 'Under Review'),
(3, 'C003', 3, 'Shortlisted'),
(4, 'C004', 4, 'Rejected');

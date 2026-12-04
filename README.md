# SWYNEX Internship – Task 01: Design Candidate Workflow

## Assignment
Design a candidate workflow for a simulated recruitment portal. The required output is a workflow and database schema, with validation evidence, a short report/README, and an original-to-output workflow.

## Input and provenance
The provided practice input was uploaded in this chat as a one-page PDF table (not as a native `.csv` file). It contains four records and these fields: Candidateid, Name, E-mail, Jobrole, Status. The four records used are:
- C001, Rahul, rahul@example.com, Python Developer, Applied
- C002, Amit, amit@example.com, Web Developer, under review
- C003, Neha, neha@example.com, .Net Developer, shortlisted
- C004, Priya, priya@example.com, UI Designer, rejected

The original status capitalization is retained in the source description. In the database, status values are normalized to `Under Review`, `Shortlisted`, and `Rejected` for consistent validation. No extra real-person data was added.

## Proposed workflow
States: Applied, Under Review, Shortlisted, Interview Scheduled, Selected, Rejected, Withdrawn.

Allowed transitions:
- Recruiter: Applied -> Under Review
- Recruiter: Under Review -> Shortlisted or Rejected
- Recruiter: Shortlisted -> Interview Scheduled or Rejected
- Recruiter: Interview Scheduled -> Selected or Rejected
- Candidate: Applied / Under Review / Shortlisted / Interview Scheduled -> Withdrawn

Selected, Rejected, and Withdrawn are terminal states. A candidate may view their own application and withdraw it before a final decision. A recruiter may view applications and perform the recruiter transitions. The backend must enforce these permissions; the schema's CHECK constraints alone do not enforce actor authorization.

## Database schema
Six SQLite tables:
1. `Users`: login identity and role.
2. `Candidates`: candidate profile linked to `Users`.
3. `Recruiters`: recruiter profile linked to `Users`.
4. `Jobs`: job roles.
5. `JobApplications`: candidate-to-job application and current status.
6. `ApplicationStatusHistory`: audit history of status changes.

Primary keys and foreign keys are defined in `schema.sql`. Foreign-key enforcement must be enabled on every SQLite connection using `PRAGMA foreign_keys = ON;`.

## Synthetic demo note
The supplied practice data has no login credentials and no recruiter record. A synthetic demo recruiter and user records were added only to demonstrate relationships. `NOT_FOR_LOGIN_DEMO_ONLY` is a placeholder, not a real password hash and cannot be used to log in. Authentication is not implemented in this task.

## Validation
See `validation_results.csv` and `validation.sql`.
- Test 1 checks that four applications are present.
- Test 2 checks the candidate, job, and status mapping.
- Test 3 checks foreign-key integrity (expected no rows).
- Test 4 checks that an unsupported status is rejected by a database CHECK constraint.

## Original-to-output workflow
1. Read the provided practice input.
2. Map its five source columns to candidate, user, job, and application records.
3. Normalize status text to the approved state labels.
4. Insert the four candidate applications into SQLite.
5. Query joined tables to reproduce candidate ID, name, email, job role, and status.
6. Validate row count, mappings, foreign keys, and invalid status handling.

## Setup
1. Open SQLiteOnline or another SQLite-compatible editor.
2. Create/open a SQLite database.
3. Run `schema.sql`.
4. Run `seed_data.sql`.
5. Run the SELECT statements in `validation.sql` (do not run the final invalid INSERT with the other statements; it is expected to fail).
6. Compare the output with `validation_results.csv`.

## Limitations and assumptions
- This is a simulated practice project, not a real recruitment system.
- The task brief references `practice-data.csv`; the file received in this chat was a PDF-rendered table. A native CSV was not received.
- The proposed additional states and transitions are design assumptions because the task brief does not prescribe exact states.
- No frontend, backend API, production authentication, email notifications, interview calendar, or deployment is included in Task 01.
- The candidate's email is stored in `Users`; the profile is linked by `user_id`.

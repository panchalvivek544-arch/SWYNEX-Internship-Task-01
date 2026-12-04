PRAGMA foreign_keys = ON;

CREATE TABLE IF NOT EXISTS Users (
    user_id INTEGER PRIMARY KEY AUTOINCREMENT,
    email TEXT NOT NULL UNIQUE,
    password_hash TEXT NOT NULL,
    role TEXT NOT NULL CHECK(role IN ('Candidate', 'Recruiter')),
    created_at TEXT DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE IF NOT EXISTS Candidates (
    candidate_id TEXT PRIMARY KEY,
    user_id INTEGER UNIQUE NOT NULL,
    full_name TEXT NOT NULL,
    FOREIGN KEY (user_id) REFERENCES Users(user_id)
);

CREATE TABLE IF NOT EXISTS Recruiters (
    recruiter_id TEXT PRIMARY KEY,
    user_id INTEGER UNIQUE NOT NULL,
    full_name TEXT NOT NULL,
    department TEXT,
    FOREIGN KEY (user_id) REFERENCES Users(user_id)
);

CREATE TABLE IF NOT EXISTS Jobs (
    job_id INTEGER PRIMARY KEY AUTOINCREMENT,
    job_title TEXT NOT NULL,
    description TEXT,
    is_active INTEGER NOT NULL DEFAULT 1 CHECK(is_active IN (0, 1))
);

CREATE TABLE IF NOT EXISTS JobApplications (
    application_id INTEGER PRIMARY KEY AUTOINCREMENT,
    candidate_id TEXT NOT NULL,
    job_id INTEGER NOT NULL,
    status TEXT NOT NULL CHECK(status IN (
        'Applied', 'Under Review', 'Shortlisted',
        'Interview Scheduled', 'Selected', 'Rejected', 'Withdrawn'
    )),
    applied_at TEXT DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (candidate_id) REFERENCES Candidates(candidate_id),
    FOREIGN KEY (job_id) REFERENCES Jobs(job_id)
);

CREATE TABLE IF NOT EXISTS ApplicationStatusHistory (
    history_id INTEGER PRIMARY KEY AUTOINCREMENT,
    application_id INTEGER NOT NULL,
    changed_by_user_id INTEGER NOT NULL,
    old_status TEXT,
    new_status TEXT NOT NULL CHECK(new_status IN (
        'Applied', 'Under Review', 'Shortlisted',
        'Interview Scheduled', 'Selected', 'Rejected', 'Withdrawn'
    )),
    changed_at TEXT DEFAULT CURRENT_TIMESTAMP,
    remarks TEXT,
    FOREIGN KEY (application_id) REFERENCES JobApplications(application_id),
    FOREIGN KEY (changed_by_user_id) REFERENCES Users(user_id)
);

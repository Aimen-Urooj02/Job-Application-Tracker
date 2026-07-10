-- Job Application Tracker: table schema
-- Run this once to create the table in Railway MySQL

CREATE TABLE IF NOT EXISTS job_applications (
  id INT AUTO_INCREMENT PRIMARY KEY,
  company_name VARCHAR(255),
  job_role VARCHAR(255),
  job_link TEXT,
  date_applied DATE,
  status VARCHAR(100),
  follow_up_date DATE,
  notes TEXT,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

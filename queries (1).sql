-- Job Application Tracker: query run by the Make.com scenario
-- Executed automatically each time the Tally form is submitted,
-- with each {{ }} placeholder mapped to the corresponding Tally field.

INSERT INTO job_applications (company_name, job_role, job_link, date_applied, status, follow_up_date, notes)
VALUES ('{{companyName}}', '{{jobRole}}', '{{jobLink}}', '{{dateApplied}}', '{{status}}', '{{followUpDate}}', '{{notes}}');

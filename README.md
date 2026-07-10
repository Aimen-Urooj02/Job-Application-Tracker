# Job Application Tracker (No-Code Automation)

A fully automated job application tracking system built with **Tally**, **Make.com**, and **Railway (MySQL)**. Every time I submit a job application via a simple form, it's automatically saved into a live database — no spreadsheets, no manual entry.

## How it works

```
Tally Form (7 fields)
        │  (webhook — fires instantly on submit)
        ▼
Make.com Scenario
        │  (runs an SQL INSERT query)
        ▼
Railway MySQL Database
   (job_applications table)
```

1. **Tally** — a form with 7 fields (Company Name, Job Role, Job Link, Date Applied, Status, Follow Up Date, Notes) collects each application.
2. **Make.com** — listens for new form submissions via a webhook trigger, then runs a MySQL query to insert the data into a database.
3. **Railway** — hosts a free MySQL database that stores every submission permanently, with an auto-incrementing ID and timestamp.

## Tech Stack

- [Tally](https://tally.so) — form builder (webhook trigger)
- [Make.com](https://make.com) — automation / workflow engine
- [Railway](https://railway.app) — MySQL database hosting

## Database Schema

See [`schema.sql`](./schema.sql) for the full table definition. Summary:

| Column | Type | Description |
|---|---|---|
| id | INT (auto increment) | Primary key |
| company_name | VARCHAR(255) | Company applied to |
| job_role | VARCHAR(255) | Position title |
| job_link | TEXT | URL to job posting |
| date_applied | DATE | Date application was submitted |
| status | VARCHAR(100) | Applied / Interview / Offer / Rejected |
| follow_up_date | DATE | Planned follow-up date |
| notes | TEXT | Free-text notes |
| created_at | TIMESTAMP | Auto-set on row creation |

## Queries Used

The exact SQL used to create the table and insert new rows is in [`queries.sql`](./queries.sql).

## Make.com Scenario Blueprint

The full automation logic (trigger + query mapping) is exported in [`scenario-blueprint.json`](./scenario-blueprint.json). This is Make.com's native export format — importing this file into any Make.com account recreates the scenario's structure (connection credentials are stored separately by Make and are not included in the export).

## What I learned

- How webhooks work (push vs. poll) and why they're used for instant triggers
- How to connect a no-code automation tool to a real cloud-hosted SQL database
- Basic SQL: `CREATE TABLE`, `INSERT INTO`, data types (`VARCHAR`, `TEXT`, `DATE`, `TIMESTAMP`)
- Reading and splitting a database connection URL into its components
- Awareness of SQL injection and why parameterized/mapped values matter

## Next Steps

Planning to build a similar (but more advanced) AI agent workflow using **n8n** next.

---

*Screenshot of the working Make.com scenario:*

`(add your screenshot here, e.g. ./screenshot.png)`

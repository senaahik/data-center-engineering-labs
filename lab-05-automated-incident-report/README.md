# Lab 05 — Automated Incident Report

This Bash script runs two SQLite queries and generates a timestamped
report of ticket volume by component and recurring symptoms by host.
It opens the database in read-only mode and exits with an error if
the input files are missing or the SQL query fails.

## Reproduce the report

From the repository root, with Bash and sqlite3 installed:

```bash
lab_db="$(mktemp)"
sqlite3 -bail "$lab_db" < lab-04-sql-incident-trends/setup.sql &&
bash lab-05-automated-incident-report/generate_report.sh \
  "$lab_db" lab-04-sql-incident-trends/queries.sql
rm -- "$lab_db"
```

The synthetic dataset contains four disk tickets. Three report read
errors on lab-host-01, making it the first host to investigate.
See sample-report.txt for the generated output.

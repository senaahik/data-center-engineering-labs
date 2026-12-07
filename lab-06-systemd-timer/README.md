# Lab 06 — Schedule and Verify an Incident Report

I scheduled the Lab 05 Bash report with a one-time systemd user
timer and verified that the service produced the expected output.

## Reproduce

Run from the repository root in an Ubuntu session with systemd,
Bash, and sqlite3 available.

```bash
repo="$PWD"
lab_db="$(mktemp)"
sqlite3 -bail "$lab_db" < "$repo/lab-04-sql-incident-trends/setup.sql" &&
systemd-run --user --unit=lab06-incident-report --on-active=30s \
  /usr/bin/bash "$repo/lab-05-automated-incident-report/generate_report.sh" \
  "$lab_db" "$repo/lab-04-sql-incident-trends/queries.sql"

systemctl --user list-timers --all lab06-incident-report.timer
```

After the timer fires, check the journal:

```bash
journalctl --user -u lab06-incident-report.service -n 30 --no-pager
```

Once the report appears, remove the temporary database with
`rm -- "$lab_db"`.

## Observed results

- Before execution, the timer list showed the next run and the service it would activate.
- The journal recorded the service start and report output at `2026-12-07 03:24:12 UTC`.
- The report showed 4 disk tickets, including 3 read-error tickets on `lab-host-01`.
- After the one-time run, the filtered timer list showed `0 timers listed`. The journal retained the execution evidence.

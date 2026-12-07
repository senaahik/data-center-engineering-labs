# Lab 07 — Diagnose and Recover a Failed Scheduled Job

I used two one-time systemd user timers to test failure and recovery
for the Bash incident report from Lab 05.

## Failure diagnosis

The first timer launched `lab07-report-fail.service` with a deliberately
missing database path. I checked the outcome with:

    journalctl --user -u lab07-report-fail.service -n 15 --no-pager

The journal showed that systemd started the service and that the script
then reported `Error: database or SQL file is missing or inaccessible.`
Systemd recorded `status=1/FAILURE` and `Failed with result 'exit-code'`.

## Recovery

I scheduled `lab07-report-retry.service` with the database built from
Lab 04's synthetic ticket data. I checked the result with:

    journalctl --user -u lab07-report-retry.service -n 20 --no-pager

The journal showed `Incident Trend Report`, four disk tickets, and
three read-error tickets on `lab-host-01`.

The service start entry confirmed that the timer fired. The exit status
and script output identified the input failure. The expected report
confirmed recovery after correcting the database path.

# Lab 11 — Server Hardware Incident Triage

## Escalation summary

A read job on `lab-server-01` stopped after repeated I/O errors.
The first recorded event was a link reset on `HBA0/P1` at 14:02:04 UTC.
Two drives on that port then timed out. Investigate the shared storage
path first and collect evidence before selecting a component to replace.

## Timeline

All times are UTC on December 5, 2026. The records are synthetic.

| Time | Evidence |
| --- | --- |
| 14:02:04 | Controller reported a link reset on `HBA0/P1`. |
| 14:02:08 | `LAB-D05`, bay 5 on `P1`, reported a read timeout. |
| 14:02:12 | `LAB-D04`, bay 4 on `P1`, reported a read timeout. |
| 14:02:25 | `LAB-D07`, bay 7 on `P2`, recorded a successful read. |
| 14:03:11 | `LAB-D05` reported a second read timeout. |
| 14:04:19 | Ticket recorded that the read job stopped. |

## Next diagnostic check

Collect controller logs and port error counters around the reset.
Verify which bays share `P1` and compare drive health data for
`LAB-D04` and `LAB-D05`. Use that evidence to narrow the fault to
the shared path or an individual drive.

## Reproduce

From this directory, run `sort incident.log | diff -u timeline.txt -`
to verify the saved timeline against the source log.

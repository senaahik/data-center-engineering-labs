# Lab 04 — SQL Incident Trend Analysis

I used SQLite to analyze eight synthetic hardware tickets, rank
components by ticket volume, and identify recurring symptoms by host.

## Reproduce the analysis

From this directory, run:

```bash
sqlite3 -bail incidents.db < setup.sql
sqlite3 -bail -header -column incidents.db < queries.sql
```

## Results

| Component | Tickets |
| --- | ---: |
| Disk | 4 |
| NIC | 2 |
| Memory | 1 |
| PSU | 1 |

Three disk tickets reported read errors on `lab-host-01` from
December 1 to December 4, 2026. This was the only recurring
host, component, and symptom combination in the dataset.

## Investigation priority

I would investigate `lab-host-01` first. I would compare drive
identifiers and hardware logs across the three tickets to check
whether they involved the same drive and error pattern.

# Lab 12 — Python Storage Log Analysis

I built a Python script to count read timeouts by storage path and
drive. I validated its output against the manual analysis in Lab 11.

## Run from the repository root

```bash
python3 lab-12-python-storage-log-analysis/analyze_storage.py \
  lab-11-hardware-incident-triage/incident.log
echo "Exit status: $?"
```

## Verified results

```text
Read timeouts by path
  HBA0/P1: 3

Read timeouts by drive
  LAB-D05: 2
  LAB-D04: 1
Exit status: 0
```

Both drives reported timeouts on the same path. These counts help
prioritize HBA0/P1 for investigation, but identifying the failed
component requires more evidence.

## Missing-input check

```bash
python3 lab-12-python-storage-log-analysis/analyze_storage.py ./missing.log
echo "Exit status: $?"
```

With no file at `./missing.log`, the script reported the missing input
and returned exit status 1.

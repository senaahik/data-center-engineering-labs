# Lab 10 — Linux High CPU Troubleshooting

## Reproduce

I used `timeout` to limit a test process that continuously writes
to `/dev/null`.

```bash
timeout 15s yes > /dev/null &
lab_job=$!
sleep 3
ps --ppid "$lab_job" -o pid,ppid,comm,%cpu,etime
```

## Diagnose and recover

The process listing showed `yes` at 99.6% CPU after three seconds.
Its parent PID matched the `timeout` job, which let me identify
and stop the specific lab workload.

```bash
kill "$lab_job"
wait "$lab_job"
ps --ppid "$lab_job" -o pid,ppid,comm,%cpu
```

The job exited with status 143 after SIGTERM. The final process
listing showed only the header, confirming that the CPU-consuming
child was gone.

# Lab 02 — Linux Web Service Troubleshooting

## Objective

Diagnose a simulated web service outage on an Ubuntu VM using systemd,
curl, and the system journal. Verify recovery with an HTTP request.

## Baseline

The VM had zero failed systemd units and approximately 20 GB of free
space on the root filesystem. The test service listened on 127.0.0.1:8080.

## Reproduce the lab

From this lab directory, start the service and check the baseline.

```bash
mkdir -p ~/lab02-web
cp index.html ~/lab02-web/index.html
sudo systemd-run --unit=lab02-web /usr/bin/python3 -m http.server 8080 --bind 127.0.0.1 --directory "$HOME/lab02-web"
systemctl is-active lab02-web
curl -i http://127.0.0.1:8080/
```

Simulate the outage by moving the configured content directory.

```bash
mv -T ~/lab02-web ~/lab02-web.offline
systemctl is-active lab02-web
curl -i http://127.0.0.1:8080/
sudo journalctl -u lab02-web -n 10 --no-pager
```

Restore the directory and verify the HTTP response.

```bash
mv -T ~/lab02-web.offline ~/lab02-web
curl --fail --show-error -i http://127.0.0.1:8080/
sudo journalctl -u lab02-web -n 5 --no-pager
```

## Observed results

| Stage | Service or request result | Evidence |
| --- | --- | --- |
| Baseline | Service active, HTTP 200 | The expected page loaded. |
| Outage | Service active, HTTP 404 | The journal recorded a failed GET request while the process stayed up. |
| Recovery | HTTP 200 | The expected page returned after restoring the directory. |

The journal recorded this request sequence. Timestamps and host details
were omitted from these excerpts.

```text
"GET / HTTP/1.1" 200
"GET / HTTP/1.1" 404
"GET / HTTP/1.1" 200
```

The recovered page displayed `Lab 02 web service is healthy`. The same
server process handled all three requests. Restoring the content path
recovered the service without a restart.

## Cleanup

```bash
sudo systemctl stop lab02-web
```

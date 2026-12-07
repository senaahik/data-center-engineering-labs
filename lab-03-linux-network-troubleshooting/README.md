# Lab 03 — Linux Network Troubleshooting

## Scenario

A Windows host could ping an Ubuntu VM through VMware VMnet8, but
the TCP connection to the test web service on port 8081 failed.

## Diagnosis

1. On Ubuntu, `curl -i http://127.0.0.1:8081/` returned `HTTP/1.0 200 OK`.
2. `ss -ltn 'sport = :8081'` showed that the web server was listening
   on `127.0.0.1:8081`.
3. On Windows, `Test-NetConnection` showed `PingSucceeded: True` and
   `TcpTestSucceeded: False` for port 8081 on the VM's network address.

The service was bound to loopback. Windows was connecting to the VM's
network interface, which had no listener on port 8081.

## Fix and verification

I stopped the loopback-only service and started a new instance bound to
the IPv4 address on `ens33`. I used `ss` to confirm the new listener,
then repeated the TCP test and sent an HTTP request from Windows.

| Check | Before | After |
| --- | --- | --- |
| Ubuntu listener | `127.0.0.1:8081` | VM network interface on port `8081` |
| Windows TCP test | `False` | `True` |
| Windows HTTP request | TCP connection unavailable | `HTTP/1.0 200 OK` with the expected lab page |

A successful ping established that the VM was reachable. The TCP test
verified the port, and the HTTP request verified that the web server
delivered the expected page.

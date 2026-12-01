
# Lab 01 - Linux Server Health Check and Automation

## Project Overview

This project demonstrates Linux server administration,
system diagnostics, network troubleshooting, storage
analysis, log investigation, and Bash automation in
a virtualized data center home lab.

## Lab Environment

- Host: Dell OptiPlex 3080
- Hypervisor: VMware Workstation
- Operating System: Ubuntu 26.04.1 LTS
- Architecture: x86_64
- Virtual CPUs: 2
- Usable RAM: 5.2 GiB
- Virtual Disk: 60 GB
- Remote Access: SSH
- Version Control: Git and GitHub

## Objectives

- Identify server hardware and operating system.
- Monitor CPU and memory utilization.
- Analyze disk performance and storage capacity.
- Understand Logical Volume Management (LVM).
- Troubleshoot network connectivity.
- Investigate system services and kernel logs.
- Automate server health checks using Bash.
- Generate a diagnostic health report.

## Tools and Commands

| Command | Purpose |
|---|---|
| hostname | Identify the server |
| uptime | Check uptime and system load |
| lscpu | Identify processor information |
| free -h | Analyze memory utilization |
| top | Monitor running processes |
| vmstat | Monitor system performance |
| lsblk | Identify storage devices |
| df -h | Check filesystem capacity |
| df -i | Check inode utilization |
| iostat | Analyze disk performance |
| pvs, vgs, lvs | Investigate LVM storage |
| ip addr | Identify network interfaces |
| ip route | Analyze network routing |
| ping | Test network connectivity |
| traceroute | Investigate network paths |
| ss | Identify listening ports |
| systemctl | Investigate system services |
| journalctl | Analyze system logs |
| dmesg | Investigate kernel messages |

## Health Check Results

| Metric | Result |
|---|---|
| CPU Idle | 98-100% |
| Available Memory | 4.6 GiB |
| Swap Usage | 0 B |
| Root Disk Usage | 26% |
| Root Inode Usage | 6% |
| Available LVM Capacity | 29 GB |
| Packet Loss | 0% |
| Average Internet Latency | 21.897 ms |
| Failed Systemd Units | 0 |
| SSH Service | Active |

## Troubleshooting Findings

- Identified kernel memory reservation warnings.
- Identified SMBus controller warnings.
- Investigated CPU workqueue warnings.
- Correlated failed and successful SSH authentication.
- Observed incomplete traceroute responses despite
  successful internet connectivity.
- Identified available LVM storage capacity.

No immediate operational bottleneck was observed.
Kernel warnings require continued monitoring.

## Automation

A Bash script was developed to automate the collection
of Linux server diagnostic information.

### Prerequisites

Install sysstat if it is not already available:

    sudo apt install sysstat

### Execute the Script

    chmod +x scripts/health_check.sh
    ./scripts/health_check.sh

### Generate a Health Report

    mkdir -p reports
    ./scripts/health_check.sh | tee reports/health-report.txt

Raw diagnostic reports are retained locally to protect
system and network information.

## Skills Demonstrated

- Linux System Administration
- Server Troubleshooting
- Network Diagnostics
- Storage and LVM Management
- System Performance Monitoring
- Log Analysis
- Bash Scripting
- Infrastructure Automation
- Technical Documentation
- Git and GitHub

## Future Improvements

- Automated warning thresholds.
- Health status classification.
- Timestamped reports.
- Automated log analysis.
- Python-based diagnostics.
- SQL-based historical trend analysis.

## Conclusion

This lab demonstrates foundational skills in server
diagnostics, infrastructure troubleshooting, and
automation relevant to data center operations and
infrastructure support engineering.

This project was performed in a personal home lab
and does not contain proprietary company information.

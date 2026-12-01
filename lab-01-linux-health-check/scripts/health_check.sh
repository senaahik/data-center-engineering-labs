
#!/bin/bash

echo "========================================"
echo "       LINUX SERVER HEALTH CHECK"
echo "========================================"

echo ""
echo "=== DATE AND TIME ==="
date

echo ""
echo "=== SERVER INFORMATION ==="
hostname
whoami
uptime

echo ""
echo "=== OPERATING SYSTEM ==="
cat /etc/os-release

echo ""
echo "=== CPU INFORMATION ==="
lscpu | head -n 20

echo ""
echo "=== MEMORY UTILIZATION ==="
free -h

echo ""
echo "=== CPU AND MEMORY PERFORMANCE ==="
vmstat 1 5

echo ""
echo "=== DISK UTILIZATION ==="
df -h

echo ""
echo "=== INODE UTILIZATION ==="
df -i

echo ""
echo "=== STORAGE DEVICES ==="
lsblk

echo ""
echo "=== DISK PERFORMANCE ==="
iostat -xz 1 3

echo ""
echo "=== NETWORK INTERFACES ==="
ip -br addr

echo ""
echo "=== ROUTING TABLE ==="
ip route

echo ""
echo "=== INTERNET CONNECTIVITY ==="
ping -c 4 8.8.8.8

echo ""
echo "=== DNS CONNECTIVITY ==="
ping -c 4 google.com

echo ""
echo "=== LISTENING PORTS ==="
ss -tuln

echo ""
echo "=== SYSTEM STATUS ==="
systemctl is-system-running

echo ""
echo "=== FAILED SERVICES ==="
systemctl --failed --no-pager

echo ""
echo "=== SSH SERVICE STATUS ==="
systemctl is-active ssh

echo ""
echo "========================================"
echo "       HEALTH CHECK COMPLETED"
echo "========================================"

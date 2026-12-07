# Lab 09 — Disk Space Held by a Deleted File

## Scenario

The lab uses a 16 MiB tmpfs with a 12 MiB test file. Bash opens the
file on descriptor 9 before its directory entry is removed.

## Diagnosis

- `df -h "$lab09_mount"` measures allocated filesystem space.
- `du -sh "$lab09_mount"` measures space used by files reachable
  through the directory.
- `ls -l "/proc/$$/fd/9"` checks whether the shell still holds a
  reference to the deleted file.

An unlinked file can continue using space while a process holds it
open. Its name disappears from the directory, so du can miss the
allocation that df still reports.

## Verified recovery

I closed the descriptor with `exec 9<&-`. The next `df -h` showed
0 used and 16 MiB available. I then unmounted the test filesystem
and removed the mount directory.

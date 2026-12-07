# Lab 08 — Linux Filesystem Capacity Troubleshooting

## Scenario

I attempted to write 20 MiB to a test tmpfs capped at 16 MiB.
The write failed with `No space left on device` and left a
partial file named `growth.bin`.

## Diagnosis

| Check | Observed result |
| --- | --- |
| `df -h` on the root filesystem | 20 GB available |
| `df -h` on the test mount | 100% used, zero space available |
| `df -i` on the test mount | 1% inode usage |
| `du -ah` on the test mount | `growth.bin` occupied 16 MiB |

The failed write exhausted the capacity of the test filesystem.
Comparing space and inode usage identified which resource ran out.

## Recovery and verification

I removed the partial file and verified that the test mount had
16 MiB available. I then wrote a new 1 MiB file and verified its
size with `ls -lh`. After the write succeeded, I unmounted the
test filesystem and removed its mount directory.

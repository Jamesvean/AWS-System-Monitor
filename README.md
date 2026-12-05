# AWS System Monitor

A Bash script that prints a quick health snapshot for a Linux host, including an Amazon EC2 instance. It uses local Linux commands and requires Bash and standard system utilities. AWS credentials are unnecessary.

## What it monitors

| Section | Output |
| --- | --- |
| Host | Hostname and UTC timestamp |
| CPU and load | Logical CPU count, uptime and load averages |
| Memory | RAM and swap totals, usage and available memory |
| Disk | Capacity and usage of the root filesystem |
| Processes | Top five processes sorted by CPU percentage, with their memory percentages |

This is a point-in-time report. Each run prints to standard output.

## Run it

From a Linux terminal on the host you want to inspect:

```bash
git clone https://github.com/Jamesvean/AWS-System-Monitor.git
cd AWS-System-Monitor
bash scripts/system-monitor.sh
```

On EC2, run the script after connecting to the instance. It reads host-level metrics using `uptime`, `free`, `df`, and `ps`. Root privileges are unnecessary.

## Example output

Example excerpt. Values vary by host and workload.

```text
Host: ip-10-0-1-24
UTC time: 2026-12-05 22:30:00 UTC

CPU and load
Logical CPUs: 2
 22:30:00 up 2 days,  3:04,  1 user,  load average: 0.08, 0.12, 0.10

Root filesystem
Filesystem      Size  Used Avail Use% Mounted on
/dev/root        20G  5.1G   15G  26% /

Top five processes by CPU usage
    PID COMMAND         %CPU %MEM
    912 python3          2.3  4.1
```

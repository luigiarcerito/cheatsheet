# Process Management Cheatsheet

- [Process Management Cheatsheet](#process-management-cheatsheet)
  - [Process Information](#process-information)
    - [`ps` command](#ps-command)
    - [`kill` command](#kill-command)
    - [list processes by RAM used](#list-processes-by-ram-used)
  - [Background and Foreground Jobs](#background-and-foreground-jobs)
    - [jobs control basics](#jobs-control-basics)

---

## Process Information

### `ps` command

```bash
# Show all processes
ps aux
# Unix style with headers
ps -ef
ps -edalf
# Custom columns
ps -eo pid,user,%cpu,%mem,cmd
# Sort by memory
ps aux --sort=-%mem | head -10
# Sort by CPU
ps aux --sort=-%cpu | head -10
# Show threads
ps -eLf
# Find by PID
ps -p 1234

# Common columns:
# USER - Process owner
# PID - Process ID
# %CPU - CPU usage percentage
# %MEM - Memory usage percentage
# VSZ - Virtual memory size
# RSS - Resident set size (physical memory)
# TTY - Terminal
# STAT - Process state
# START - Start time
# TIME - CPU time
# COMMAND - Command name
```

### `kill` command

| **Signal**  | **Number** | **Action**           | **Use Case**            |
|-------------|------------|----------------------|-------------------------|
| SIGHUP      | 1          | Reload config        | Reload without stopping |
| SIGINT      | 2          | Interrupt            | Ctrl+C in terminal      |
| SIGKILL     | 9          | Force kill           | Unresponsive processes  |
| SIGTERM     | 15         | Graceful termination | Default, clean exit     |
| SIGSTOP     | 19         | Pause process        | Suspend execution       |
| SIGCONT     | 18         | Continue             | Resume paused process   |

```bash
# Terminate process (SIGTERM)
kill PID
# Force kill (SIGKILL)
kill -9 PID
# Reload configuration (SIGHUP)
kill -HUP PID
# Send specific signal
kill -SIGUSR1 PID
# Graceful termination first, force it then
timeout 10 kill PID || kill -9 PID
```

### list processes by RAM used

```bash
echo -e "Memory Usage (MB)\tPID\t\tProcess Name\t\tFull Command"; ps aux | awk '{printf "%8.3f MB\t\t%-10s\t%-20s\t%s\n", $6/1024, $2, $11, $0}' | sort -nr
```

## Background and Foreground Jobs

### jobs control basics

```bash
# Start process in background
command &
# Send running process to background
# Press Ctrl+Z to suspend
bg
# Bring background job to foreground
fg
# List jobs
jobs
# Show jobs with PIDs
jobs -l
```

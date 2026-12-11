# System Monitoring Cheatsheet

- [System Monitoring Cheatsheet](#system-monitoring-cheatsheet)
  - [Process Monitoring](#process-monitoring)
    - [`top` command](#top-command)
    - [`htop` command](#htop-command)
  - [Memory Monitoring](#memory-monitoring)
    - [`free` command](#free-command)
  - [Disk Monitoring](#disk-monitoring)
    - [`df` command for disk](#df-command-for-disk)
    - [`du` command for directory size](#du-command-for-directory-size)
    - [find large files](#find-large-files)
  - [Network Monitoring](#network-monitoring)
    - [network connections](#network-connections)

---

## Process Monitoring

### `top` command

```bash
# Launch top
top

# Monitor specific PID
top -p 1234,5678

# Key commands in top:
# 1 - Show individual CPUs
# M - Sort by memory
# P - Sort by CPU
# c - Show full command
# h - Help
# k - Kill process
# q - Quit
# r - Renice process

```

### `htop` command

```bash
# Launch htop
htop

# Navigation
# Arrow keys - Move selection
# Space - Tag process
# U - Show user's processes
# t - Tree view
# K - Show/hide kernel threads

# Sorting
# F6 or > - Select sorting
# P - Sort by CPU
# M - Sort by memory
# T - Sort by time

# Actions
# F9 or k - Kill process
# F7/F8 - Nice/renice
# F5 - Tree view toggle
# / - Search
```

## Memory Monitoring

### `free` command

```bash
# Show memory usage
free
# Human-readable format
free -h
free -h --si
# Continuous monitoring (every 2 seconds)
free -h -s 2
# Show total memory
free -h | awk '/^Mem:/ {print $2}'
# Show used memory
free -h | awk '/^Mem:/ {print $3}'
# Calculate usage percentage
free | awk '/^Mem:/ {printf "%.2f%%\n", $3/$2 * 100}'

# free key metrics output:
# total       -> Total installed RAM
# used        -> Memory in use
# free        -> Completely unused memory
# shared      -> Shared memory (tmpfs)
# buff/cache  -> Kernel buffers and page cache
# available   -> Estimate of memory available for applications
```

## Disk Monitoring

### `df` command for disk

```bash
# Show disk usage
df -h
# Display totals
df -h --total
# Display filesize
df -ha --total /path/to/file/filename.txt
```

### `du` command for directory size

```bash
# Directory size
du -sh /path/to/dir/
# Sort by size
du -h /path/to/dir/ | sort -rh | head -10
# Show total
du -ch /var/log/*.log | tail -1
```

### find large files

```bash
# Find files larger than 100MB
find /path/to/dir/ -type f -size +100M -exec ls -lh {} \; | sort -k5 -hr
# Top 10 largest files
find /path/to/dir/ -type f -exec du -h {} + | sort -rh | head -10
```

## Network Monitoring

### network connections

```bash
# Active connections
netstat -tunlp
ss -tunlp
lsof -i
# Connection statistics
netstat -s
# Interface statistics
ip -s link
```

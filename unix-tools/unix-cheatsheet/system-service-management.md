# System Service Management Cheatsheet

- [System Service Management Cheatsheet](#system-service-management-cheatsheet)
  - [basic `systemctl` commands](#basic-systemctl-commands)
  - [service information](#service-information)
  - [service log with `journalctl`](#service-log-with-journalctl)

---

## basic `systemctl` commands

```bash
# Start service
sudo systemctl start $SERVICE_NAME
# Stop service
sudo systemctl stop $SERVICE_NAME
# Restart service
sudo systemctl restart $SERVICE_NAME
# Reload configuration
sudo systemctl reload $SERVICE_NAME
# Enable service at boot
sudo systemctl enable $SERVICE_NAME
# Disable service at boot
sudo systemctl disable $SERVICE_NAME
# Check service status
systemctl status $SERVICE_NAME
```

## service information

```bash
# List all services
systemctl list-units --type=service
# List running services
systemctl list-units --type=service --state=running
# List failed services
systemctl --failed
# Show service dependencies
systemctl list-dependencies $SERVICE_NAME
# Check if service is enabled
systemctl is-enabled $SERVICE_NAME
# Check if service is active
systemctl is-active $SERVICE_NAME
```

## service log with `journalctl`

```bash
# View service logs
journalctl -u $SERVICE_NAME
# Follow logs in real-time
journalctl -u $SERVICE_NAME -f
# Show recent logs
journalctl -u $SERVICE_NAME -n 50
# Logs since yesterday
journalctl -u $SERVICE_NAME --since yesterday
# Logs between dates
journalctl -u $SERVICE_NAME --since "2026-01-01" --until "2026-01-31"
# Show kernel messages
journalctl -k
```

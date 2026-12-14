# Package Management Cheatsheet

- [Package Management Cheatsheet](#package-management-cheatsheet)
  - [Overview](#overview)
  - [`apt` command x Debian/Ubuntu](#apt-command-x-debianubuntu)
  - [`yum`/`dnf` command x RHEL/CentOS/Fedora](#yumdnf-command-x-rhelcentosfedora)
  - [Common Package Management Tasks and Best Practices](#common-package-management-tasks-and-best-practices)
    - [system updates](#system-updates)
    - [regular maintenance](#regular-maintenance)

## Overview

| **Distribution** | **Package Manager** | **Package Format** |
|------------------|---------------------|--------------------|
| Debian/Ubuntu    | apt, dpkg           | .deb               |
| RHEL/CentOS 8+   | dnf                 | .rpm               |
| RHEL/CentOS 7    | yum                 | .rpm               |
| Fedora           | dnf                 | .rpm               |
| Arch Linux       | pacman              | .pkg.tar.zst       |
| openSUSE         | zypper              | .rpm               |
| Alpine Linux     | apk                 | .apk               |

## `apt` command x Debian/Ubuntu

```bash
# Update package index
sudo apt update
# Upgrade all packages
sudo apt upgrade
# Full upgrade (may remove packages)
sudo apt full-upgrade
# Install package
sudo apt install $PACKAGE_NAME 
# Remove package
sudo apt remove $PACKAGE_NAME 
# Remove package and config files
sudo apt purge $PACKAGE_NAME 
# Remove unnecessary packages
sudo apt autoremove
# Search for packages
apt search $KEYWORD
# Show package information
apt show $PACKAGE_NAME
# Clean package cache
sudo apt clean
sudo apt autoclean
# List installed packages
apt list --installed
# List upgradable packages
apt list --upgradable
# Show package dependencies
apt depends $PACKAGE_NAME 
# Show reverse dependencies
apt rdepends $PACKAGE_NAME
# Edit sources list
sudo nano /etc/apt/sources.list
# List repositories
grep ^ /etc/apt/sources.list /etc/apt/sources.list.d/*
```

## `yum`/`dnf` command x RHEL/CentOS/Fedora

```bash
# Update package database
sudo dnf check-update
sudo yum update
# Upgrade all packages
sudo dnf upgrade
# Install package
sudo dnf install $PACKAGE_NAME
sudo yum install $PACKAGE_NAME 
# Remove package
sudo dnf remove $PACKAGE_NAME 
sudo yum remove $PACKAGE_NAME 
# Search packages
dnf search $KEYWORD
yum search $KEYWORD
# Show package info
dnf info $PACKAGE_NAME
yum info $PACKAGE_NAME
# List installed packages
dnf list installed
yum list installed
# List available packages
dnf list available
# Clean cache
sudo dnf clean all
sudo yum clean all
```

## Common Package Management Tasks and Best Practices

### system updates

```bash
# Debian/Ubuntu
sudo apt update && sudo apt upgrade -y
# RHEL/CentOS/Fedora
sudo dnf upgrade -y
# Arch Linux
sudo pacman -Syu
# Full system upgrade with cleanup
sudo apt update && sudo apt full-upgrade -y && sudo apt autoremove -y
```

### regular maintenance

```bash
# Weekly update routine
sudo apt update && sudo apt upgrade -y && sudo apt autoremove -y
# Clean package cache
sudo apt clean      # Debian/Ubuntu
sudo dnf clean all  # RHEL/Fedora
sudo pacman -Sc     # Arch
# Check for security updates
sudo apt list --upgradable | grep security
sudo dnf updateinfo list security
```

# Network Troubleshooting Cheatsheet

- [Network Troubleshooting Cheatsheet](#network-troubleshooting-cheatsheet)
  - [Testing connectivity](#testing-connectivity)
    - [`ping` command](#ping-command)
  - [Network Statistics](#network-statistics)
    - [`netstat` command](#netstat-command)
    - [`ss` command](#ss-command)
  - [DNS troubleshooting](#dns-troubleshooting)
    - [`nslookup` command](#nslookup-command)
    - [testing DNS resolution](#testing-dns-resolution)
  - [Network Interface Configuration](#network-interface-configuration)
    - [`ip` command](#ip-command)
  - [Common Network Issues and Solutions](#common-network-issues-and-solutions)
    - [cannot reach host](#cannot-reach-host)
    - [DNS resolution problems](#dns-resolution-problems)
    - [slow network performance](#slow-network-performance)
    - [port connection issues](#port-connection-issues)

---

## Testing connectivity

### `ping` command

```bash
# Ping a host
ping google.com
# Ping with packet count
ping -c 4 google.com
```

## Network Statistics

### `netstat` command

```bash
# Show all listening ports
netstat -tunlp
# Show all connections
netstat -tun
# Show routing table
netstat -rn
# Show interface statistics
netstat -i
# Show TCP connections
netstat -tan
# Show UDP connections
netstat -uan
# Continuous monitoring
netstat -c
```

### `ss` command

```bash
# Show all listening TCP ports
ss -tunlp
# Show all established connections
ss -tun
# Show listening sockets
ss -l
# Show TCP sockets
ss -t
# Show UDP sockets
ss -u
# Show specific port
ss -tunlp | grep :80
# Show socket memory usage
ss -m
# Show specific state
ss state established
```

## DNS troubleshooting

### `nslookup` command

```bash
# Basic DNS lookup
nslookup google.com
# Query specific DNS server
nslookup google.com 8.8.8.8
# Reverse DNS lookup
nslookup 8.8.8.8
```

### testing DNS resolution

```bash
# Test different DNS servers
dig @8.8.8.8 example.com        # Google DNS
dig @1.1.1.1 example.com        # Cloudflare DNS
dig @208.67.222.222 example.com # OpenDNS
# Compare response times
time dig google.com
time nslookup google.com
# Check DNS propagation
dig example.com @dns1.example.com
dig example.com @dns2.example.com 
```

## Network Interface Configuration

### `ip` command

```bash
# Show all interfaces
ip addr show
# Show specific interface
ip addr show eth0
# Show link status
ip link show
# Show routing table
ip route show
# Show neighbors (ARP table)
ip neighbor show
# Add IP address
sudo ip addr add 192.168.1.100/24 dev eth0
# Remove IP address
sudo ip addr del 192.168.1.100/24 dev eth0
# Enable interface
sudo ip link set eth0 up
# Disable interface
sudo ip link set eth0 down
# Show interface statistics
ip -s link show eth0
```

## Common Network Issues and Solutions

### cannot reach host

```bash
# 1. Check if interface is up
ip link show
# 2. Check IP configuration
ip addr show
# 3. Test local connectivity
ping 127.0.0.1
# 4. Ping gateway
ip route show  # Find gateway
ping <gateway-ip>
# 5. Check DNS
ping 8.8.8.8
nslookup google.com
# 6. Check firewall
sudo iptables -L
sudo ufw status
```

### DNS resolution problems

```bash
# Check DNS configuration
cat /etc/resolv.conf
# Test different DNS servers
dig @8.8.8.8 google.com
dig @1.1.1.1 google.com
# Flush DNS cache (systemd-resolved)
sudo systemd-resolve --flush-caches
# Restart DNS resolver
sudo systemctl restart systemd-resolved
# Test /etc/hosts
grep example.com /etc/hosts
```

### slow network performance

```bash
# Check bandwidth
speedtest-cli  # Install speedtest-cli first
# Monitor network usage
iftop  # Real-time bandwidth
nethogs  # Per-process bandwidth
# Check for packet loss
ping -c 100 google.com | tail -2
# Check MTU
ip link show | grep mtu
# Test specific route
mtr --report google.com
```

### port connection issues

```bash
# Check if port is listening
ss -tunlp | grep :80
netstat -tunlp | grep :80
# Test port connectivity
telnet example.com 80
nc -zv example.com 80
# Check firewall rules
sudo iptables -L -n
sudo ufw status
# Test from localhost
curl http://localhost:80
```

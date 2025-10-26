# ElectrumX Bitcoin Classic Server Setup Guide

This guide walks through setting up an ElectrumX server for Bitcoin Classic.

## Prerequisites

- Bitcoin Classic full node (v143000+ with AuxPoW support)
- Python 3.10 or higher
- At least 8GB RAM (16GB recommended)
- 150GB+ SSD/NVMe storage
- Linux/Unix system (tested on Ubuntu 20.04 LTS+)

## Step 1: Install Bitcoin Classic

### Build from source
```bash
cd /tmp
git clone https://github.com/bitcoinclassicxbt/classic2.git
cd classic2
./autogen.sh
./configure --prefix=/usr/local
make -j$(nproc)
sudo make install
```

### Or use prebuilt binaries
Visit https://www.classicxbt.com and download the latest binary release.

### Verify installation
```bash
bitcoind --version
bitcoin-cli --version
```

## Step 2: Configure Bitcoin Classic Node

Create or edit `~/.bitcoin/bitcoin.conf`:

```ini
# Basic settings
network=mainnet
server=1
rpcuser=bitcoinclassic
rpcpassword=CHANGE_THIS_TO_SECURE_PASSWORD
rpcallowip=127.0.0.1
rpcport=8333
rpcbind=127.0.0.1

# Indexing (required by ElectrumX)
txindex=1
blockfilterindex=1

# Performance tuning
maxconnections=40
dbcache=2000
maxmempool=512
par=4
prune=0

# Network settings
listen=1
port=8334
addnode=xbt-seed.s3na.xyz
```

### Start Bitcoin Classic node
```bash
# In the background
bitcoind -daemon

# Or in foreground (for debugging)
bitcoind -debug
```

### Wait for sync
```bash
# Monitor progress
watch -n 10 'bitcoin-cli getblockchaininfo | grep -E "blocks|headers|progress"'

# Wait until blocks == headers and progress == 1.0
```

## Step 3: Install ElectrumX

### Option A: Install from local source
```bash
cd /root/electrumx-bitcoinclassic
pip install -e .

# With optional performance dependencies
pip install -e ".[rocksdb,uvloop]"
```

### Option B: Install systemwide
```bash
sudo pip install -e /root/electrumx-bitcoinclassic
```

### Verify installation
```bash
electrumx_server --version
```

## Step 4: Configure ElectrumX

Create `~/.electrumx` configuration file:

```ini
# === Basic Configuration ===
COIN = BitcoinClassic
NET = mainnet
DB_ENGINE = rocksdb
DB_DIRECTORY = /var/lib/electrumx

# === Bitcoin Classic Node Connection ===
DAEMON_URL = http://bitcoinclassic:CHANGE_THIS_TO_SECURE_PASSWORD@127.0.0.1:8333

# === Server Binding ===
HOST = 0.0.0.0
TCP_PORT = 50001
SSL_PORT = 50002

# === SSL/TLS Certificates ===
# Generate with: openssl req -new -x509 -days 365 -nodes -out cert.pem -keyout key.pem
SSL_CERTFILE = /etc/electrumx/cert.pem
SSL_KEYFILE = /etc/electrumx/key.pem

# === Performance Tuning ===
# For 8GB RAM system:
CACHE_MB = 1200
# For 16GB RAM system:
# CACHE_MB = 2400
# For 32GB RAM system:
# CACHE_MB = 4800

REORG_LIMIT = 200
ALLOW_ROOT = true

# === Peer Discovery ===
PEER_DISCOVERY = on
PEERS = []

# === Logging ===
LOGLEVEL = INFO
# LOGLEVEL = DEBUG  # For troubleshooting

# === Rate Limiting ===
COST_SOFT_LIMIT = 0
COST_HARD_LIMIT = 0
MAX_SEND = 8_100_000
MAX_RECV = 1_000_000

# === Maintenance ===
COMPACTION_LEVEL = 0
```

### Generate SSL certificates
```bash
mkdir -p /etc/electrumx
openssl req -new -x509 -days 365 -nodes \
  -out /etc/electrumx/cert.pem \
  -keyout /etc/electrumx/key.pem \
  -subj "/CN=localhost"

sudo chown -R _electrumx /etc/electrumx
sudo chmod 600 /etc/electrumx/key.pem
```

### Prepare database directory
```bash
sudo mkdir -p /var/lib/electrumx
sudo chown -R _electrumx:_electrumx /var/lib/electrumx
sudo chmod 700 /var/lib/electrumx
```

## Step 5: Create System User (Optional but Recommended)

```bash
sudo useradd -r -s /bin/false _electrumx
sudo usermod -aG bitcoin _electrumx  # Access to bitcoin data if needed
```

## Step 6: Run ElectrumX

### Test run in foreground
```bash
electrumx_server
```

Expected output:
```
INFO:electrumx.server:ElectrumX server starting
INFO:electrumx.server:Bitcoin Classic mainnet connected
INFO:electrumx.server:Syncing blockchain...
```

### Create systemd service (Optional)

Create `/etc/systemd/system/electrumx.service`:

```ini
[Unit]
Description=ElectrumX Bitcoin Classic Server
After=bitcoin.service
Wants=bitcoin.service

[Service]
Type=simple
User=_electrumx
Group=_electrumx
WorkingDirectory=/var/lib/electrumx
ExecStart=/usr/local/bin/electrumx_server
Restart=on-failure
RestartSec=10

# Security hardening
NoNewPrivileges=true
PrivateTmp=true
ProtectSystem=strict
ProtectHome=true
ReadWritePaths=/var/lib/electrumx /home/_electrumx

# Resource limits
LimitNOFILE=65536
LimitNPROC=512

[Install]
WantedBy=multi-user.target
```

Enable and start:
```bash
sudo systemctl daemon-reload
sudo systemctl enable electrumx
sudo systemctl start electrumx
sudo systemctl status electrumx
```

Monitor:
```bash
sudo journalctl -u electrumx -f
```

## Step 7: Testing the Server

### Test local connection
```bash
# From the same machine
nc -zv 127.0.0.1 50001

# Query via Python client
python3 -c "
import socket
s = socket.socket(socket.AF_INET, socket.SOCK_STREAM)
s.connect(('127.0.0.1', 50001))
s.sendall(b'{\"jsonrpc\": \"2.0\", \"method\": \"server.version\", \"params\": [\"test\", \"1.4\"], \"id\": 1}\n')
print(s.recv(1024).decode())
s.close()
"
```

### Monitor block synchronization
```bash
# Check sync progress
electrumx_rpc get_info

# Monitor peer connections
electrumx_rpc get_peers
```

## Troubleshooting

### "Connection refused" to Bitcoin node
```bash
# Verify bitcoin-cli works
bitcoin-cli getblockchaininfo

# Check bitcoind is running
ps aux | grep bitcoind

# Check RPC credentials in ~/.electrumx
cat ~/.electrumx | grep DAEMON_URL
```

### Database corruption
```bash
# Stop ElectrumX
systemctl stop electrumx

# Backup and remove corrupted database
mv /var/lib/electrumx/db /var/lib/electrumx/db.backup

# Restart to rebuild
systemctl start electrumx
```

### High memory usage
Reduce `CACHE_MB` in configuration:
```ini
CACHE_MB = 600
```

### Slow synchronization
- Check disk I/O: `iostat -x 1`
- Increase `par` in bitcoin.conf for parallel validation
- Check network: `iftop` or `nethogs`

### Check logs
```bash
# For systemd service
sudo journalctl -u electrumx -n 100 --no-pager

# Or from ElectrumX logs directory
tail -f /var/lib/electrumx/electrumx.log
```

## Performance Optimization

### For high-traffic servers

Increase limits in `/etc/security/limits.conf`:
```
_electrumx soft nofile 65536
_electrumx hard nofile 65536
_electrumx soft nproc 32768
_electrumx hard nproc 32768
```

### TCP tuning
Add to `/etc/sysctl.conf`:
```
net.core.somaxconn = 4096
net.ipv4.tcp_max_syn_backlog = 4096
net.core.rmem_max = 67108864
net.core.wmem_max = 67108864
```

Apply changes:
```bash
sudo sysctl -p
```

## Security Considerations

1. **Firewall**: Only expose ports 50001/50002 to internet
2. **SSL/TLS**: Use valid certificates for production
3. **RPC Password**: Use a strong, unique password for Bitcoin RPC
4. **Updates**: Keep both Bitcoin Classic and ElectrumX updated
5. **Monitoring**: Set up alerts for crashes or sync issues

## Additional Resources

- **Bitcoin Classic**: https://www.classicxbt.com
- **ElectrumX Documentation**: https://electrumx-spesmilo.readthedocs.io
- **Bitcoin RPC Documentation**: https://developer.bitcoin.org/reference/rpc/
- **Community Forum**: https://bitcointalk.org/

## Support

For issues:
1. Check ElectrumX logs for error messages
2. Verify Bitcoin Classic node is fully synced
3. Check network connectivity and firewall
4. Consult original ElectrumX documentation at https://github.com/spesmilo/electrumx

Good luck running your Bitcoin Classic ElectrumX server!

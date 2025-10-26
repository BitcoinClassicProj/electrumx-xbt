# Quick Start - ElectrumX Bitcoin Classic

Get your Bitcoin Classic ElectrumX server running in 10 minutes!

## TL;DR - Fast Setup

```bash
# 1. Ensure Bitcoin Classic is running
bitcoind -daemon

# 2. Install ElectrumX
cd /root/electrumx-bitcoinclassic
pip install -e ".[rocksdb,uvloop]"

# 3. Create config (~/.electrumx)
cat > ~/.electrumx << 'EOF'
COIN = BitcoinClassic
NET = mainnet
DAEMON_URL = http://bitcoinclassic:password@127.0.0.1:8333
HOST = 0.0.0.0
TCP_PORT = 50001
SSL_PORT = 50002
SSL_CERTFILE = /path/to/cert.pem
SSL_KEYFILE = /path/to/key.pem
DB_ENGINE = rocksdb
DB_DIRECTORY = /var/lib/electrumx
CACHE_MB = 1200
EOF

# 4. Generate SSL certificate
openssl req -new -x509 -days 365 -nodes \
  -out ~/.electrumx_cert.pem \
  -keyout ~/.electrumx_key.pem \
  -subj "/CN=localhost"

# 5. Start ElectrumX
electrumx_server
```

## Configuration Minimal Example

Required settings in `~/.electrumx`:

```ini
COIN = BitcoinClassic
NET = mainnet
DAEMON_URL = http://user:password@localhost:8333
HOST = 0.0.0.0
TCP_PORT = 50001
SSL_PORT = 50002
SSL_CERTFILE = /path/to/cert.pem
SSL_KEYFILE = /path/to/key.pem
```

## Bitcoin Classic RPC Setup

In `~/.bitcoin/bitcoin.conf`:

```ini
server=1
rpcuser=bitcoinclassic
rpcpassword=SECURE_PASSWORD_HERE
rpcallowip=127.0.0.1
rpcport=8333
txindex=1
blockfilterindex=1
```

Restart bitcoind: `bitcoind -daemon`

## One-Liner Install (if you're brave)

```bash
cd /tmp && git clone https://github.com/reallyshadydev/electrumx-bitcoinclassic.git && \
cd electrumx-bitcoinclassic && \
pip install -e ".[rocksdb,uvloop]" && \
echo "✓ ElectrumX installed! Now run: electrumx_server"
```

## Systemd Service (Advanced)

```bash
sudo tee /etc/systemd/system/electrumx.service > /dev/null << 'EOF'
[Unit]
Description=ElectrumX Bitcoin Classic
After=bitcoin.service

[Service]
ExecStart=/usr/local/bin/electrumx_server
Restart=on-failure
Environment="ELECTRUMX_HOME=/var/lib/electrumx"

[Install]
WantedBy=multi-user.target
EOF

sudo systemctl daemon-reload
sudo systemctl enable electrumx
sudo systemctl start electrumx
```

## Testing Your Server

```bash
# Test TCP connection
nc -zv localhost 50001

# Get server info
electrumx_rpc get_info

# Monitor logs (if systemd)
sudo journalctl -u electrumx -f
```

## Common Issues

| Problem | Solution |
|---------|----------|
| "Connection refused" | Check Bitcoin Classic RPC is running and credentials are correct |
| Port already in use | Change TCP_PORT and SSL_PORT in config |
| High memory usage | Reduce CACHE_MB setting |
| Slow sync | Ensure Bitcoin node has `txindex=1` and is fully synced |

## Next Steps

- Read full [SETUP_GUIDE.md](SETUP_GUIDE.md) for production deployment
- Configure firewall to expose ports 50001/50002
- Use valid SSL certificates (get from Let's Encrypt)
- Monitor with `electrumx_rpc` commands
- Check logs regularly for errors

## More Help

- Bitcoin Classic: https://www.classicxbt.com
- ElectrumX Docs: https://electrumx-spesmilo.readthedocs.io
- GitHub Issues: [Your Repo URL]

Happy indexing! 🚀

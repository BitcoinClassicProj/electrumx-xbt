#!/bin/bash
# ElectrumX Bitcoin Classic Startup Script

# Use Python 3.10
export PYTHON=python3.10

# Kill any existing instances
pkill -9 electrumx_server 2>/dev/null

# Set all required environment variables
export COIN="Bitcoin Classic"
export NET="mainnet"
export DB_DIRECTORY="/var/lib/electrumx"
export DB_ENGINE="leveldb"
export DAEMON_URL="http://bitcoinrpc:glova48\$@127.0.0.1:8332"
export SERVICES="tcp://0.0.0.0:50001,ssl://0.0.0.0:50002"
export SSL_CERTFILE="/root/.electrumx_cert.pem"
export SSL_KEYFILE="/root/.electrumx_key.pem"

# Performance tuning
export CACHE_MB=600
export REORG_LIMIT=200

# Logging
export LOG_LEVEL="INFO"

# Security
export ALLOW_ROOT=true

# Peer discovery
export PEER_DISCOVERY="ON"
export PEERS=""

# Resource limits
export MAX_SEND=8100000
export MAX_RECV=1000000
export COST_SOFT_LIMIT=0
export COST_HARD_LIMIT=0

# Rate limiting
export INITIAL_CONCURRENT=10
export REQUEST_SLEEP=2500
export REQUEST_TIMEOUT=30
export SESSION_TIMEOUT=600

# Maintenance
export COMPACTION_LEVEL=0

# Make sure database directory exists
mkdir -p /var/lib/electrumx

# Start the server
echo "Starting ElectrumX for Bitcoin Classic..."
echo "Configuration:"
echo "  COIN: $COIN"
echo "  NET: $NET"
echo "  DB_DIRECTORY: $DB_DIRECTORY"
echo "  DAEMON_URL: $DAEMON_URL"
echo "  SERVICES: $SERVICES"
echo "  Python: $(${PYTHON} --version)"
echo ""
echo "Starting server..."

# Use Python 3.10 wrapper for electrumx_server
$PYTHON -m electrumx.cli.electrumx_server

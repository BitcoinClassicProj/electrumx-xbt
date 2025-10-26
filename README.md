# ElectrumX - Bitcoin Classic Server

```
Licence: MIT
Original Author: Neil Booth
Current Maintainers: The Electrum developers
Bitcoin Classic Adaptation: Community Contributors
Language: Python (>= 3.10)
```

This is a fork of [ElectrumX](https://github.com/spesmilo/electrumx) configured for **Bitcoin Classic**.

## What is Bitcoin Classic?

Bitcoin Classic is the original Bitcoin implementation, continuing Bitcoin's original development path. It uses peer-to-peer technology to operate with no central authority. For more information, visit [https://www.classicxbt.com](https://www.classicxbt.com).

## What is ElectrumX?

ElectrumX is a server implementation of the Electrum protocol. It allows users to run their own Electrum server for Bitcoin Classic. It connects to your Bitcoin Classic full node and indexes the blockchain, allowing efficient querying of the history of arbitrary addresses. The server can be exposed publicly and joined to the public network of servers via peer discovery.

### Features

- Efficient blockchain indexing
- Support for address history queries
- Protocol 1.4+ compatible with Electrum clients
- Coin-specific customization for Bitcoin Classic

### Requirements

- Python 3.10+
- Bitcoin Classic full node (bitcoind)
- 8GB+ RAM recommended
- 100GB+ SSD for database (varies with chain history)

### Installation

```bash
# Clone this repository
git clone https://github.com/yourusername/electrumx-bitcoinclassic.git
cd electrumx-bitcoinclassic

# Install dependencies
pip install -e .

# Or with optional dependencies
pip install -e ".[rocksdb,uvloop]"
```

### Configuration & Running

1. Ensure Bitcoin Classic node is running and synced:
```bash
bitcoind -server -txindex
```

2. Create ElectrumX configuration file (`~/.electrumx`):
```
# Network
COIN = BitcoinClassic
NET = mainnet

# Bitcoin Classic node RPC connection
DAEMON_URL = http://user:password@localhost:8333

# Server binding
HOST = 0.0.0.0
TCP_PORT = 50001
SSL_PORT = 50002

# SSL certificates
SSL_CERTFILE = /path/to/cert.pem
SSL_KEYFILE = /path/to/key.pem

# Database
DB_ENGINE = rocksdb
DB_DIRECTORY = /var/lib/electrumx

# Other options
ALLOW_ROOT = true
PEER_DISCOVERY = on
PEERS = []
```

3. Start the server:
```bash
electrumx_server
```

### Documentation

- Original ElectrumX docs: [https://electrumx-spesmilo.readthedocs.io](https://electrumx-spesmilo.readthedocs.io)
- Bitcoin Classic: [https://www.classicxbt.com](https://www.classicxbt.com)
- ElectrumX GitHub: [https://github.com/spesmilo/electrumx](https://github.com/spesmilo/electrumx)

### Support & Contributing

For issues specific to Bitcoin Classic integration:
- GitHub Issues: [your repo URL]
- Bitcoin Classic Community: [https://www.classicxbt.com](https://www.classicxbt.com)

For issues with ElectrumX itself:
- Original Repo: [https://github.com/spesmilo/electrumx](https://github.com/spesmilo/electrumx)

### License

ElectrumX is released under the MIT License. See LICENSE file for details.

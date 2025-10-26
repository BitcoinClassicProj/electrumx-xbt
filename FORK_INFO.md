# ElectrumX Bitcoin Classic Fork Information

## Repository Summary

This is a fork of [ElectrumX](https://github.com/spesmilo/electrumx) configured and optimized for **Bitcoin Classic**.

### Repository Created
- **Date**: $(date)
- **Author**: reallyshadydev (dannyt89119@gmail.com)
- **Base**: ElectrumX by The Electrum Developers
- **Bitcoin Classic**: https://www.classicxbt.com

## What's Included

### 1. Core Changes
- ✅ **Bitcoin Classic Coin Definition** in `src/electrumx/lib/coins.py`
  - Network parameters and specifications
  - RPC port configuration (8333)
  - Genesis hash verification
  - Transaction deserializer for SegWit support

### 2. Configuration Updates
- ✅ **Updated pyproject.toml** 
  - Project renamed to `electrumx-bitcoinclassic`
  - Bitcoin Classic community attribution
  - Updated dependencies and keywords

- ✅ **Updated README.md**
  - Bitcoin Classic-specific documentation
  - Installation and setup instructions
  - Feature overview

### 3. Documentation
- ✅ **QUICK_START.md**: 10-minute rapid deployment guide
- ✅ **SETUP_GUIDE.md**: Comprehensive production deployment guide

## Key Features for Bitcoin Classic

### Network Configuration
```python
NAME = "Bitcoin Classic"
SHORTNAME = "BCC"
GENESIS_HASH = '000000000019d6689c085ae165831e934ff763ae46a2a6c172b3f1b60a8ce26f'
P2PKH_VERBYTE = 0x00 (standard Bitcoin)
P2SH_VERBYTES = (0x05,) (standard Bitcoin)
RPC_PORT = 8333 (Bitcoin Classic default)
```

### Address Compatibility
- **Pay-to-Public-Key-Hash (P2PKH)**: Addresses starting with '1'
- **Pay-to-Script-Hash (P2SH)**: Addresses starting with '3'
- **Extended Keys**: BIP32 standard (xpub/xprv)

### Blockchain Features
- **Segmentation Witness (SegWit)** support via DeserializerSegWit
- **Transaction indexing** for efficient address history queries
- **Block filtering** support
- **Reorganization limit**: 200 blocks

## Installation

### Quick Install
```bash
git clone https://github.com/reallyshadydev/electrumx-bitcoinclassic.git
cd electrumx-bitcoinclassic
pip install -e ".[rocksdb,uvloop]"
```

### Requirements
- Python 3.10+
- Bitcoin Classic full node
- 8GB+ RAM
- 150GB+ SSD storage

## Configuration

Minimal `~/.electrumx` configuration:
```ini
COIN = BitcoinClassic
NET = mainnet
DAEMON_URL = http://user:pass@localhost:8333
HOST = 0.0.0.0
TCP_PORT = 50001
SSL_PORT = 50002
DB_ENGINE = rocksdb
DB_DIRECTORY = /var/lib/electrumx
```

## Running the Server

```bash
# Start Bitcoin Classic node
bitcoind -daemon

# Start ElectrumX
electrumx_server

# Monitor logs
electrumx_rpc get_info
```

## Commits in This Fork

### 1. Initial Fork Setup
- Fork ElectrumX for Bitcoin Classic
- Add Bitcoin Classic coin definition
- Update project metadata

### 2. Documentation
- Add QUICK_START.md
- Add comprehensive SETUP_GUIDE.md

## Technical Details

### Coin Class Hierarchy
```
Coin (base class)
  └── BitcoinMixin
      └── BitcoinClassic
```

### Deserializer
- Uses `DeserializerSegWit` for SegWit transaction support
- Compatible with all Bitcoin Classic transaction types

### Peer Discovery
- DNS seed: `xbt-seed.s3na.xyz`
- Peer discovery enabled by default
- Public peer network support

## Differences from Bitcoin

Bitcoin Classic and modern Bitcoin have these key differences:

1. **Block Size**: Bitcoin Classic allows larger blocks
2. **Script**: Supports all Bitcoin script types
3. **AuxPoW**: Merge mining support at block 143000+
4. **Development**: Focuses on the original Bitcoin vision

## Compatibility

✅ Compatible with:
- Electrum wallet clients
- Standard Electrum protocol (1.4+)
- Bitcoin Classic full node (v143000+)
- RocksDB and LevelDB databases
- Linux, macOS, and BSD

## Performance Considerations

### Recommended Hardware
- **CPU**: 4+ cores
- **RAM**: 16GB (8GB minimum)
- **Storage**: 200GB+ SSD
- **Network**: 100 Mbps+

### Database Recommendations
- RocksDB (recommended) for better performance
- LevelDB for lower resource usage

## Security Notes

1. Use valid SSL certificates for production
2. Firewall ports 50001/50002 appropriately
3. Use strong RPC credentials
4. Keep Bitcoin Classic and ElectrumX updated
5. Monitor disk space and performance

## Community & Support

- **Bitcoin Classic**: https://www.classicxbt.com
- **ElectrumX Original**: https://github.com/spesmilo/electrumx
- **BitcoinTalk**: https://bitcointalk.org/

## License

MIT License - See LICENSE file for details

## Contributing

Contributions welcome! Areas of interest:
- Performance optimization
- Additional altcoin configurations
- Testing and quality assurance
- Documentation improvements

## Acknowledgments

- **ElectrumX**: Original authors and maintainers
- **Bitcoin Classic**: Community and developers
- **Bitcoin/Bitcoin Core**: Original implementation

---

For detailed setup instructions, see [docs/SETUP_GUIDE.md](docs/SETUP_GUIDE.md)

For quick deployment, see [docs/QUICK_START.md](docs/QUICK_START.md)

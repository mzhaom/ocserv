# Debian Packaging for ocserv

This directory contains Debian packaging files for building ocserv packages.

## Quick Start

### Build Packages

Use one of the provided build scripts:

```bash
# Full build with detailed output and checks
./build-deb.sh

# Quick build with minimal output
./build-deb-quick.sh
```

### Install Packages

After building:

```bash
sudo dpkg -i ../ocserv_*.deb
sudo apt-get install -f  # Install any missing dependencies
```

## Build Scripts

### build-deb.sh
Full-featured build script with:
- Colorized progress indicators
- Automatic cleanup of previous builds
- Parallel build using all CPU cores
- Package information display
- Lintian quality checks
- Clear installation instructions

### build-deb-quick.sh
Minimal output for quick rebuilds:
- Essential output only
- Fast iteration during development
- Shows final package list

## Manual Build

If you prefer to build manually:

```bash
# Clean previous builds
make clean
rm -rf debian/tmp debian/.debhelper

# Generate configure if needed
./autogen.sh

# Build packages
dpkg-buildpackage -us -uc -b
```

## Package Contents

### ocserv (binary package)
- Main VPN server daemon
- Control tool (occtl)
- Password utility (ocpasswd)
- Systemd service file
- Sample configurations

### ocserv-doc (documentation package)
- Additional documentation
- Markdown guides (Radius, OIDC)

## Package Features

- ✅ PAM authentication support
- ✅ Radius authentication
- ✅ GSSAPI/Kerberos support
- ✅ Two-factor authentication (OTP)
- ✅ LZ4 compression
- ✅ Seccomp sandboxing
- ✅ Systemd integration
- ✅ Hardening flags enabled

## Files

- `control` - Package metadata and dependencies
- `rules` - Build configuration
- `changelog` - Version history
- `copyright` - License information (DEP-5)
- `*.install` - File installation lists
- `ocserv.postinst` - Post-installation script
- `ocserv.postrm` - Post-removal script
- `source/format` - Source package format

## Build Requirements

Install build dependencies:

```bash
sudo apt-get install -y debhelper dh-autoreconf pkg-config \
  libgnutls28-dev libev-dev libreadline-dev libpam0g-dev \
  liblz4-dev libseccomp-dev libnl-route-3-dev libkrb5-dev \
  libradcli-dev libcurl4-gnutls-dev libcjose-dev libjansson-dev \
  liboath-dev libprotobuf-c-dev libtalloc-dev protobuf-c-compiler \
  gperf ipcalc-ng ronn nettle-dev
```

## Package Versions

- Format: `X.Y.Z-N`
- X.Y.Z: Upstream version
- N: Debian revision

Current: `1.3.0-1`

## Troubleshooting

### Build fails with missing dependencies
```bash
sudo apt-get build-dep ocserv
```

### Clean build environment
```bash
make clean
rm -rf debian/tmp debian/.debhelper debian/*-stamp
```

### Check package quality
```bash
lintian ../ocserv_*.deb
```

## References

- [Debian Policy Manual](https://www.debian.org/doc/debian-policy/)
- [Debian New Maintainers' Guide](https://www.debian.org/doc/manuals/maint-guide/)
- [ocserv Documentation](https://ocserv.openconnect-vpn.net/)


#!/bin/bash
#
# build-deb-quick.sh - Quick Debian package builder (minimal output)
#

set -e
cd "$(dirname "$0")"

# Quick clean
rm -rf debian/tmp debian/.debhelper 2>/dev/null || true

# Generate configure if needed
[ ! -f configure ] && ./autogen.sh > /dev/null 2>&1

# Build
echo "Building ocserv Debian packages..."
dpkg-buildpackage -us -uc -b -j$(nproc) 2>&1 | grep -E "(dpkg-deb: building|error:|Error)"

# Show results
cd ..
echo ""
echo "Built packages:"
ls -lh ocserv*.deb 2>/dev/null | awk '{print "  " $9 " (" $5 ")"}'
echo ""
echo "Install with: sudo dpkg -i ocserv_*.deb && sudo apt-get install -f"


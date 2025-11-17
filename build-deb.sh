#!/bin/bash
#
# build-deb.sh - Build Debian packages for ocserv
#
# This script builds binary Debian packages following best practices.
#

set -e  # Exit on error

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

echo -e "${BLUE}========================================${NC}"
echo -e "${BLUE}  ocserv Debian Package Builder${NC}"
echo -e "${BLUE}========================================${NC}"
echo ""

# Check if we're in the right directory
if [ ! -f "configure.ac" ] || [ ! -d "debian" ]; then
    echo -e "${RED}Error: Must be run from ocserv source root directory${NC}"
    exit 1
fi

# Clean previous build artifacts
echo -e "${YELLOW}[1/4] Cleaning previous build artifacts...${NC}"
if [ -f Makefile ]; then
    make clean 2>/dev/null || true
fi
rm -rf debian/tmp debian/.debhelper debian/*-stamp
rm -f debian/files debian/*.substvars debian/*.debhelper.log
rm -f debian/ocserv/ debian/ocserv-doc/ debian/ocserv-dbgsym/

# Generate configure script if needed
if [ ! -f configure ]; then
    echo -e "${YELLOW}[2/4] Running autogen.sh to generate configure script...${NC}"
    ./autogen.sh
else
    echo -e "${YELLOW}[2/4] Configure script exists, skipping autogen...${NC}"
fi

# Build the package
echo -e "${YELLOW}[3/4] Building Debian packages...${NC}"
echo ""
dpkg-buildpackage -us -uc -b -j$(nproc)

# Check results
echo ""
echo -e "${YELLOW}[4/4] Checking build results...${NC}"

cd ..
if [ -f ocserv_*.deb ]; then
    echo -e "${GREEN}✓ Build successful!${NC}"
    echo ""
    echo -e "${BLUE}Built packages:${NC}"
    ls -lh ocserv*.deb ocserv*.ddeb 2>/dev/null | awk '{print "  " $9 " (" $5 ")"}'
    
    echo ""
    echo -e "${BLUE}Package details:${NC}"
    dpkg-deb -I ocserv_*.deb | grep -E "Package:|Version:|Architecture:|Installed-Size:" | sed 's/^/  /'
    
    echo ""
    echo -e "${GREEN}To install the package:${NC}"
    echo -e "  ${YELLOW}sudo dpkg -i ocserv_*.deb${NC}"
    echo -e "  ${YELLOW}sudo apt-get install -f${NC}"
    echo ""
    
    # Optional: Run lintian
    if command -v lintian &> /dev/null; then
        echo -e "${BLUE}Running lintian checks...${NC}"
        lintian ocserv_*.deb 2>&1 | grep -v "^N:" | head -15 || true
        echo ""
    fi
else
    echo -e "${RED}✗ Build failed - no .deb file found${NC}"
    exit 1
fi

echo -e "${GREEN}========================================${NC}"
echo -e "${GREEN}  Build Complete!${NC}"
echo -e "${GREEN}========================================${NC}"


#!/usr/bin/env bash
set -euo pipefail

# ============================================================================
# One-Command Cloud VM Builder for Custom Helium (Pill URL Bar + Pill Tabs)
# ============================================================================
# Recommended VM specs (Ubuntu 24.04 / Debian 12+, x86_64):
#   - CPU:  16-32 vCPUs (builds in ~1.5-2.5 hours)
#   - RAM:  32-64 GB
#   - Disk: 150 GB SSD
#
# Usage on a fresh cloud VM:
#   git clone --recurse-submodules https://github.com/warnasooriyapasan-ai/helium-linux.git
#   cd helium-linux
#   ./cloud-build.sh

echo "=== 1. Checking Docker ==="
if ! command -v docker >/dev/null 2>&1; then
  echo "Installing Docker..."
  curl -fsSL https://get.docker.com | sudo sh
  sudo usermod -aG docker "$USER" || true
  echo "Docker installed. If permission errors occur, re-run with: sudo ./cloud-build.sh"
fi

echo "=== 2. Ensuring helium-chromium submodule is synced ==="
git submodule sync --recursive
git submodule update --init --recursive

echo "=== 3. Building Helium inside Docker container ==="
scripts/docker-build.sh

echo "=== 4. Packaging (.deb, AppImage, tar.xz) ==="
MAKE_DEB=1 package/docker-package.sh

echo ""
echo "=== Build Complete! ==="
echo "Output packages are in ./build/:"
ls -lh build/*.deb build/*.AppImage build/*.tar.xz 2>/dev/null || ls -lh build/

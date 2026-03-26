#!/bin/bash
# =============================================================
# DECENT OS — Master Build Script
# Locksley Media 2026
# =============================================================

set -e  # Exit immediately if any command fails
set -u  # Treat unset variables as errors

# Colors for output
GREEN="\033[0;32m"
YELLOW="\033[1;33m"
RED="\033[0;31m"
NC="\033[0m" # No Color

# Build configuration
DECENT_VERSION="0.1.0"
BUILD_DIR="$(pwd)/build"
OUTPUT_DIR="$BUILD_DIR/output"
CHROOT_DIR="$BUILD_DIR/chroot"
ISO_NAME="decent-os-$DECENT_VERSION.iso"

# Logging
log() { echo -e "${GREEN}[DECENT]${NC} $1"; }
warn() { echo -e "${YELLOW}[WARN]${NC} $1"; }
error() { echo -e "${RED}[ERROR]${NC} $1"; exit 1; }

# Check we're running as root
check_root() {
  if [ "$EUID" -ne 0 ]; then
    error "Build script must run as root. Use: sudo bash build/build.sh"
  fi
}

# Main build stages
build_base() {
  log "Stage 1: Building base system..."
  bash "$BUILD_DIR/scripts/01_base.sh"
}

apply_privacy() {
  log "Stage 2: Applying privacy stack..."
  bash "$BUILD_DIR/scripts/02_privacy.sh"
}

configure_desktop() {
  log "Stage 3: Configuring desktop..."
  bash "$BUILD_DIR/scripts/03_desktop.sh"
}

install_raven() {
  log "Stage 4: Installing Raven..."
  bash "$BUILD_DIR/scripts/04_raven.sh"
}

build_iso() {
  log "Stage 5: Building ISO..."
  bash "$BUILD_DIR/scripts/05_iso.sh"
}

# Run the build
main() {
  log "Starting Decent OS $DECENT_VERSION build"
  log "This will take 20-40 minutes"
  mkdir -p "$OUTPUT_DIR"
  check_root
  build_base
  apply_privacy
  configure_desktop
  install_raven
  build_iso
  log "Build complete: $OUTPUT_DIR/$ISO_NAME"
}

main

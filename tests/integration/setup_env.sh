#!/bin/bash
# Setup environment for KoReader integration tests

# Allow overriding KOREADER_DIR via environment variable
# Default to the sister directory if not specified
KOREADER_DIR="${KOREADER_DIR:-../koreader}"
PLUGIN_DIR="$(pwd)"
TARGET_DIR="$KOREADER_DIR/plugins/KoDokuWiki"

echo "Deploying plugin to $TARGET_DIR..."

# Create target directory
mkdir -p "$TARGET_DIR"

# Copy files (excluding .git and other unnecessary files)
# Use -r for recursive, -v for verbose
rsync -av --exclude='.git' --exclude='.github' --exclude='tests' --exclude='setup_env.sh' "$PLUGIN_DIR/" "$TARGET_DIR/"

echo "Deployment complete."

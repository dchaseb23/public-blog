#!/bin/sh
# Cloudflare Pages build script — pins Zola so deploys never drift.
set -eu

ZOLA_VERSION="0.23.6"
ZOLA_URL="https://github.com/getzola/zola/releases/download/v${ZOLA_VERSION}/zola-v${ZOLA_VERSION}-x86_64-unknown-linux-gnu.tar.gz"

echo "Downloading zola v${ZOLA_VERSION}..."
curl -fsSL "$ZOLA_URL" | tar xz zola
chmod +x zola

exec ./zola build
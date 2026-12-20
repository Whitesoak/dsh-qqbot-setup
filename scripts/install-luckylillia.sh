#!/bin/sh
# Download a macOS ARM64 LuckyLilliaBot CLI release. Adjust VERSION / ARCH
# for other platforms; see https://luckylillia.com for official downloads.
set -eu

VERSION="${LLBOT_VERSION:-9.0.13}"
ARCH="${LLBOT_ARCH:-macos-arm64}"
DEST="${LLBOT_DIR:-$HOME/qqbot/LuckyLillia}"
URL="https://github.com/LuckyLilliaDev/LuckyLilliaBot/releases/download/v${VERSION}/LuckyLillia-CLI-${ARCH}.tar.xz"

mkdir -p "$DEST"
ARCHIVE="$DEST/LuckyLillia-CLI-${ARCH}.tar.xz"
curl -fL "$URL" -o "$ARCHIVE"
tar -xJf "$ARCHIVE" -C "$DEST"
chmod +x "$DEST/LuckyLillia.sh" 2>/dev/null || true
echo "LuckyLilliaBot extracted to: $DEST"
echo "Start with: cd \"$DEST\" && ./LuckyLillia.sh"

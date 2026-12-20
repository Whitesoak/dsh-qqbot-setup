#!/bin/sh
# Install the OneBot 11 DSH plugin into a DSH profile.
# Usage: ./scripts/install-dsh-qqbot.sh [profile] [dsh-binary]
set -eu

PROFILE="${1:-web}"
if [ "${2:-}" != "" ]; then
  DSH_BIN="$2"
elif [ -x "/Applications/DeepSeek Harness.app/Contents/Resources/runtime/cli/bin/dsh" ]; then
  DSH_BIN="/Applications/DeepSeek Harness.app/Contents/Resources/runtime/cli/bin/dsh"
else
  DSH_BIN="$(command -v dsh || true)"
fi

if [ -z "$DSH_BIN" ] || [ ! -x "$DSH_BIN" ]; then
  echo "DSH CLI not found. Pass the DSH binary as the second argument." >&2
  exit 1
fi

"$DSH_BIN" plugin --profile "$PROFILE" add dsh-onebot-qq

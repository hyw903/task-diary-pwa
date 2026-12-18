#!/bin/bash
cd "$(dirname "$0")" || exit 1
URL="file://$PWD/index.html"
BIN=$(command -v google-chrome || command -v chromium || command -v chromium-browser || command -v microsoft-edge)
if [ -n "$BIN" ]; then "$BIN" --app="$URL" --window-size=460,880 >/dev/null 2>&1 &
else xdg-open "$URL"; fi

#!/bin/bash
cd "$(dirname "$0")" || exit 1
URL="file://$PWD/index.html"
if [ -d "/Applications/Google Chrome.app" ]; then
  open -na "Google Chrome" --args --app="$URL" --window-size=460,880
elif [ -d "/Applications/Microsoft Edge.app" ]; then
  open -na "Microsoft Edge" --args --app="$URL" --window-size=460,880
else
  open "$URL"
fi

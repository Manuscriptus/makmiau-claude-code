#!/bin/sh
# Hands a Claude Code hook to MakMiau, the cat in your Mac menu bar, and exits.
# The hook JSON is on stdin and goes straight to the app on this Mac. Nothing goes online.
# Prints nothing and always exits 0, so it can't block Claude or add text to your prompt.

if [ -x /Applications/MakMiau.app/Contents/MacOS/MakMiau ]; then
  /Applications/MakMiau.app/Contents/MacOS/MakMiau hook >/dev/null 2>&1
elif [ -x ~/Applications/MakMiau.app/Contents/MacOS/MakMiau ]; then
  ~/Applications/MakMiau.app/Contents/MacOS/MakMiau hook >/dev/null 2>&1
fi
exit 0

#!/bin/bash
# Quick setup for Pixel Agents Standalone
# Visualize your Claude Code agents as pixel characters in a virtual office

set -e

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
cd "$SCRIPT_DIR"

echo "Installing dependencies..."
npm install
cd webview-ui && npm install && cd ..

echo "Building..."
npm run build

echo ""
echo "Setup complete! To start the pixel agents viewer:"
echo "  cd pixel-agents && npm start"
echo "  Then open http://localhost:3456 in your browser"
echo ""
echo "To auto-launch when Claude Code starts, add this to ~/.claude/settings.json:"
echo '  "hooks": {'
echo '    "SessionStart": [{'
echo '      "matcher": "",'
echo '      "hooks": [{'
echo '        "type": "command",'
echo "        \"command\": \"$SCRIPT_DIR/scripts/cmux-hook.sh\""
echo '      }]'
echo '    }]'
echo '  }'

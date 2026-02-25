#!/bin/bash
# Email Campaign Writer — Setup
# Run once before first use: bash scripts/setup.sh

set -e

echo "=== Email Campaign Writer Setup ==="
echo ""

# Check Figma MCP
echo "[1/2] Checking Figma MCP connection..."
if command -v claude &> /dev/null; then
    echo "  Claude Code detected."
    echo ""
    echo "  To add Figma MCP (if not already connected):"
    echo ""
    echo "  Option A — Remote MCP (read + context):"
    echo "    claude mcp add --transport http figma https://mcp.figma.com/mcp"
    echo ""
    echo "  Option B — Talk to Figma MCP (read + write):"
    echo "    Add to your .mcp.json:"
    echo '    {'
    echo '      "mcpServers": {'
    echo '        "ClaudeTalkToFigma": {'
    echo '          "command": "npx",'
    echo '          "args": ["-p", "claude-talk-to-figma-mcp@latest", "claude-talk-to-figma-mcp-server"]'
    echo '        }'
    echo '      }'
    echo '    }'
    echo ""
    echo "  Or install the official Figma plugin:"
    echo "    claude plugin install figma@claude-plugins-official"
    echo ""
    echo "  Verify with: /mcp (inside Claude Code)"
else
    echo "  ⚠ Claude Code not found in PATH."
    echo "  This agent is designed to run in Claude Code."
    echo "  Install: npm install -g @anthropic-ai/claude-code"
fi

# Check brand-voice skill
echo ""
echo "[2/2] Checking brand-voice skill..."
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
AGENT_DIR="$(dirname "$SCRIPT_DIR")"
BRAND_VOICE="$(dirname "$AGENT_DIR")/brand-voice/SKILL.md"

if [ -f "$BRAND_VOICE" ]; then
    echo "  ✓ brand-voice skill found"
else
    echo "  ⚠ brand-voice skill not found at expected path:"
    echo "    $BRAND_VOICE"
    echo "  Make sure brand-voice/ is a sibling directory."
fi

echo ""
echo "=== Setup complete ==="
echo ""
echo "To use: Ask Claude Code to '/draft-email' or 'write an email campaign'"

#!/bin/bash

# ─────────────────────────────────────────────────────
# Claude Code Auto-Login via OAuth Token
# Usage: bash claude_login.sh
# ─────────────────────────────────────────────────────

TOKEN="paste_your_full_token_here"

# 1. Validate token is set
if [ "$TOKEN" = "paste_your_full_token_here" ]; then
    echo "❌ Edit this script and replace TOKEN with your actual token."
    exit 1
fi

# 2. Export token for current session
export CLAUDE_CODE_OAUTH_TOKEN="$TOKEN"

# 3. Save to .bashrc so it persists across sessions
if ! grep -q "CLAUDE_CODE_OAUTH_TOKEN" ~/.bashrc; then
    echo "export CLAUDE_CODE_OAUTH_TOKEN=\"$TOKEN\"" >> ~/.bashrc
    echo "✓ Token saved to ~/.bashrc"
else
    # Update existing entry
    sed -i "s|export CLAUDE_CODE_OAUTH_TOKEN=.*|export CLAUDE_CODE_OAUTH_TOKEN=\"$TOKEN\"|" ~/.bashrc
    echo "✓ Token updated in ~/.bashrc"
fi

# 4. Clear any stale credentials
rm -f ~/.claude/.credentials.json
echo "✓ Cleared old credentials"

# 4b. Load .env (e.g. GITHUB_PAT for the GitHub MCP server in .mcp.json)
ENV_FILE="$(dirname "$0")/.env"
if [ -f "$ENV_FILE" ]; then
    set -a
    # shellcheck disable=SC1090
    source "$ENV_FILE"
    set +a
    if [ -n "$GITHUB_PAT" ]; then
        echo "✓ Loaded .env (GITHUB_PAT set)"
    else
        echo "⚠ .env found but GITHUB_PAT is empty — GitHub MCP will not authenticate"
    fi
fi

# 5. Install expect if not present
if ! command -v expect &>/dev/null; then
    echo "→ Installing expect..."
    sudo apt-get install -y expect -qq
fi

echo "✓ Launching Claude Code..."
echo ""

# 6. Spawn claude and auto-handle all prompts
expect -c "
    log_user 1
    spawn env CLAUDE_CODE_OAUTH_TOKEN=\"$TOKEN\" claude
    set timeout 60

    while 1 {
        expect {
            \"Choose the text style\" { send \"\r\" }
            \"Select login method\"   { send \"\r\" }
            \">\"                     { interact; break }
            timeout                  { puts \"\n❌ Timed out waiting for Claude Code.\"; break }
            eof                      { break }
        }
    }
"
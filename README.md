# claude-testing

A small helper project that automates logging **Claude Code** into an account using an
OAuth token, plus a configured **GitHub MCP server** — aimed at non-interactive / headless
environments (e.g. WSL) where the normal browser login flow is awkward.

## 🤖 Built entirely by Claude

Everything in this repository was created by **Claude** (Anthropic's Claude Code), including:

- Writing and debugging the `install.sh` auto-login script.
- Diagnosing why the MCP servers (`github`, `claude_design`) were failing to connect.
- Configuring and verifying the GitHub MCP server in `.mcp.json` against the
  [official GitHub MCP server](https://github.com/github/github-mcp-server).
- Setting up secret handling (`.env`, `.gitignore`) so no tokens are committed.
- **Creating this `claude-testing` repository, the initial commit, and pushing the code to GitHub** —
  all performed by Claude.
- Authoring this `README.md`.

In short: the code, the configuration, the repository creation, and the push were all done by Claude.

## Contents

| File | Purpose |
|------|---------|
| `install.sh` | Auto-login script: exports the OAuth token, clears stale creds, loads `.env`, and drives Claude Code's first-run prompts via `expect`. |
| `.mcp.json` | MCP server configuration (GitHub MCP server over HTTP). |
| `.env` | **Not committed.** Holds `GITHUB_PAT` for the GitHub MCP server. |
| `CLAUDE.md` | Project guidance for Claude Code. |

## Usage

1. Create a `.env` file with your GitHub Personal Access Token:

   ```bash
   echo 'GITHUB_PAT=ghp_your_token_here' > .env
   ```

2. Edit `install.sh` and set `TOKEN` to your Claude Code OAuth token.

3. Run it:

   ```bash
   bash install.sh
   ```

## 🔒 Security

No secrets are committed to this repository:

- `.env` (your `GITHUB_PAT`) is git-ignored.
- `.claude/settings.local.json` and any `*.credentials.json` are git-ignored.
- The OAuth token in `install.sh` is a **placeholder** (`paste_your_full_token_here`) — replace it locally and never commit a real one.

If a token ever leaks, **rotate it immediately**.

# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Purpose

This repo contains a single helper script that automates logging Claude Code into
an account using an OAuth token, intended for non-interactive / headless environments
(e.g. WSL) where the normal browser login flow is awkward.

## Running

```bash
bash install.sh
```

What `install.sh` does, in order:
1. Exports `CLAUDE_CODE_OAUTH_TOKEN` for the current shell.
2. Appends (or updates via `sed`) that export in `~/.bashrc` so it persists.
3. Removes `~/.claude/.credentials.json` to clear stale credentials.
4. Installs `expect` via `apt-get` if missing (requires `sudo`).
5. Uses an `expect` script to spawn `claude` and auto-answer the first-run prompts
   ("Choose the text style", "Select login method"), then hands control to the user
   at the `>` prompt.

## Conventions

- The OAuth token is hardcoded in the `TOKEN` variable at the top of `install.sh`.
  Tokens are secrets — do not commit a real token to a shared/public location, and
  rotate it if it leaks. When editing the script, keep the token in that single
  variable rather than scattering it across the file.
- The script targets `bash` on Debian/Ubuntu-style systems (uses `apt-get`).

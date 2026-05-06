#!/bin/bash
set -e
export NVM_DIR="$HOME/.nvm"; [ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh"
REPO_URL="https://github.com/apoorav21/llm-knowledge-base.git"
INSTALL_DIR="$HOME/llm-knowledge-base"
command -v node &>/dev/null || { echo "Install Node.js first: nvm install --lts"; exit 1; }
command -v claude &>/dev/null || npm install -g @anthropic-ai/claude-code
git clone "$REPO_URL" "$INSTALL_DIR"
cd "$INSTALL_DIR"
mkdir -p "$HOME/.kb-logs"
COMPILE="0 6 * * * cd \"$INSTALL_DIR\" && claude -p \"Read CLAUDE.md. Process new raw/ files into wiki.\" >> \"$HOME/.kb-logs/compile.log\" 2>&1"
LINT="0 7 * * 0 cd \"$INSTALL_DIR\" && claude -p \"Read CLAUDE.md. Full wiki health check, write lint report.\" >> \"$HOME/.kb-logs/lint.log\" 2>&1"
(crontab -l 2>/dev/null; echo "$COMPILE"; echo "$LINT") | crontab -
echo "Done! Open Obsidian -> Open folder -> $INSTALL_DIR"

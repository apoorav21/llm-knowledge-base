#!/bin/bash
# =============================================================================
# setup-cron.sh — Level 3 Automation for Personal Knowledge Base
# Sets up daily auto-compilation and weekly health checks via cron
# =============================================================================
# Usage:
#   1. Edit VAULT_PATH below to point to where you placed this vault
#   2. Run: chmod +x setup-cron.sh && ./setup-cron.sh
# =============================================================================

# ─── EDIT THIS ────────────────────────────────────────────────────────────────
VAULT_PATH="$HOME/personal-knowledge-base"
# ──────────────────────────────────────────────────────────────────────────────

set -e

echo ""
echo "╔══════════════════════════════════════════════════════════╗"
echo "║     Personal Knowledge Base — Cron Automation Setup     ║"
echo "╚══════════════════════════════════════════════════════════╝"
echo ""
echo "Vault path: $VAULT_PATH"
echo ""

# ─── Pre-flight checks ────────────────────────────────────────────────────────

# Check vault exists
if [ ! -d "$VAULT_PATH" ]; then
    echo "❌  Vault not found at: $VAULT_PATH"
    echo "    Please move your vault there, or edit VAULT_PATH in this script."
    exit 1
fi

# Check CLAUDE.md exists
if [ ! -f "$VAULT_PATH/CLAUDE.md" ]; then
    echo "❌  CLAUDE.md not found in vault. Is the vault set up correctly?"
    exit 1
fi

# Check Claude Code is installed
if ! command -v claude &> /dev/null; then
    echo "❌  Claude Code not found in PATH."
    echo "    Install it at: https://claude.ai/code"
    echo "    Then re-run this script."
    exit 1
fi

echo "✅  Vault found"
echo "✅  CLAUDE.md present"
echo "✅  Claude Code installed at: $(which claude)"
echo ""

# ─── Create log directory ─────────────────────────────────────────────────────

LOG_DIR="$HOME/.kb-logs"
mkdir -p "$LOG_DIR"
echo "✅  Log directory: $LOG_DIR"

# ─── Build cron jobs ──────────────────────────────────────────────────────────

# Daily compile at 6:00 AM — processes any new files in raw/
COMPILE_PROMPT="Read CLAUDE.md. Find all files in raw/ that do not yet have a corresponding summary in wiki/sources/. For each new source: create a source summary in wiki/sources/, create or update concept and entity pages, add [[wikilinks]] between related pages, and update wiki/index.md and wiki/log.md. If there are no new sources, append a one-line 'no new sources' note to wiki/log.md and exit."

COMPILE_JOB="0 6 * * * cd \"$VAULT_PATH\" && claude -p \"$COMPILE_PROMPT\" >> \"$LOG_DIR/compile.log\" 2>&1"

# Weekly lint on Sunday at 7:00 AM — health check and gap analysis
LINT_PROMPT="Read CLAUDE.md. Perform a full wiki health check: find contradictions between pages, find orphan pages with no inbound wikilinks, find broken wikilinks and create stubs for the top 5, fix missing frontmatter automatically, flag stale content older than 6 months, suggest 3-5 research questions. Write a report to wiki/outputs/lint-report-\$(date +%Y-%m-%d).md and update wiki/log.md."

LINT_JOB="0 7 * * 0 cd \"$VAULT_PATH\" && claude -p \"$LINT_PROMPT\" >> \"$LOG_DIR/lint.log\" 2>&1"

# ─── Install cron jobs ────────────────────────────────────────────────────────

# Preserve existing crontab, add new jobs (avoid duplicates)
EXISTING=$(crontab -l 2>/dev/null || echo "")

# Remove any previous KB jobs before re-adding
CLEANED=$(echo "$EXISTING" | grep -v "personal-knowledge-base\|kb-logs/compile\|kb-logs/lint" || true)

NEW_CRONTAB="$CLEANED
# Personal Knowledge Base — Daily compile (added $(date +%Y-%m-%d))
$COMPILE_JOB
# Personal Knowledge Base — Weekly lint (added $(date +%Y-%m-%d))
$LINT_JOB"

echo "$NEW_CRONTAB" | crontab -

echo ""
echo "✅  Cron jobs installed:"
echo ""
echo "   📚 Daily at 6:00 AM  — auto-compile new sources from raw/"
echo "   🔍 Every Sunday 7 AM — wiki health check (lint)"
echo ""
echo "   Logs:"
echo "   - Compile: $LOG_DIR/compile.log"
echo "   - Lint:    $LOG_DIR/lint.log"
echo ""
echo "To verify cron is set up:  crontab -l"
echo "To watch compile logs:     tail -f $LOG_DIR/compile.log"
echo "To remove the jobs:        run remove-cron.sh"
echo ""
echo "╔══════════════════════════════════════════════════════════╗"
echo "║  All done! Drop articles into raw/articles/ and they    ║"
echo "║  will be compiled into your wiki automatically at 6am.  ║"
echo "╚══════════════════════════════════════════════════════════╝"
echo ""

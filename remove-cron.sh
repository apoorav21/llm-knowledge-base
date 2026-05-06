#!/bin/bash
# Removes the knowledge base cron jobs installed by setup-cron.sh

EXISTING=$(crontab -l 2>/dev/null || echo "")
CLEANED=$(echo "$EXISTING" | grep -v "personal-knowledge-base\|kb-logs/compile\|kb-logs/lint\|Personal Knowledge Base" || true)
echo "$CLEANED" | crontab -

echo "✅  Knowledge base cron jobs removed."
echo "    Run 'crontab -l' to confirm."

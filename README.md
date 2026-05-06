# llm-knowledge-base
A self-compiling LLM knowledge base — your external brain. Based on Karpathy's pattern.
Drop articles into raw/. The AI compiles a wiki. You ask questions, it answers from your own sources.
## Quick Install
```bash
curl -fsSL https://raw.githubusercontent.com/apoorav21/llm-knowledge-base/main/install.sh | bash
```
## Slash Commands (in Claude Code)
- `/wiki-compile` — compile new raw/ sources into wiki pages
- `/wiki-query [question]` — research a question, file the answer back
- `/wiki-lint` — health check, fix gaps and broken links
## Automation
`setup-cron.sh` installs daily 6am compile + Sunday 7am lint via cron.
## Based On
Karpathy's LLM knowledge base pattern (April 2025).

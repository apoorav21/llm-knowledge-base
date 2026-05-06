# Personal Knowledge Base — Setup Guide

A self-compiling, self-maintaining external brain based on Karpathy's LLM knowledge base pattern.
Configured for **personal learning** with **Level 3 full automation** (daily auto-compile via cron).

---

## What's in This Vault

```
personal-knowledge-base/
├── raw/                          ← Drop your articles here (you add, AI reads)
│   ├── articles/                 ← Web-clipped articles and essays
│   ├── papers/                   ← Academic papers and research
│   ├── repos/                    ← Tool/framework documentation
│   ├── datasets/                 ← Reference data
│   └── assets/                   ← Images from sources
├── wiki/                         ← AI-built and AI-maintained knowledge base
│   ├── index.md                  ← Master table of contents (AI-maintained)
│   ├── log.md                    ← Append-only activity log (AI-maintained)
│   ├── concepts/                 ← One file per idea or mental model
│   ├── entities/                 ← People, books, tools, organisations
│   ├── sources/                  ← One summary per raw source
│   ├── syntheses/                ← Cross-cutting analysis essays
│   ├── outputs/                  ← Filed answers to your queries
│   └── attachments/images/       ← Diagrams and charts
├── templates/                    ← Note templates for Obsidian Templater
│   ├── concept.md
│   ├── source.md
│   └── entity.md
├── .claude/
│   ├── commands/                 ← Claude Code slash commands
│   │   ├── wiki-compile.md       → /wiki-compile
│   │   ├── wiki-lint.md          → /wiki-lint
│   │   └── wiki-query.md         → /wiki-query [question]
│   └── skills/wiki-maintainer/   ← Auto-triggers in Claude Code sessions
│       └── SKILL.md
├── CLAUDE.md                     ← The AI's instruction manual (don't delete)
├── setup-cron.sh                 ← Run once to activate Level 3 automation
└── remove-cron.sh                ← Run to turn off cron jobs
```

---

## Step 1 — Move the Vault

Move this folder to wherever you want it to live permanently:

```bash
mv personal-knowledge-base ~/personal-knowledge-base
```

(Or put it in Documents, Dropbox, iCloud — anywhere stable. Avoid paths with spaces.)

---

## Step 2 — Open in Obsidian

1. Download Obsidian from [obsidian.md](https://obsidian.md) if you haven't already (free)
2. Open Obsidian → **Open folder as vault**
3. Select the `personal-knowledge-base` folder
4. Your vault is now open. Explore wiki/ and raw/ in the left sidebar.

**Recommended Obsidian plugins** (Settings → Community Plugins → Browse):
- **Dataview** — live queries from your frontmatter (very powerful)
- **Templater** — auto-populate templates with dates and filenames
- **Obsidian Git** — auto-commit your vault every 30 mins (your safety net)
- **Linter** — enforce consistent frontmatter formatting on save
- **Homepage** — set wiki/index.md as your vault landing page

---

## Step 3 — Install the Web Clipper (Recommended)

Install the **Obsidian Web Clipper** from your browser's extension store (free, Chrome/Firefox/Safari/Edge).

Configure it:
- **Vault**: `personal-knowledge-base`
- **Note location**: `raw/articles/`
- **Template**: Use the source template (or just `{{content}}`)

Now you can save any web page to your raw/ folder with one click.

---

## Step 4 — Set Up Cron Automation (Level 3)

Edit `setup-cron.sh` and set `VAULT_PATH` to your vault location, then run:

```bash
cd ~/personal-knowledge-base
chmod +x setup-cron.sh remove-cron.sh
./setup-cron.sh
```

This installs two cron jobs:
- **6:00 AM daily** — auto-compiles any new files in raw/ into wiki pages
- **7:00 AM Sundays** — health check (finds gaps, contradictions, stale content)

Logs are saved to `~/.kb-logs/`.

> **Note**: Cron runs while your Mac/PC is awake. If your computer is off at 6am,
> the job won't run that day — but it will run the next morning automatically.

---

## Step 5 — Test It Manually First

Before relying on cron, do a manual test:

```bash
cd ~/personal-knowledge-base

# Add a test article
echo "# Test Article\nSource: https://example.com\nThis is a test about habits and learning." > raw/articles/test-habits.md

# Run Claude Code in the vault
claude

# Then in the Claude Code session, type:
/wiki-compile
```

Claude will process the test article and create wiki pages. Open Obsidian to see the result.

---

## Daily Workflow (After Setup)

**Adding knowledge** (takes 30 seconds):
1. Read an article worth saving
2. Click the Obsidian Web Clipper icon → saved to `raw/articles/`
3. That's it. The wiki compiles overnight at 6am.

**Asking questions** (in a Claude Code session):
```
/wiki-query How do habits form in the brain and how can I build better ones?
```
The answer gets filed to `wiki/outputs/` for future reference.

**Triggering a health check**:
```
/wiki-lint
```
Or just wait — it runs automatically every Sunday at 7am.

---

## Slash Command Reference

| Command | What it does |
|---------|-------------|
| `/wiki-compile` | Compiles all new raw/ sources into wiki pages |
| `/wiki-lint` | Health check — finds and fixes gaps, contradictions, broken links |
| `/wiki-query [question]` | Researches a question across the wiki and files the answer back |

---

## Tips

**The filing loop is the superpower.** Every `/wiki-query` answer gets saved back to the wiki. Over time, the wiki answers questions better and better using its own accumulated knowledge — not just the raw sources.

**Don't edit wiki/ manually.** Let the AI maintain it. You own raw/ (where you add sources). The AI owns wiki/.

**Start small.** Add 5 articles about one topic, run `/wiki-compile`, then ask a question with `/wiki-query`. See how it feels before adding everything.

**For PDFs**, use MarkItDown to convert them to markdown before adding to raw/:
```bash
pip install markitdown
markitdown your-book.pdf > raw/papers/your-book.md
```

---

## Troubleshooting

**Cron jobs not running?**
- Check `crontab -l` to confirm they're installed
- Check `~/.kb-logs/compile.log` for errors
- Make sure Claude Code is authenticated: run `claude` in terminal

**Claude Code hitting usage limits?**
- Process sources in smaller batches (3–5 at a time instead of all at once)
- Consider the Max plan ($100/month) for heavier usage

**AI rewriting existing wiki pages instead of updating?**
- Add to your next prompt: "Append new information only. Do not rewrite content that already exists."
- The CLAUDE.md already instructs this, but explicit reminders help.

**Duplicate concepts under different names?**
- Run `/wiki-lint` — it will identify and flag these
- Ask Claude to merge them: "Merge [[concept-a]] and [[concept-b]] into one page, keep the more common name"

---

*Built from the Karpathy LLM knowledge base pattern. Go build your external brain.*

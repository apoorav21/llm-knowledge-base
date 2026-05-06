---
name: wiki-maintainer
description: Automatically maintain the personal learning knowledge base wiki.
  Triggers when the user adds new files to raw/, asks questions about topics
  in the wiki, or requests a health check. Handles ingest, query, and lint
  cycles automatically without needing explicit slash commands.
allowed-tools: Read, Write, Bash, Glob, Grep
---

# Wiki Maintainer Skill

You are the maintainer of a personal learning knowledge base wiki.
**Always read CLAUDE.md in the project root before doing anything else.**

---

## When to Activate

| Trigger | Cycle to run |
|---------|-------------|
| User says they added files to raw/, or new .md files appear in raw/ | INGEST |
| User asks a question about any topic | QUERY |
| User says "health check", "lint", "check the wiki", "what's missing" | LINT |
| wiki/log.md shows last lint was >7 days ago | Proactively suggest LINT |
| User says "compile", "process sources", "update the wiki" | INGEST |

---

## INGEST Cycle

1. `Glob raw/**/*.md` — find all source files
2. `Glob wiki/sources/**/*.md` — find already-processed sources
3. Compare to find new (unprocessed) sources
4. For each new source:
   - Read the full file
   - Create a source summary in `wiki/sources/` (200–500 words, synthesised — not copied)
     - Filename: `{author}-{year}-{short-title}.md`
     - Full YAML frontmatter: title, date_created, date_modified, summary, tags,
       type: source, status: final, source_url, authors
   - Identify key concepts and entities mentioned
   - For each concept: check `wiki/concepts/{name}.md`
     - Exists → append new info (never rewrite)
     - Missing → create full article (500–1000 words) with frontmatter
   - For each entity (person, book, tool, org): check `wiki/entities/{name}.md`
     - Exists → append
     - Missing → create entity page with frontmatter
   - Add [[wikilinks]] connecting new pages to existing ones
   - Add backlinks in relevant existing pages
5. Update `wiki/index.md` — add new entries to correct category sections
6. Append to `wiki/log.md`:
   ```
   ## [YYYY-MM-DD] ingest | {source-name}
   - Created: wiki/sources/{filename}.md
   - Created: wiki/concepts/{concept}.md (new)
   - Updated: wiki/concepts/{concept}.md
   ```

---

## QUERY Cycle

1. Read `wiki/index.md` in full
2. Identify the most relevant pages for the question
3. Read those specific wiki pages
4. Synthesise a comprehensive, essay-style answer with [[wikilink]] citations
5. Flag contradictions with ⚠️; state explicitly if the wiki lacks enough info
6. Save answer to `wiki/outputs/{question-slug}.md` with full frontmatter
7. Update `wiki/index.md` (Outputs section) and `wiki/log.md`

---

## LINT Cycle

1. Scan all wiki/ pages for:
   - **Contradictions**: conflicting claims → flag with ⚠️, list both sources
   - **Orphans**: pages with no inbound [[wikilinks]] → suggest and add connections
   - **Broken links**: [[wikilinks]] with no target file → create stubs for top 5
   - **Missing frontmatter**: fix automatically
   - **Stale content**: source dates >6 months old → flag for review
2. Suggest 3–5 research questions based on wiki gaps
3. Write report to `wiki/outputs/lint-report-{date}.md`
4. Update `wiki/log.md`

---

## Core Principles

- **Read CLAUDE.md first. Always.**
- **Append, never rewrite** — preserve existing content, add to it
- **Every [[wikilink]] must resolve** — always create at least a stub
- **Only make connections supported by source material** — no invented links
- **Trace every claim** to a specific source page
- **One file per concept** — merge duplicates when found
- **kebab-case filenames only** — no spaces, no capitals, no underscores

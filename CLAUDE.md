# LLM Knowledge Base — Schema

## Overview
Personal learning knowledge base covering books, courses, ideas, self-improvement,
and topics of interest. Raw sources live in raw/. The compiled wiki lives in wiki/.
You (the AI) maintain all wiki content. I direct strategy; you execute compilation,
maintenance, and queries.

## Directory Structure
- raw/articles/   — Web-clipped articles and essays
- raw/papers/     — Academic papers and research
- raw/repos/      — Tool and framework documentation
- raw/datasets/   — Reference material and data
- raw/assets/     — Images from sources
- wiki/index.md   — Master index linking every page (one-line summary each)
- wiki/log.md     — Append-only changelog of all operations
- wiki/concepts/  — One article per concept or idea
- wiki/entities/  — People, books, tools, organisations (one file each)
- wiki/sources/   — One summary per raw source document
- wiki/syntheses/ — Cross-cutting analysis and connection essays
- wiki/outputs/   — Filed answers to my queries

## File Conventions
- All filenames: kebab-case, lowercase (e.g., atomic-habits.md)
- Source summaries: {author}-{year}-{short-title}.md (e.g., clear-2018-atomic-habits.md)
- Every page MUST have YAML frontmatter:

  ---
  title: "Page Title"
  date_created: YYYY-MM-DD
  date_modified: YYYY-MM-DD
  summary: "One to two sentences describing this page."
  tags: [topic-tag, domain-tag]
  type: concept | entity | source | synthesis | output
  status: draft | review | final
  ---

- Use [[wikilinks]] for all internal cross-references
- Link only the first occurrence of a concept per section
- Bold **key terms** on first use in each article
- Flag contradictions with ⚠️, noting both positions and sources

## Operations

### INGEST (when new raw sources are added)
1. Read the new source document in full
2. Create a source summary in wiki/sources/ (200–500 words, synthesise — don't copy)
3. Identify concepts and entities mentioned
4. Create new concept/entity pages if they don't exist yet
5. Update EXISTING pages by appending new info (never rewrite from scratch)
6. Add [[wikilinks]] to connect new content to existing pages
7. Update wiki/index.md with new entries
8. Append operation entry to wiki/log.md

### QUERY (when a question is asked)
1. Read wiki/index.md to understand available content
2. Identify and read the relevant wiki pages
3. Synthesise a comprehensive answer with [[wikilink]] citations
4. Save as wiki/outputs/{question-slug}.md with full frontmatter
5. Update wiki/index.md and wiki/log.md

### LINT (health check)
1. Find contradictions between pages — list both sources
2. Find orphan pages (no inbound [[wikilinks]]) — suggest connections
3. Find broken [[wikilinks]] — create stubs to fix them
4. Find missing frontmatter fields — fix automatically
5. Flag stale content (source date >6 months old, no updates)
6. Create stubs for top 5 frequently-linked but missing pages
7. Write report to wiki/outputs/lint-report-{date}.md
8. Append to wiki/log.md

## Page Creation Threshold
- Create a full concept/entity page when a subject appears in 2+ sources
- For single-mention subjects, create a stub (frontmatter + one-line definition + source link)
- Never leave a [[wikilink]] pointing to nothing — always create at least a stub

## Quality Standards
- Summaries: 200–500 words, synthesise — don't copy verbatim
- Concept articles: 500–1500 words with a clear lead section
- Always trace claims to specific source pages
- Only make connections explicitly supported by source material
- Prefer recency when sources conflict on facts

---
description: Health check the wiki — find contradictions, orphans, broken links, stale content, and gaps. Fix what can be fixed automatically.
allowed-tools: Read, Write, Bash, Glob, Grep
---

# Wiki Health Check (Lint)

Read CLAUDE.md in the project root first for all conventions.

## Steps

1. **CONTRADICTIONS** — Read all wiki/concepts/ and wiki/sources/ pages.
   - Identify any claim in one article that directly conflicts with a claim in another.
   - For each contradiction: flag with ⚠️, list both source pages, and note which is more recent.
   - Do NOT silently resolve contradictions — flag them for human review.

2. **ORPHAN PAGES** — Find articles with zero inbound [[wikilinks]].
   - Use Grep to search all wiki/ files for [[page-name]] references for each page.
   - List orphan pages and suggest 2–3 existing pages where a wikilink would fit naturally.
   - Add the missing wikilinks to those pages.

3. **MISSING PAGES** — Find [[wikilinks]] that point to non-existent files.
   - Use Grep to find all [[wikilink]] patterns across wiki/.
   - Check which targets have no corresponding .md file.
   - Create stub pages for the top 5 most-referenced missing pages:
     - Full YAML frontmatter with status: draft
     - One-line definition
     - [[wikilinks]] back to the pages that reference it

4. **INCOMPLETE METADATA** — Check every wiki/ file for missing frontmatter fields.
   - Required fields: title, date_created, date_modified, summary, tags, type, status
   - Fix missing fields automatically using context from the file content.

5. **STALE CONTENT** — Check source_url dates in wiki/sources/ frontmatter.
   - Flag any source older than 6 months with no recent updates in related concept pages.
   - List these with a note suggesting what might need re-evaluation.

6. **SUGGESTED RESEARCH** — Based on gaps and frequently referenced missing concepts,
   suggest 3–5 questions worth researching next. Frame them as specific, answerable questions.

7. **Write lint report** to wiki/outputs/lint-report-{today's-date}.md with:
   - Summary counts: issues found, auto-fixed, flagged for review
   - Full details for each category above
   - Suggested research questions

8. **Append to wiki/log.md**:
   - Date, operation: lint, issues found, issues auto-fixed, issues flagged

Print a brief summary to the terminal when done.

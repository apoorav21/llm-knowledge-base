---
description: Compile new raw sources into the wiki — creates summaries, concept pages, entity pages, wikilinks, and updates the index
allowed-tools: Read, Write, Bash, Glob, Grep
---

# Wiki Compilation

Read CLAUDE.md in the project root first for all conventions.

## Steps

1. **Discover sources**: Use Glob to list all files in raw/**/*.md
2. **Discover processed**: Use Glob to list all files in wiki/sources/*.md
   - Extract the base names to know which sources are already compiled
3. **For each NEW (unprocessed) source**:
   a. Read the full source file
   b. Create a source summary in wiki/sources/ (200–500 words, synthesised — not copied)
      - Filename: {author}-{year}-{short-title}.md (kebab-case)
      - Include full YAML frontmatter with source_url, authors, type: source
   c. Identify all key concepts and entities mentioned
   d. For concepts: check if wiki/concepts/{concept-name}.md exists
      - If YES: append new information from this source (never rewrite existing content)
      - If NO: create a new concept article (500–1000 words) with full frontmatter
   e. For entities (people, books, tools, orgs): check if wiki/entities/{name}.md exists
      - If YES: append new mentions and context
      - If NO: create a new entity page with full frontmatter
   f. Add [[wikilinks]] throughout — linking to all related concept and entity pages
   g. Add [[wikilinks]] in existing pages back to the new source summary where relevant

4. **Regenerate wiki/index.md**:
   - Categorised sections: Concepts, Entities, Sources, Syntheses, Outputs
   - Each entry: [[page-name]] — one-line summary | source count
   - Include total article count and last-updated date in frontmatter

5. **Append to wiki/log.md**:
   - Date, operation type (ingest), sources processed, pages created, pages updated

6. **Final report**: Print how many sources were processed, concept pages created,
   entity pages created, and existing pages updated.

If there are no new sources to process, report that the wiki is up to date.

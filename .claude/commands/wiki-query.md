---
description: Research a question across the wiki and file the cited answer back as a new wiki page
allowed-tools: Read, Write, Bash, Glob, Grep
---

# Wiki Query

Read CLAUDE.md in the project root first for all conventions.

The user's question follows the /wiki-query command.

## Steps

1. **Load the index**: Read wiki/index.md in full to understand all available content.

2. **Identify relevant pages**: Based on the question and index summaries, determine which
   concept, entity, source, and synthesis pages are most relevant. Read those pages.

3. **Synthesise the answer**:
   - Write a comprehensive, essay-style answer (not bullet points)
   - Cite specific wiki pages throughout using [[wikilinks]]
   - If multiple sources agree, state the consensus
   - If sources disagree, flag with ⚠️ and present both positions
   - If the wiki doesn't have enough information to fully answer, say so explicitly
     and suggest what raw sources would help fill the gap

4. **Create the output file** at wiki/outputs/{question-slug}.md:
   - question-slug: lowercase, hyphenated version of the question (max 6 words)
   - Full YAML frontmatter including type: output, status: final
   - Include a "Question:" line at the top
   - The synthesised answer
   - A "Sources:" section at the bottom listing all [[wikilinked]] wiki pages used

5. **Update wiki/index.md**:
   - Add the new output page to the Outputs section with a one-line summary

6. **Append to wiki/log.md**:
   - Date, operation: query, question (abbreviated), output file created

The filing loop is the system's superpower — every answer enriches the wiki for future queries.

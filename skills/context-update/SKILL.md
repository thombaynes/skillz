---
name: context-update
description: Update the root AGENTS.md or a CONTEXT.md to reflect the current folder structure and important behaviour. Use when asked to refresh repository context, document folders, or keep agent-facing documentation current.
---

# Context Update

Keep the root `AGENTS.md` and `CONTEXT.md` files concise maps for future readers. Preserve each file's existing structure and only change what is stale or missing.

## Scope

- **After changes:** inspect the changed files and their surrounding structure. Update the parts of the target document affected by those changes.
- **Review or lint:** read the full target document and everything it describes, including nested `CONTEXT.md` files. Check the whole document, not just the current diff.
- **Agent tooling folders:** ignore root-level hidden folders such as `.opencode` and `.claude` when inspecting structure or updating markdown. Include them only when the user explicitly asks; never remove existing references.

## Workflow

1. Read the target file and inspect files within the selected scope.
2. Update the current structure and important behaviour. Remove stale descriptions rather than explaining what changed.
3. If a documented folder has its own `CONTEXT.md` or `AGENTS.md`, describe the folder in one line by its purpose and point readers there. Don't list what's inside it (files, subfolders, repos, modules, counts): the child file owns that list, and a copy in the parent goes stale every time the child changes.
4. Keep paths, links and descriptions accurate. Do not add implementation detail that is likely to change.

## Sibling markdown check

- Whenever a directory in scope contains `CONTEXT.md` next to another markdown file, compare the sibling against `CONTEXT.md` for duplicated content.
- If content overlaps, share a brief summary with the user and propose how to separate or merge it. Wait for their decision before editing either file.

## Writing rules

- Write for readers who do not remember the old structure or know how everything works.
- Describe what exists now, not how it used to behave.
- Highlight important behaviour and places to go for more detail.
- Sacrifice grammar for brevity: default to a short fragment or one brief sentence per entry. Add words only to prevent ambiguity; three clauses or sentences is a hard ceiling, not a target.
- Prefer short folder-table rows or CLI generated trees over long explanations.
- Avoid names and counts that change when a child folder changes (e.g. "the three repos", "`a`, `b` and `c`"); say "each repo" or point to the child file.

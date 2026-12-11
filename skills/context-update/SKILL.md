---
name: Context Update
description: Update the root AGENTS.md or a CONTEXT.md to reflect the current folder structure and important behaviour. Use when asked to refresh repository context, document folders, or keep agent-facing documentation current.
---

# Context Update

Keep the root `AGENTS.md` and `CONTEXT.md` files concise maps for future readers. Preserve each file's existing structure and only change what is stale or missing.

## Scope

- **After changes:** inspect the changed files and their surrounding structure. Update the parts of the target document affected by those changes.
- **Review or lint:** read the full target document and everything it describes, including nested `CONTEXT.md` files. Check the whole document, not just the current diff.

## Workflow

1. Read the target file and inspect files within the selected scope.
2. Update the current structure and important behaviour. Remove stale descriptions rather than explaining what changed.
3. If a documented folder contains `CONTEXT.md`, mention it and point readers there for detail.
4. Keep paths, links and descriptions accurate. Do not add implementation detail that is likely to change.

## Writing rules

- Write for readers who do not remember the old structure or know how everything works.
- Describe what exists now, not how it used to behave.
- Highlight important behaviour and places to go for more detail.
- Sacrifice grammar for brevity: use no more than three clauses or sentences per entry.
- Prefer short folder-table rows or CLI generated trees over long explanations.

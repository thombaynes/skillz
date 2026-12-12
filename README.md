# skillz

Small, portable agent skills for OpenCode and Claude Code. Install steps, versions and the skill list are in [AGENTS.md](AGENTS.md).

## Conventions the skills share

### `AGENTS.md` at the root, `CONTEXT.md` in folders

Each repository or workspace has one `AGENTS.md` at the root (`CLAUDE.md` can link to it). Folders that need explaining have their own `CONTEXT.md`. Each file is a short map of its own level: what is here, what matters, and which nested `CONTEXT.md` to read next.

- `context-update` keeps these files accurate and brief.
- `tree` keeps the Folder Structure tree in them in sync with what's on disk.
- `update-dependencies` reads them to find the repo's package manager, test and lint commands.

### Read the repo's own docs first

Skills don't hard-code tooling. They look in `AGENTS.md`, `CONTEXT.md`, the README or the PR template for commands and conventions, and use the repo's own tools.

### Change only what's in scope

Edit what is stale or what was asked for, and nothing else: no blanket upgrades, no rewriting of descriptions that are still accurate, no unrelated lockfile churn.

### The user stays in control

- Skills never commit, push or publish unless asked. `local-artifact` writes local files only.
- When something is unclear or blocked, the agent stops and asks or reports. It doesn't guess, invent sources or work around constraints.

### Brief, current, linked

Write for a reader who is new to the code. Describe how things are now, not their history. Keep it short and link to sources: release notes, advisories, nested `CONTEXT.md` files.

## Adding a skill

See [CONTRIBUTING.md](CONTRIBUTING.md). New skills should follow the conventions above.

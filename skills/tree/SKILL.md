---
name: tree
description: Refresh the Folder Structure tree in CONTEXT.md (or AGENTS.md at the workspace root) so it matches the directory contents. Use when asked to update, regenerate, or run the tree.
---

# Tree

Run `tree -F --noreport --dirsfirst --ignore-case -I "LICENSE|LICENSE.*|CLAUDE.md" -L 1` in the current directory. Only top-level entries are listed.

Update the `CONTEXT.md` in the current directory (at the workspace root, update `AGENTS.md`). It already contains tree output under the Folder Structure heading where each line has a description after a `#` character.

Update the tree output:

- Add any new files or folders that appear in the `tree` output but are missing from that file. Set their description to `TODO`, or to `TODO (git ignored)` if `git check-ignore` says the path is git ignored.
- Remove any folders or files that no longer exist in the `tree` output.
- Do not edit the text after the `#` characters.

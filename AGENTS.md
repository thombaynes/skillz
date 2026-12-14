# skillz

Shared, tool-agnostic agent skills for [OpenCode](https://opencode.ai) and [Claude Code](https://claude.com/claude-code). Each skill is a self-contained directory with a `SKILL.md`; there are no machine-specific paths or dependencies.

## Skills

| Skill | Description |
| --- | --- |
| `context-update` | Update the root `AGENTS.md` or a `CONTEXT.md` to reflect the current folder structure and important behaviour. Use when asked to refresh repository context, document folders, or keep agent-facing documentation current. |
| `local-artifact` | Build a local self-contained HTML page (report, diagram, dashboard, explainer) in `artifacts/` and open it in the browser. Nothing is published or shared. |
| `session-to-transcript` | Save a plain markdown transcript of the current Claude Code or OpenCode session (your messages and the agent's replies only) to `artifacts/` or a location you give. User-invoked in Claude Code. Needs `jq`; OpenCode support uses `opencode session export`. |
| `tree` | Refresh the Folder Structure tree in `CONTEXT.md` (or `AGENTS.md` at the workspace root) to match the directory contents. |
| `update-dependencies` | Bump a repo's dependencies within the current major and write the PR description with changelog and CVE tables. |

## Install a skill

### Installer

Clone this repository, then run:

```sh
./install.sh context-update /path/to/project
```

The installer copies the skill to `/path/to/project/.opencode/skills/context-update` and creates the Claude compatibility link at `/path/to/project/.claude/skills`. If `.claude/skills` already contains Claude-specific skills, it links just the installed skill directory instead of replacing the folder. Re-running over an existing install requires `--force`.

### Manual copy

Copying the skill into the consuming repository keeps it self-contained: contributors need no extra checkout, credentials or submodules.

```sh
mkdir -p /path/to/project/.opencode/skills
cp -R skills/context-update /path/to/project/.opencode/skills/
cd /path/to/project/.claude
ln -s ../.opencode/skills skills
```

If `.claude/skills` already exists as a directory, link the individual skill instead:

```sh
ln -s ../../.opencode/skills/context-update /path/to/project/.claude/skills/context-update
```

### Symlink a central checkout

For your own projects, symlink the skill from a central checkout so improvements are immediately available:

```sh
mkdir -p /path/to/project/.opencode/skills
ln -s ~/skillz/skills/context-update /path/to/project/.opencode/skills/context-update
```

### Tell agents to use it

Add one line to each consuming repo's root `AGENTS.md`:

```text
When creating, editing, reviewing or linting AGENTS.md or CONTEXT.md, use the context-update skill.
```

## Update

- **Copied installs:** re-run `./install.sh --force <skill> /path/to/project`, or copy the skill directory again.
- **Symlinked installs:** pull the central checkout, e.g. `git -C ~/skillz pull`.
- Review the diff before committing an updated skill in a consuming repo.

## Versions and pinning

Releases are tagged per skill as `<skill>-vX.Y.Z`, for example `context-update-v1.0.0`. The repository has no single version; pin the skill tag you consume.

Clone a specific release:

```sh
git clone --branch context-update-v1.0.0 --depth 1 git@github.com:thombaynes/skillz.git
```

Or check out a tag in an existing central checkout:

```sh
git -C ~/skillz fetch --tags
git -C ~/skillz checkout context-update-v1.0.0
```

To move to a newer release, fetch tags and check out the new tag, then update consuming copies with the installer. Consuming repos that commit a copied skill pin the version implicitly through their own git history.

## Contributing

See [CONTRIBUTING.md](CONTRIBUTING.md).

## License

[MIT](LICENSE)

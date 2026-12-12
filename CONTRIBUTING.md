# Contributing

Thanks for improving these skills. Keep them small, portable and useful in any project.

New skills should follow the conventions the existing skills share, described in [README.md](README.md#conventions-the-skills-share).

## Skill format

Each skill lives in its own directory and is self-contained:

```text
skills/<skill-id>/
├── SKILL.md
└── references/    # Optional supporting material
```

`SKILL.md` starts with YAML frontmatter and then Markdown instructions:

```markdown
---
name: skill-id
description: What the skill does and when to use it.
---

# Skill title

Instructions...
```

- Use the shared `SKILL.md` format so the same source works in OpenCode and Claude.
- Keep skills free of machine-specific paths, credentials and dependencies.
- Put optional detail in `references/` and link to it from `SKILL.md` rather than inlining everything.

## Making changes

1. Create a branch and make your change.
2. Test the skill in a fresh consuming repo with both OpenCode and Claude (see below).
3. Update the skill table in `AGENTS.md` if you add or rename a skill.
4. Open a pull request describing what changed and how you tested it.

## Test a skill locally

Install into a scratch project and confirm both tools discover it:

```sh
scratch=$(mktemp -d)
./install.sh context-update "$scratch"
ls -l "$scratch/.opencode/skills/context-update/SKILL.md"
ls -l "$scratch/.claude/skills"
```

Then run OpenCode and Claude in `$scratch` and confirm the skill is listed and invocable.

## Releases

Tag releases per skill when the change is worth pinning:

```sh
git tag context-update-v1.0.0
git push origin context-update-v1.0.0
```

Use semantic versioning after the skill name. Document pin and update steps in AGENTS.md when the release process changes.

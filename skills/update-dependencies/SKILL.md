---
name: update-dependencies
description: Bump a repo's dependencies within the current major and write the PR description with changelog and CVE tables. Use for dependency updates or security advisories.
---

# Update dependencies

## Scope

- Update only what was asked for: named libraries, or those with open CVEs. No blanket "update everything".
- Go to the latest minor.patch within the current major, even if an earlier version fixes the CVE. Confirm the target has no known advisories.
- For 0.x libraries, stay on the current minor and take the latest patch.
- Remove a dependency instead of upgrading it if nothing imports it.
- Don't loosen version constraints to make a bump fit; stop and report.
- Keep lockfile changes to the intended libraries and what they require. Revert unrelated churn.
- If the user asks for something else (a major bump, a specific version, patch only), do that and say so in the PR.

## Steps

1. Find the repo's package manager, test and lint commands in its README, CLAUDE.md or AGENTS.md.
2. List the targets with current and target versions: libraries the user named, plus any flagged by the audit tool (`npm audit`, `bundle audit`, `pip-audit`, `govulncheck`, GitHub advisories) or the ticket.
3. Apply the bumps and regenerate the lockfile.
4. Run tests and the linter. Fix trivial breakage; otherwise stop and report.
5. Re-run the audit to confirm the CVEs are gone.
6. Write the PR description.

## Changelog

For every version after the old one up to the new one, read its release notes (GitHub releases, `gh release view`, or the registry page) and write one line on what matters to this repo:

- Lead with `**Security:**` fixes and `**Breaking:**` or behaviour changes. Skip noise.
- Say when a change doesn't apply here.
- If no changelog exists, say so. Never guess.

## PR description

Follow the repo's PR template if it has one, and include:

````markdown
# Purpose
<the CVEs or ticket driving this>

# Implementation
<what was bumped or removed; anything that needed a code change>

# Changelog
### <library> <old> → <new> — [CHANGELOG](<link>)

| Version | What changed |
| --- | --- |
| [x.y.z](<release link>) | <one line> |

# CVEs
## <library>
<advisory link, e.g. GHSA> — <severity>, fixed in <version>

# Not updated
<skipped majors, blocked constraints or failing bumps, with the reason>
````

- One changelog table and one CVE section per library; write "None" where nothing applies. Omit `# Not updated` if empty.
- Versions ascending, one row each, linked to the release.
- Every CVE links to its advisory. Never invent IDs; cite the audit output if it's the only source.

Never commit or push unless asked.

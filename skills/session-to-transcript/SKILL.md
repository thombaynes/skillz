---
name: session-to-transcript
description: Save a plain markdown transcript of the current session (your messages and the agent's replies only) to artifacts/ or a location you give. Works in Claude Code and OpenCode.
disable-model-invocation: true
argument-hint: "[output file or directory]"
---

Run `transcript.sh` from this skill's directory (the folder containing this `SKILL.md`) and report the path it prints. Do not read, summarise or rewrite the transcript yourself: the script is deterministic and does all the work.

```
<skill dir>/transcript.sh --claude|--opencode [output]
```

- Pass `--claude` if you are Claude Code, `--opencode` if you are OpenCode.
- No output argument: the script writes `artifacts/transcript-<date>-<session>.md` under the current directory.
- If the user gave a location (in `$ARGUMENTS` or their message), pass it as `[output]`. A path ending in `.md` is the file; anything else is a directory.
- Quote paths that contain spaces.
- Tell the user the transcript is read from the saved session, so it may stop at the previous turn and not include this command's own turn.
- If the script fails, show its error as is.

#!/usr/bin/env bash

# Writes a simple markdown transcript of a Claude Code or OpenCode session: what the user typed and the text the
# agent replied with. Thinking, tool calls, tool results, system reminders, meta messages and subagent turns are left out.
#   transcript.sh [--claude|--opencode] [output] [session]
# --claude (default) reads a Claude Code session; session is a .jsonl file and defaults to the current session
# (CLAUDE_CODE_SESSION_ID, which Claude Code sets), else the newest in the current directory's project.
# --opencode reads an OpenCode session via `opencode session export`; session is a session ID and defaults to the
# newest session in the current project.
# output is a file (ends in .md) or a directory, default ./artifacts.
# Prints the path written.

set -euo pipefail

TOOL=claude
case "${1:-}" in
    --claude) shift ;;
    --opencode) TOOL=opencode; shift ;;
esac
OUTPUT="${1:-artifacts}"
SESSION="${2:-}"

output_file() {
    case "$OUTPUT" in
        *.md) FILE="$OUTPUT" ;;
        *) FILE="$OUTPUT/transcript-$(date +%Y-%m-%d)-$1.md" ;;
    esac
    mkdir -p "$(dirname "$FILE")"
}

if [ "$TOOL" = opencode ]; then
    if [ -z "$SESSION" ]; then
        SESSION="$(opencode session list --format json -n 1 | jq -r '.[0].id // empty')"
        if [ -z "$SESSION" ]; then
            echo "No OpenCode sessions found for this project" >&2
            exit 1
        fi
    fi
    FILE_ID="${SESSION#ses_}"
    output_file "${FILE_ID:0:8}"
    # Export holds messages of type user (text) and assistant (content blocks); only text blocks are kept.
    opencode session export "$SESSION" | jq -r --arg id "$SESSION" '
        def body: (if .type == "user" then .text
                   else [.content[]? | select(.type == "text") | .text] | join("\n\n") end)
                  // "" | gsub("^\\s+|\\s+$"; "");
        [ .messages[] | select(.type == "user" or .type == "assistant") | {type, b: body} | select(.b != "") ] as $m
        | "# Session \($id)\n",
          (range(0; $m | length) as $i | $m[$i]
            | if .type == "assistant" then
                  (if $i > 0 and $m[$i - 1].type == "assistant" then "" else "## Agent\n\n" end) + "\(.b)\n"
              else "## You\n\n\(.b)\n" end)
    ' > "$FILE"
    echo "$FILE"
    exit 0
fi

if [ -z "$SESSION" ]; then
    # Claude Code names the project folder after the working directory, with / and . turned into -
    PROJECT="$HOME/.claude/projects/$(pwd -P | sed 's/[^A-Za-z0-9]/-/g')"
    if [ -n "${CLAUDE_CODE_SESSION_ID:-}" ]; then
        SESSION="$PROJECT/$CLAUDE_CODE_SESSION_ID.jsonl"
    else
        SESSION="$(ls -t "$PROJECT"/*.jsonl 2>/dev/null | head -n 1 || true)"
    fi
    if [ -z "$SESSION" ]; then
        echo "No session files found in $PROJECT" >&2
        exit 1
    fi
fi
if [ ! -f "$SESSION" ]; then
    echo "No such session file: $SESSION" >&2
    exit 1
fi

ID="$(basename "$SESSION" .jsonl)"
output_file "${ID:0:8}"

# Text of a message: a string, or the text blocks of an array. Only blocks of type text count, so tool results and
# thinking drop out. Injected <system-reminder> blocks are removed, and anything left empty is skipped.
jq -r --arg id "$ID" '
    def text:
        .message.content
        | if type == "string" then .
          else map(select(.type == "text") | .text) | join("\n\n") end
        | gsub("<system-reminder>(.|\n)*?</system-reminder>"; "")
        | gsub("^\\s+|\\s+$"; "");

    # Shell command typed with the ! prefix; its output wrapper is dropped
    def bash: capture("^<bash-input>(?<cmd>(.|\n)*)</bash-input>$").cmd // empty;

    # Slash command typed by the user
    def slash: capture("<command-name>(?<n>[^<]*)</command-name>(.|\n)*?(<command-args>(?<a>[^<]*)</command-args>)?").n // empty;

    [ .[] | select((.type == "user" or .type == "assistant") and (.isSidechain | not) and (.isMeta | not)) ] as $turns
    | "# Session \($id)\n",
      (range(0; $turns | length) as $i | $turns[$i] as $t | ($t | text) as $body
        | if $body == "" then empty
          # Claude text split around tool calls reads as one reply: head it once
          elif $t.type == "assistant" then
              (if ([$turns[:$i][] | select(text != "")] | last | .type) == "assistant" then "" else "## Claude\n\n" end) + "\($body)\n"
          elif ($body | test("^<bash-stdout>|^<local-command-")) then empty
          elif ($body | test("^<bash-input>")) then "## You\n\n`! \($body | bash)`\n"
          elif ($body | test("^<command-name>")) then "## You\n\n`\($body | slash)`\n"
          else "## You\n\n\($body)\n" end)
' -s "$SESSION" > "$FILE"

echo "$FILE"

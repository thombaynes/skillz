#!/bin/sh
set -eu

usage() {
  cat <<'EOF'
Usage: ./install.sh [options] <skill> <project-dir>

Copy a skill into <project-dir>/.opencode/skills/<skill> and create the
Claude compatibility link at <project-dir>/.claude/skills.

Options:
  -f, --force   Overwrite an existing installed skill
  -h, --help    Show this help

Example:
  ./install.sh context-update /path/to/project
EOF
}

FORCE=0
while [ $# -gt 0 ]; do
  case "$1" in
    -f | --force)
      FORCE=1
      shift
      ;;
    -h | --help)
      usage
      exit 0
      ;;
    -*)
      echo "error: unknown option: $1" >&2
      usage >&2
      exit 2
      ;;
    *)
      break
      ;;
  esac
done

if [ $# -ne 2 ]; then
  usage >&2
  exit 2
fi

SKILL=$1
PROJECT=$2
SCRIPT_DIR=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)
SOURCE="$SCRIPT_DIR/skills/$SKILL"

if [ ! -f "$SOURCE/SKILL.md" ]; then
  echo "error: no skill '$SKILL' in $SCRIPT_DIR/skills" >&2
  exit 1
fi

if [ ! -d "$PROJECT" ]; then
  echo "error: project directory does not exist: $PROJECT" >&2
  exit 1
fi

DEST="$PROJECT/.opencode/skills/$SKILL"
if [ -e "$DEST" ] || [ -L "$DEST" ]; then
  if [ "$FORCE" -ne 1 ]; then
    echo "error: $DEST already exists (use --force to overwrite)" >&2
    exit 1
  fi
  rm -rf "$DEST"
fi

mkdir -p "$PROJECT/.opencode/skills"
cp -R "$SOURCE" "$DEST"
echo "Installed $SKILL -> $DEST"

CLAUDE_DIR="$PROJECT/.claude"
CLAUDE_SKILLS="$CLAUDE_DIR/skills"
if [ -L "$CLAUDE_SKILLS" ]; then
  echo "Claude link already exists: $CLAUDE_SKILLS -> $(readlink "$CLAUDE_SKILLS")"
elif [ -d "$CLAUDE_SKILLS" ]; then
  ln -sfn "../../.opencode/skills/$SKILL" "$CLAUDE_SKILLS/$SKILL"
  echo "Linked $CLAUDE_SKILLS/$SKILL -> ../../.opencode/skills/$SKILL"
elif [ -e "$CLAUDE_SKILLS" ]; then
  echo "error: $CLAUDE_SKILLS exists and is not a directory; link it manually" >&2
  exit 1
else
  mkdir -p "$CLAUDE_DIR"
  ln -s ../.opencode/skills "$CLAUDE_SKILLS"
  echo "Linked $CLAUDE_SKILLS -> ../.opencode/skills"
fi

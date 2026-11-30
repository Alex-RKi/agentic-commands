#!/usr/bin/env bash
set -euo pipefail

REPO_OWNER="Alex-RKi"
REPO_NAME="agentic-commands"
REPO_BRANCH="main"

TOOLS=""
SELECTED_COMMANDS=()
TEMP_DIR=""

cleanup() {
  if [[ -n "$TEMP_DIR" && -d "$TEMP_DIR" ]]; then
    rm -rf "$TEMP_DIR"
  fi
}
trap cleanup EXIT

usage() {
  cat <<'EOF'
agentic-commands installer

Usage:
  install.sh [--tools <list>] [<command> ...]

Installs commands into the current directory. Agent Skills
(.agents/skills/<name>/SKILL.md) are always installed; --tools only adds
native slash commands or workflows on top.

Arguments:
  --tools <list>   Comma-separated tools to generate native commands for:
                   opencode, kilo, claude, cursor, roo, windsurf, cline
                   (Codex needs no flag - it reads the skills directly)
  <command> ...    Command name to install, e.g. bootstrap.
                   With none, all commands in commands/ are installed.
  -h, --help       Show this help and exit.

Examples:
  install.sh
  install.sh --tools opencode,kilo bootstrap
  curl -fsSL https://raw.githubusercontent.com/Alex-RKi/agentic-commands/main/install.sh | bash -s -- --tools opencode bootstrap
EOF
}

# Parse arguments
while [[ $# -gt 0 ]]; do
  case "$1" in
    -h|--help)
      usage
      exit 0
      ;;
    --tools)
      if [[ $# -lt 2 ]]; then
        echo "❌ --tools requires a comma-separated list of tools" >&2
        exit 1
      fi
      TOOLS="$2"
      shift 2
      ;;
    --tools=*)
      TOOLS="${1#*=}"
      shift
      ;;
    *)
      SELECTED_COMMANDS+=("$1")
      shift
      ;;
  esac
done

# Determine if running locally or via curl | bash
SCRIPT_PATH="${BASH_SOURCE[0]:-}"
if [[ -n "$SCRIPT_PATH" && -f "$SCRIPT_PATH" ]]; then
  SCRIPT_DIR="$(cd "$(dirname "$SCRIPT_PATH")" && pwd)"
else
  SCRIPT_DIR=""
fi

if [[ -n "$SCRIPT_DIR" && -d "$SCRIPT_DIR/commands" ]]; then
  COMMANDS_DIR="$SCRIPT_DIR/commands"
else
  # Remote execution: fetch repo archive into a temp folder
  TEMP_DIR="$(mktemp -d)"
  ARCHIVE_URL="https://github.com/${REPO_OWNER}/${REPO_NAME}/archive/refs/heads/${REPO_BRANCH}.tar.gz"
  
  echo "⬇️  Fetching commands from ${REPO_OWNER}/${REPO_NAME} (${REPO_BRANCH})..."
  curl -fsSL "$ARCHIVE_URL" | tar -xz -C "$TEMP_DIR"
  COMMANDS_DIR="$TEMP_DIR/${REPO_NAME}-${REPO_BRANCH}/commands"
fi

install_command() {
  local file="$1"
  local name
  name="$(basename "$file" .md)"

  # 1. Default: Always install via open Agent Skills standard
  mkdir -p ".agents/skills/$name"
  cp "$file" ".agents/skills/$name/SKILL.md"
  local installed="skills"

  # 2. Optional: Install tool-specific slash commands if --tools is passed
  if [[ -n "$TOOLS" ]]; then
    IFS=',' read -ra TOOL_LIST <<< "$TOOLS"
    for tool in "${TOOL_LIST[@]}"; do
      # Trim whitespace so "--tools opencode, kilo" works as expected
      tool="${tool#"${tool%%[![:space:]]*}"}"
      tool="${tool%"${tool##*[![:space:]]}"}"
      [[ -z "$tool" ]] && continue
      case "$tool" in
        opencode)
          mkdir -p .opencode/commands
          cp "$file" ".opencode/commands/$name.md"
          installed+=", opencode"
          ;;
        kilo)
          mkdir -p .kilo/commands
          cp "$file" ".kilo/commands/$name.md"
          installed+=", kilo"
          ;;
        claude)
          mkdir -p .claude/commands
          cp "$file" ".claude/commands/$name.md"
          installed+=", claude"
          ;;
        cursor)
          mkdir -p .cursor/commands
          cp "$file" ".cursor/commands/$name.md"
          installed+=", cursor"
          ;;
        roo)
          mkdir -p .roo/commands
          cp "$file" ".roo/commands/$name.md"
          installed+=", roo"
          ;;
        windsurf)
          mkdir -p .windsurf/workflows
          cp "$file" ".windsurf/workflows/$name.md"
          installed+=", windsurf"
          ;;
        cline)
          mkdir -p .clinerules/workflows
          cp "$file" ".clinerules/workflows/$name.md"
          installed+=", cline"
          ;;
        *)
          echo "⚠️  Unknown tool skipped: $tool" >&2
          ;;
      esac
    done
  fi

  echo "✅ Installed '$name' [$installed]"
}

if [[ ${#SELECTED_COMMANDS[@]} -gt 0 ]]; then
  for cmd in "${SELECTED_COMMANDS[@]}"; do
    target="$COMMANDS_DIR/$cmd.md"
    if [[ -f "$target" ]]; then
      install_command "$target"
    else
      echo "❌ Command not found: $cmd" >&2
      exit 1
    fi
  done
else
  for file in "$COMMANDS_DIR"/*.md; do
    [[ -e "$file" ]] || { echo "❌ No .md files found in commands/"; exit 1; }
    install_command "$file"
  done
fi

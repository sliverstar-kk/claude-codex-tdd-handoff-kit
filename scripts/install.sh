#!/usr/bin/env bash
set -euo pipefail

if [ "${1:-}" = "" ]; then
  echo "Usage: $0 /path/to/repo [--with-superpowers]"
  exit 1
fi

TARGET="$1"
WITH_SUPERPOWERS="${2:-}"
KIT_ROOT="$(cd "$(dirname "$0")/.." && pwd)"

if [ ! -d "$TARGET" ]; then
  echo "Target repository does not exist: $TARGET"
  exit 1
fi

mkdir -p "$TARGET/docs"

copy_file() {
  local src="$1"
  local dest="$2"
  mkdir -p "$(dirname "$dest")"
  cp "$src" "$dest"
}

copy_file "$KIT_ROOT/templates/AGENTS.md" "$TARGET/AGENTS.md"
copy_file "$KIT_ROOT/templates/CLAUDE.md" "$TARGET/CLAUDE.md"
copy_file "$KIT_ROOT/templates/docs/ai-collaboration-playbook.md" "$TARGET/docs/ai-collaboration-playbook.md"
copy_file "$KIT_ROOT/templates/docs/prompts/claude-design-handoff-prompt.md" "$TARGET/docs/prompts/claude-design-handoff-prompt.md"
copy_file "$KIT_ROOT/templates/docs/prompts/codex-implementation-handoff-prompt.md" "$TARGET/docs/prompts/codex-implementation-handoff-prompt.md"
copy_file "$KIT_ROOT/templates/docs/superpowers/README.md" "$TARGET/docs/superpowers/README.md"
copy_file "$KIT_ROOT/templates/docs/superpowers/specs/README.md" "$TARGET/docs/superpowers/specs/README.md"
copy_file "$KIT_ROOT/templates/docs/superpowers/plans/README.md" "$TARGET/docs/superpowers/plans/README.md"
copy_file "$KIT_ROOT/templates/scripts/start_claude_design.sh" "$TARGET/scripts/start_claude_design.sh"
copy_file "$KIT_ROOT/templates/scripts/start_codex_impl.sh" "$TARGET/scripts/start_codex_impl.sh"

chmod +x "$TARGET/scripts/start_claude_design.sh" "$TARGET/scripts/start_codex_impl.sh"

if [ -f "$TARGET/.gitignore" ]; then
  if ! grep -qxF ".worktrees/" "$TARGET/.gitignore"; then
    printf "\n.worktrees/\n" >> "$TARGET/.gitignore"
  fi
else
  printf ".worktrees/\n" > "$TARGET/.gitignore"
fi

if [ "$WITH_SUPERPOWERS" = "--with-superpowers" ]; then
  echo "Optional Superpowers wiring requested."
  echo "Install with:"
  echo "  Claude: claude plugin install superpowers@claude-plugins-official"
  echo "  Codex: clone obra/superpowers to ~/.codex/superpowers and symlink ~/.agents/skills/superpowers"
fi

echo "Installed collaboration kit into $TARGET"

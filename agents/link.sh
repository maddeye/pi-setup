#!/usr/bin/env bash
# Symlink the shared agent definitions into Claude Code and Codex. Safe to rerun.
set -eu
src="$(cd "$(dirname "$0")" && pwd)"
mkdir -p "$HOME/.claude/agents" "$HOME/.codex/agents"
for f in "$src"/*.md; do ln -sfn "$f" "$HOME/.claude/agents/$(basename "$f")"; done
for f in "$src"/*.toml; do ln -sfn "$f" "$HOME/.codex/agents/$(basename "$f")"; done
echo "linked: $(ls "$src" | grep -v link.sh | tr '\n' ' ')"

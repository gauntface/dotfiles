#!/bin/bash
set -euo pipefail

# ~/.claude also holds credentials, history and sessions, so link the tracked
# entries individually rather than the directory itself.
function linkClaudeFiles() {
  local claude_dir="${HOME}/.claude"

  linkDotfile "${DATA_DIR}/claude/CLAUDE.md" "${claude_dir}/CLAUDE.md"
  linkDotfile "${DATA_DIR}/claude/settings.json" "${claude_dir}/settings.json"
  linkDotfile "${DATA_DIR}/claude/skills" "${claude_dir}/skills"
  linkDotfile "${DATA_DIR}/claude/bin" "${claude_dir}/bin"
}

function setupClaude() {
  logTitle "🤖  Setting up Claude..."

  linkClaudeFiles

  if command -v claude >/dev/null 2>&1; then
    claude plugin marketplace add cursor/plugins
    claude plugin install pstack@cursor-plugins
  fi

  logDone
}

#!/bin/bash
set -euo pipefail

# ~/.claude also holds credentials, history and sessions, so link the tracked
# entries individually rather than the directory itself.
function linkClaudeEntry() {
  local src="$1"
  local dest="$2"

  if [[ -L "${dest}" ]]; then
    rm "${dest}"
  elif [[ -e "${dest}" ]]; then
    if diff -rq "${src}" "${dest}" >/dev/null 2>&1; then
      rm -rf "${dest}"
    else
      mv "${dest}" "${dest}.bak"
      logWarning "\t📦  ${dest} was not a link and differs from the dotfiles. Moved it to ${dest}.bak. Compare it with: diff -r '${dest}.bak' '${src}'"
    fi
  fi

  ln -s "${src}" "${dest}"
}

function setupClaude() {
  logTitle "🤖  Setting up Claude..."

  local claude_dir="${HOME}/.claude"

  mkdir -p "${claude_dir}"

  linkClaudeEntry "${DATA_DIR}/claude/CLAUDE.md" "${claude_dir}/CLAUDE.md"
  linkClaudeEntry "${DATA_DIR}/claude/settings.json" "${claude_dir}/settings.json"
  linkClaudeEntry "${DATA_DIR}/claude/skills" "${claude_dir}/skills"
  linkClaudeEntry "${DATA_DIR}/claude/bin" "${claude_dir}/bin"

  if command -v claude >/dev/null 2>&1; then
    claude plugin marketplace add cursor/plugins
    claude plugin install pstack@cursor-plugins
  fi

  logDone
}

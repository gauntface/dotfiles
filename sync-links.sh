#!/bin/bash
set -euo pipefail

DOTFILES_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
DATA_DIR="${DOTFILES_DIR}/data"
DOTFILES_LINK_CONFLICT="warn"

source "${DOTFILES_DIR}/libs/links.sh"
source "${DOTFILES_DIR}/steps/setup-claude.sh"
source "${DOTFILES_DIR}/steps/setup-bazel.sh"

linkClaudeFiles
linkBazelFiles

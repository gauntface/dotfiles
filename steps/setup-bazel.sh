#!/bin/bash
set -euo pipefail

function linkBazelFiles() {
  linkDotfile "${DATA_DIR}/bazel/bazelrc" "${HOME}/.bazelrc"
}

function setupBazelRC() {
  logTitle "🖥️  Setting up .bazelrc..."
  linkBazelFiles
  logDone
}

function setupBazel() {
  setupBazelRC
}

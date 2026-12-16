#!/usr/bin/env bash
set -euo pipefail

claude_dir="${HOME}/.claude"
data_dir="$(dirname "$(readlink -f "${claude_dir}/bin")")"

for name in settings.json CLAUDE.md; do
  dest="${claude_dir}/${name}"
  src="${data_dir}/${name}"

  [[ -L "${dest}" ]] && continue

  if [[ -f "${dest}" ]] && ! cmp -s "${dest}" "${src}"; then
    cp "${dest}" "${src}"
    echo "Claude Code replaced the ${dest} symlink with a changed file. The change is now in ${src}: review it with git diff in the dotfiles repo."
  fi

  rm -f "${dest}"
  ln -s "${src}" "${dest}"
done

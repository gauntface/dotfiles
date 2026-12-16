#!/bin/bash
set -euo pipefail

DOTFILES_LINK_CONFLICT="${DOTFILES_LINK_CONFLICT:-backup}"

function linkDotfile() {
  local src="$1"
  local dest="$2"

  if [[ -L "${dest}" && "$(readlink "${dest}")" == "${src}" ]]; then
    return
  fi

  if [[ -L "${dest}" ]]; then
    rm "${dest}"
  elif [[ -e "${dest}" ]]; then
    if diff -rq "${src}" "${dest}" >/dev/null 2>&1; then
      rm -rf "${dest}"
    elif [[ "${DOTFILES_LINK_CONFLICT}" == "warn" ]]; then
      printf '⚠️  dotfiles: %s is not a link and differs from %s. Compare them with: diff -r %q %q\n' \
        "${dest}" "${src}" "${dest}" "${src}" >&2
      return
    else
      mv "${dest}" "${dest}.bak"
      logWarning "\t📦  ${dest} was not a link and differs from the dotfiles. Moved it to ${dest}.bak. Compare it with: diff -r '${dest}.bak' '${src}'"
    fi
  fi

  mkdir -p "$(dirname "${dest}")"
  ln -s "${src}" "${dest}"
}

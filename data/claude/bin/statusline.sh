#!/usr/bin/env bash
input=$(cat)

read -r used size compact_pct < <(echo "$input" | jq -r '
  .context_window as $c
  | ($c.current_usage // {}) as $u
  | [
      (($u.input_tokens // 0) + ($u.cache_creation_input_tokens // 0) + ($u.cache_read_input_tokens // 0)),
      ($c.context_window_size // 0),
      ($c.used_percentage // "")
    ]
  | map(tostring) | join(" ")')

[ "${size:-0}" -gt 0 ] || exit 0

fmt() {
  local n=$1
  if [ "$n" -ge 1000000 ]; then
    awk -v n="$n" 'BEGIN { printf "%.1fM", n / 1000000 }'
  elif [ "$n" -ge 1000 ]; then
    awk -v n="$n" 'BEGIN { printf "%.1fk", n / 1000 }'
  else
    printf '%s' "$n"
  fi
}

window_pct=$(awk -v u="$used" -v s="$size" 'BEGIN { printf "%.0f", u * 100 / s }')

compact_at=""
if [ "$used" -gt 0 ] && [ -n "$compact_pct" ]; then
  compact_at=$(awk -v u="$used" -v s="$size" -v p="$compact_pct" \
    'BEGIN { if (p > 0) printf "%.0f", u * 100 / p * 100 / s }')
fi

if [ -n "$compact_at" ] && [ "$compact_at" -gt 0 ]; then
  progress=$(awk -v w="$window_pct" -v c="$compact_at" 'BEGIN { printf "%.0f", w * 100 / c }')
else
  progress=$window_pct
fi
if [ "$progress" -ge 80 ]; then colour=31; elif [ "$progress" -ge 50 ]; then colour=33; else colour=32; fi

line="Context: $(fmt "$used") / $(fmt "$size") tokens (${window_pct}%)"
[ -n "$compact_at" ] && [ "$compact_at" -lt 100 ] && line="$line [Compact @ ${compact_at}%]"

printf '\033[%sm %s\033[0m' "$colour" "$line"

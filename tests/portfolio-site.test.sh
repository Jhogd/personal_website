#!/usr/bin/env bash
set -euo pipefail

file="index.html"

[ -f "$file" ]

grep_tool="grep"
if command -v rg >/dev/null 2>&1; then
  grep_tool="rg"
fi

search() {
  local pattern="$1"
  if [ "$grep_tool" = "rg" ]; then
    rg -q "$pattern" "$file"
  else
    grep -Eq "$pattern" "$file"
  fi
}

count_matches() {
  local pattern="$1"
  if [ "$grep_tool" = "rg" ]; then
    rg -c "$pattern" "$file"
  else
    grep -Ec "$pattern" "$file"
  fi
}

search "Jake Ogden"
search "Software Engineer"
search "Projects"
search "Technical Skills"
search "Experience"
search "href=\"JakeOgden.pdf\""

project_count=$(count_matches "class=\"project-card\"")
[ "$project_count" -ge 4 ]

echo "Portfolio smoke checks passed."

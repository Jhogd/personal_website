#!/usr/bin/env bash
set -euo pipefail

file="index.html"

[ -f "$file" ]

rg -q "Jake Ogden" "$file"
rg -q "Software Engineer" "$file"
rg -q "Projects" "$file"
rg -q "Technical Skills" "$file"
rg -q "Experience" "$file"
rg -q "href=\"JakeOgden.pdf\"" "$file"

project_count=$(rg -c "class=\"project-card\"" "$file")
[ "$project_count" -ge 4 ]

echo "Portfolio smoke checks passed."

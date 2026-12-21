#!/usr/bin/env bash
# Writes APP_ENVIRONMENT, API_URL and API_KEY from the environment into an xcconfig file.
# Usage: environment.sh path/to/Config.xcconfig
# Only keys already in the file are written; a key not set in the environment keeps its file value.
set -euo pipefail

file="${1:?usage: environment.sh path/to/Config.xcconfig}"
tmp="$(mktemp)"

awk -v keys="APP_ENVIRONMENT API_URL API_KEY" '
BEGIN { n = split(keys, k, " "); for (i = 1; i <= n; i++) wanted[k[i]] = 1 }
{
  name = $0; sub(/[ \t]*=.*/, "", name); gsub(/^[ \t]+/, "", name)
  if ((name in wanted) && (name in ENVIRON)) {
    value = ENVIRON[name]
    gsub("//", "/$()/", value)  # keep "//" in URLs from starting an xcconfig comment
    print name " = " value
    next
  }
  print
}
' "$file" > "$tmp"
mv "$tmp" "$file"

# Print names only: values such as API_KEY are secrets and must not reach the build log.
for name in APP_ENVIRONMENT API_URL API_KEY; do
  if [ -n "${!name+x}" ]; then echo "$name set from environment"; else echo "$name not set, file value kept"; fi
done

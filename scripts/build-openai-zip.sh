#!/bin/sh
# Usage: scripts/build-openai-zip.sh (packs the last commit into dist/taxgentic-openai.zip)
set -eu

cd "$(dirname "$0")/.."
set -- plugin.json mcp.json skills assets

changes=$(git status --porcelain --untracked-files=all -- "$@")
if [ -n "$changes" ]; then
  printf 'No ZIP built. Commit or remove these changes first:\n%s\n' "$changes" >&2
  exit 1
fi

mkdir -p dist
git archive --format=zip --output=dist/taxgentic-openai.zip HEAD -- "$@"
echo "Built dist/taxgentic-openai.zip"

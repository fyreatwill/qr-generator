#!/bin/bash
# Publish your edits to the live site at https://fyreatwill.github.io/qr-generator/
#
# Usage:  ./publish.sh ["optional message describing the change"]
#
# Edit index.html in this folder, then run this script. It commits and pushes;
# GitHub Pages rebuilds automatically (~1 minute) and your phone gets the update.

set -e
cd "$(dirname "$0")"

MSG="${1:-Update QR generator}"

if git diff --quiet && git diff --cached --quiet; then
  echo "No changes to publish — index.html is already up to date."
  exit 0
fi

git add -A
git commit -m "$MSG"
git push

echo ""
echo "✅ Pushed. The site will update in about a minute:"
echo "   https://fyreatwill.github.io/qr-generator/"

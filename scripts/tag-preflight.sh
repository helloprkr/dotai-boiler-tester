#!/usr/bin/env bash
set -euo pipefail
STATE=".taskmaster/state.json"
if [[ -f "$STATE" ]]; then
  TAG=$(node -e "console.log(require('./$STATE').currentTag||'master')")
  if [[ "$TAG" == "master" ]]; then
    echo "❌ Current Task Master tag is 'master'. Switch to a feature tag."
    exit 1
  fi
else
  echo "ℹ️ No Task Master state found; continue."
fi
echo "✅ Tag preflight ok."

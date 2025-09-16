#!/usr/bin/env bash
set -euo pipefail
TAG="${1:?usage: parse-prd-tag <tag> <prd-path>}"
PRD="${2:?usage: parse-prd-tag <tag> <prd-path>}"
npx -y task-master-ai add-tag "$TAG" --description="$TAG context" || true
npx -y task-master-ai use-tag "$TAG"
npx -y task-master-ai parse-prd "$PRD"
npx -y task-master-ai analyze-complexity --research
npx -y task-master-ai expand --all --research

#!/bin/bash
set -euo pipefail

ROOT="${1:-.}"
OUTPUT="${2:-.ai/status/project-structure.md}"
MAX_DEPTH="${3:-4}"

EXCLUDE_DIRS=".git,node_modules,.next,.turbo,dist,build,.cache,tmp,coverage,.idea,.vscode,.venv,__pycache__"
EXCLUDE_FILES=".DS_Store"

mkdir -p "$(dirname "$OUTPUT")"

python3 - "$ROOT" "$OUTPUT" "$EXCLUDE_DIRS" "$EXCLUDE_FILES" "$MAX_DEPTH" <<'PY'
import datetime
import os
import sys

root = os.path.abspath(sys.argv[1])
output = sys.argv[2]
exclude_dirs = set(filter(None, sys.argv[3].split(',')))
exclude_files = set(filter(None, sys.argv[4].split(',')))
try:
    max_depth = int(sys.argv[5])
except ValueError:
    print("Max depth must be an integer", file=sys.stderr)
    sys.exit(1)

lines = ["."]

def rel_path(path):
    return os.path.relpath(path, root)


def should_skip_dir(rel_path):
    parts = [p for p in rel_path.split(os.sep) if p not in ('.', '')]
    return any(part in exclude_dirs for part in parts)


def should_skip_file(name):
    return name in exclude_files


def emit_directory(dir_path, prefix="", depth=0):
    try:
        entries = sorted(os.listdir(dir_path))
    except FileNotFoundError:
        return

    children = []
    for name in entries:
        full = os.path.join(dir_path, name)
        rel = rel_path(full)
        if os.path.isdir(full):
            if should_skip_dir(rel):
                continue
            children.append((name + "/", full, True))
        else:
            if should_skip_dir(rel) or should_skip_file(name):
                continue
            children.append((name, full, False))

    total = len(children)
    for idx, (name, full, is_dir) in enumerate(children):
        connector = "`-- " if idx == total - 1 else "|-- "
        lines.append(f"{prefix}{connector}{name}")
        if is_dir and depth + 1 < max_depth:
            next_prefix = f"{prefix}    " if idx == total - 1 else f"{prefix}|   "
            emit_directory(full, next_prefix, depth + 1)

emit_directory(root, "", 0)

timestamp = datetime.datetime.utcnow().strftime("%Y-%m-%d %H:%M:%S UTC")
header = [
    "# Project Structure Snapshot",
    "",
    f"- **Generated At**: {timestamp}",
    f"- **Root**: {os.path.relpath(root, os.getcwd()) or '.'}",
    f"- **Max Depth**: {max_depth}",
    "",
    "```",
]
footer = ["```", ""]
content = "\n".join(header + lines + footer)

with open(output, "w", encoding="utf-8") as fh:
    fh.write(content)
PY

echo "Wrote project structure snapshot to ${OUTPUT}"

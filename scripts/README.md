# Repository Scripts

Utility helpers that keep the `.ai` workflow fast and accurate.

## Timestamp Management (`timestamp.sh`)

The timestamp script manages daily session logs and ensures consistent UTC stamps.

### Usage
```bash
# Start a new session file (creates .ai/status/YYYY-MM-DD.md)
./scripts/timestamp.sh start

# End the current session (writes .ai/status/YYYY-MM-DD-EOD.md)
./scripts/timestamp.sh end

# Refresh the "Last Updated" field of an existing status file
./scripts/timestamp.sh update .ai/status/YYYY-MM-DD.md
```

### Features
- Automatically creates session files with timestamp scaffolding.
- Calculates session duration between start and end commands.
- Updates "Last Updated" lines in any doc that follows the template.
- Keeps all timestamps in `YYYY-MM-DD HH:MM:SS UTC`.

## Project Structure Snapshots (`tree.sh`)

Generates a lightweight directory tree so reviews can see the current layout without running `tree`.

### Usage
```bash
# Write the default snapshot to .ai/status/project-structure.md
./scripts/tree.sh

# Custom root, output file, and depth
./scripts/tree.sh src reports/structure.md 3
```

### Features
- Skips common noise directories (`node_modules`, `.git`, build outputs).
- Supports configurable depth to avoid noisy dumps.
- Stamps each snapshot with the generation time for auditing.

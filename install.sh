#!/usr/bin/env bash
# ============================================================
# install.sh — Install Research Project Toolkit skills
# ============================================================
set -euo pipefail

SKILLS_DIR="${HOME}/.claude/skills"
SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
SOURCE_DIR="${SCRIPT_DIR}/skills"

echo "Installing Research Project Toolkit skills..."
echo ""

# Ensure skills directory exists
mkdir -p "${SKILLS_DIR}"

# Copy each skill
for skill_dir in "${SOURCE_DIR}"/*/; do
    skill_name=$(basename "$skill_dir")
    echo "  Installing: ${skill_name}"
    cp -r "$skill_dir" "${SKILLS_DIR}/${skill_name}"
done

echo ""
echo "Done! Installed skills:"
echo "  /init-research-project  — Scaffold a new project"
echo "  /generate-companions    — Create machine-readable file companions"
echo "  /check-project          — Audit project completeness"
echo "  /process-reviews        — Handle a round of R&R"
echo "  /assemble-release       — Build public replication package"
echo ""
echo "Try it: open Claude Code and type /init-research-project my-project"

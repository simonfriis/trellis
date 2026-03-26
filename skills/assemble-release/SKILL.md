---
name: assemble-release
description: Assemble a public replication package from the private research project repo. Copies manuscript/ into _release/, runs safety checks for PII, and reports what's included and excluded. Invoke when the user wants to publish, release, or share their replication package.
allowed-tools: Read, Write, Bash, Glob, Grep
---

# Assemble Public Replication Package

Build a clean public release from the private project repo.

## Step 1: Pre-flight Checks

Run these checks before assembling:

### PII Scan
Grep `manuscript/data/` recursively for patterns that suggest PII:
- Email patterns: `[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}`
- SSN-like patterns: `\d{3}-\d{2}-\d{4}`
- Phone patterns: `\d{3}[-.)]\d{3}[-.)]\d{4}`
- Common PII column names: `name`, `email`, `address`, `phone`, `ssn`, `ip_address`, `worker_id`, `mturk`

Report any findings. If PII is detected, STOP and ask the user to review before proceeding.

### Required Files
Check that these exist and are not just templates:
- `manuscript/paper.qmd`
- `manuscript/README.md`
- `manuscript/data/DATA_SOURCES.md`
- `manuscript/renv.lock`
- `manuscript/_quarto.yml`

Report any missing files.

### Data Sources Documentation
Check that `manuscript/data/DATA_SOURCES.md` has been filled in (not just placeholders).

## Step 2: Show Plan

```
ASSEMBLING RELEASE PACKAGE
══════════════════════════

WILL INCLUDE:
  manuscript/             → All contents (paper, code, data, output)
  LICENSE                 → If present at project root

WILL EXCLUDE:
  CLAUDE.md               → AI agent configuration
  AGENTS.md               → AI agent configuration
  .claude/                → AI agent infrastructure
  docs/                   → Project wiki (private)
  materials/              → Raw artifacts (private)
  config/                 → Environment paths (private)
  templates/              → Internal templates
  scripts/                → Project management scripts
  .git/                   → Git history

DESTINATION: _release/
```

Ask: "Proceed with assembly?"

## Step 3: Assemble

```bash
rm -rf _release
mkdir -p _release

# Copy manuscript contents
cp -r manuscript/ _release/

# Remove renv library (will be restored from lockfile)
rm -rf _release/renv/library _release/renv/staging _release/renv/cellar _release/renv/sandbox

# Remove Quarto build artifacts
rm -rf _release/_book _release/_freeze _release/*_files

# Remove any CLAUDE.md from manuscript directory
rm -f _release/CLAUDE.md

# Copy LICENSE if present
[ -f LICENSE ] && cp LICENSE _release/

# Remove .gitkeep files
find _release -name ".gitkeep" -delete
```

## Step 4: Verify

List the contents of `_release/` and show the file count and total size.

Run the PII scan again on `_release/` as a final check.

## Step 5: Report

```
RELEASE PACKAGE READY
═════════════════════

Location: _release/
Files: [N]
Size: [X MB]

To test rendering:
  cd _release
  Rscript -e 'renv::restore()'
  quarto render paper.qmd

To publish:
  1. Create a new public GitHub repo
  2. cd _release && git init && git add . && git commit -m "Replication package"
  3. git remote add origin [URL] && git push -u origin main

  Or deposit on Zenodo:
  1. Zip the _release/ directory
  2. Upload to https://zenodo.org/deposit/new

Don't forget to tag this commit in your private repo:
  git tag -a "release/YYYY-MM-DD" -m "Public replication package"
```

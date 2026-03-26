---
name: check-project
description: Audit a research project for completeness — missing companions, stale derived files, empty documentation, unfilled placeholders, and structural issues. Invoke when the user wants to check project health or asks about what's missing.
allowed-tools: Read, Bash, Glob, Grep
---

# Check Research Project

Audit the current project for completeness and health.

## Checks to Run

### 1. Structure Check
Verify the expected directories exist: `docs/`, `materials/`, `manuscript/`, `config/`, `.claude/`.
Report any missing top-level directories.

### 2. Missing Companions
Scan `materials/` recursively for files with extensions: `.qsf`, `.pdf`, `.docx`, `.doc`, `.xlsx`, `.xls`, `.eml`, `.msg`, `.png`, `.jpg`, `.pptx`

For each, check if `FILENAME.EXT.md` exists. Report missing companions.

### 3. Stale Companions
For each companion that exists, check if the source file has been modified more recently.
Report stale companions (source newer than companion).

### 4. Empty Documentation
Check these files for placeholder text (common patterns: `[TODO`, `[PAPER TITLE]`, `[PROJECT`, `[YOUR`, `[AUTHOR`, `[DATE]`, `[URL]`):
- `CLAUDE.md`
- `docs/overview.md`
- `docs/design/research-questions.md`
- `docs/design/hypotheses.md`
- `.claude/north-star.md`
- `manuscript/paper.qmd`
- `manuscript/README.md`
- `manuscript/data/DATA_SOURCES.md`

Report files that are still unfilled templates.

### 5. Data Configuration
Check if `config/data_paths.R` exists (the actual file, not the .example).
If not, remind the user to create it from the template.

### 6. Renv Lock
Check if `manuscript/renv.lock` exists. If not, remind to initialize renv.

### 7. Git Status
Check if the directory is a git repo. Check for uncommitted changes.
Check if CLAUDE.md is tracked.

## Report Format

```
╔══════════════════════════════════════╗
║    Research Project Health Check     ║
╚══════════════════════════════════════╝

Structure:          ✓ All directories present
Companions:         ⚠ 3 missing, 1 stale
Documentation:      ⚠ 5 files still have placeholders
Data config:        ✗ config/data_paths.R not created
Renv:               ✗ manuscript/renv.lock not found
Git:                ✓ Clean working tree

── Details ──────────────────────────

MISSING COMPANIONS (run the generate-companions skill):
  materials/instruments/main-survey.qsf
  materials/ethics/irb-approval.pdf
  materials/ethics/consent-form.pdf

STALE COMPANIONS (source updated since companion was generated):
  materials/submissions/round-1/reviewer-1.pdf.md

UNFILLED DOCUMENTATION:
  docs/overview.md — still has [PROJECT] placeholders
  docs/design/research-questions.md — still has template text
  .claude/north-star.md — still has template text
  manuscript/paper.qmd — still has [PAPER TITLE] placeholder
  manuscript/data/DATA_SOURCES.md — still has template text

NEXT STEPS:
  1. Run the generate-companions skill to create missing companions
  2. Edit docs/overview.md with your project description
  3. Copy config/data_paths.R.example → config/data_paths.R
  4. Run renv::init() in manuscript/
```

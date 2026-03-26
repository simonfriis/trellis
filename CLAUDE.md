# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## What This Is

A Claude Code plugin for quantitative social scientists. Five skills (invoked as `/trellis:<name>` slash commands) that scaffold, document, audit, revise, and publish research projects. This is a toolkit distribution, not a research project itself — there is no build system, compiled code, or test suite.

## Installation

```bash
# As a plugin (recommended)
claude plugin install trellis

# As standalone skills (fallback — no namespacing or versioning)
bash install.sh
```

## Repository Structure

- `.claude-plugin/plugin.json` — Plugin manifest (name, version, metadata).
- `skills/` — Five Claude Code skills, each defined as `SKILL.md` (YAML frontmatter + Markdown prompt):
  - `init-research-project/` — Scaffolds a new project (auto, interactive, or dataset mode). Includes `templates/gitignore`.
  - `generate-companions/` — Converts raw files (PDFs, .qsf, .docx) into machine-readable `.ext.md` companions.
  - `check-project/` — Audits project health (7 checks: structure, missing companions, stale companions, docs, config, renv, git).
  - `process-reviews/` — Handles R&R rounds: ingests review PDFs, drafts revision strategy.
  - `assemble-release/` — Builds public replication package from private repo with PII scanning.
- `docs/QUICK_REFERENCE.md` — User-facing cheat sheet for the toolkit.
- `install.sh` — Fallback: copies skills to `~/.claude/skills/` as standalone skills.

## Skill Authoring Conventions

Skills are declarative Markdown prompts with YAML frontmatter — not compiled code. When editing skills:

- Each skill lives in `skills/<name>/SKILL.md`.
- Skills must **preview before acting** — show the user what will be created/changed before doing it.
- Default to **auto mode** (zero questions). Interactive mode is opt-in for customization.
- Companion files use double-extension naming (`file.qsf.md`) with a provenance header: `<!-- DERIVED: source=FILENAME.EXT, generated=YYYY-MM-DD, generator=claude -->`.

## Design Principles

From CONTRIBUTING.md — follow these when modifying or adding skills:

1. **Outcome-focused** — Document what the user achieves, not what the tool does.
2. **Preview before acting** — Any skill that creates files shows what it will create first.
3. **Opinionated defaults, clear alternatives** — Make a recommendation, show other options, don't force every choice.
4. **Progressive disclosure** — Auto mode works with zero questions; interactive mode goes deeper.

## Three-Layer Data Architecture

Skills assume this researcher environment:

- **Vault** (`~/research-data-vault/`) — PII, credentials. Never in git.
- **Private repo** — Materials, docs, analysis, manuscripts. Daily work happens here.
- **Public release** (`_release/`) — Just `manuscript/`, stripped of private content. Built by `/trellis:assemble-release`.

## Key Conventions in Generated Projects

- `materials/` = raw artifacts + `.ext.md` companions (evidence locker)
- `docs/` = interpretive wiki organized by topic, not date; entry point is `docs/index.md`
- `manuscript/` = self-contained Quarto + R + renv (the publishable unit)
- `.claude/north-star.md` = project framing for Claude (puzzle, contribution, audience)
- Analysis scripts numbered: `01-clean.R`, `02-analyze.R` (run in order)
- Git tags: `submission/JOURNAL-rN` (pre-revision), `release/YYYY-MM-DD` (public)

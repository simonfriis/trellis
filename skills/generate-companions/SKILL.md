---
name: generate-companions
description: Scan a directory for raw files (PDF, QSF, DOCX, images, emails) that lack machine-readable Markdown companions, then create them. Invoke when the user wants to create or update machine-readable versions of research materials, or when new files have been added to materials/.
allowed-tools: Read, Write, Bash, Glob, Grep, Task
---

# Generate Machine-Readable Companions

Scan the target directory and create Markdown companions for raw files that don't have them.

**Target directory:** $ARGUMENTS (default: `materials/` if not specified)

## Step 1: Discovery

Use Glob and file listing to find all non-Markdown files in the target directory (recursively).

File types that need companions:
- Survey instruments: `.qsf`
- Documents: `.pdf`, `.docx`, `.doc`, `.rtf`
- Spreadsheets: `.xlsx`, `.xls`, `.csv` (if they contain instrument/codebook info)
- Emails: `.eml`, `.msg`
- Images: `.png`, `.jpg`, `.jpeg`, `.gif`, `.tiff`
- Presentations: `.pptx`
- Archives: `.zip` (document contents, don't try to read)

For each file found, check if a companion exists at `FILENAME.EXT.md`.

## Step 2: Report Plan

Show the user:
```
Found N files needing companions:

  NEEDS CREATION:
  - materials/instruments/main-survey.qsf → main-survey.qsf.md
  - materials/ethics/irb-approval.pdf → irb-approval.pdf.md

  ALREADY EXISTS:
  - materials/instruments/screener.qsf.md ✓

  POSSIBLY STALE (source is newer):
  - materials/submissions/round-1/reviewer-1.pdf.md (source modified after companion)
```

Ask: "Shall I create the missing companions? I can also regenerate stale ones if you want."

## Step 3: Generate in Parallel

For directories with multiple files, use the Task tool to spawn parallel subagents, one per subdirectory. Each agent:

1. Reads the raw file
2. Creates the companion at `FILENAME.EXT.md`
3. Includes the standard header: `<!-- DERIVED: source=FILENAME.EXT, generated=YYYY-MM-DD, generator=claude -->`

### Content Guidelines by File Type

**Survey instruments (.qsf):**
```markdown
<!-- DERIVED: source=main-survey.qsf, generated=2026-03-25, generator=claude -->
# Main Survey Instrument

## Metadata
- **Title:** [from QSF]
- **Language:** [from QSF]
- **Block count:** [N]

## Block 1: [Block Name]

### Q1: [Question text]
- **Type:** Multiple choice / Text entry / Matrix / etc.
- **Required:** Yes/No
- **Options:**
  1. [Option text]
  2. [Option text]
- **Display logic:** [if any]

[Continue for all items...]

## Attention Checks
[List all attention check items with their locations]

## Skip Logic Summary
[Summarize the survey flow and branching logic]
```

**PDF documents (IRB, reviews, letters):**
```markdown
<!-- DERIVED: source=irb-approval.pdf, generated=2026-03-25, generator=claude -->
# [Document Title]

## Metadata
- **Type:** IRB approval / Reviewer report / Editor letter / etc.
- **Date:** [from document]
- **From:** [author/institution]
- **Reference:** [protocol number, manuscript number, etc.]

## Content

[Full content transcribed into clean Markdown. For reviewer reports, preserve
the reviewer's structure — major points, minor points, specific suggestions.
Number all points for easy reference in responses.]
```

**Emails (.eml, .msg):**
```markdown
<!-- DERIVED: source=editor-email.eml, generated=2026-03-25, generator=claude -->
# [Subject Line]

- **From:** [sender]
- **To:** [recipient]
- **Date:** [date]
- **Subject:** [subject]

## Body

[Substantive content of the email]

## Key Decisions/Commitments

- [Any decisions or action items mentioned]
```

**Images (.png, .jpg):**
```markdown
<!-- DERIVED: source=survey-flow.png, generated=2026-03-25, generator=claude -->
# [Descriptive Title]

## Description
[What does this image show? Why is it in the project?]

## Text Content
[Any text visible in the image, transcribed]
```

**Spreadsheets (.xlsx, .csv) containing codebook/instrument info:**
```markdown
<!-- DERIVED: source=codebook.xlsx, generated=2026-03-25, generator=claude -->
# [Title]

## Contents
[Describe the spreadsheet structure: sheets, columns, row count]

## Key Information
[Extract and format the most important content as Markdown tables or lists]
```

## Step 4: Report Results

After all agents complete, report:
```
Created N companions:
  ✓ materials/instruments/main-survey.qsf.md
  ✓ materials/ethics/irb-approval.pdf.md

Skipped (already existed):
  - materials/instruments/screener.qsf.md

Errors (could not read source):
  ✗ materials/correspondence/contract.docx — [reason]
```

Remind the user: "Companions describe content, not interpretation. For design rationale and strategic context, add entries in docs/."

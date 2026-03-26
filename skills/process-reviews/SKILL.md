---
name: process-reviews
description: Process a new round of reviewer reports and editor decisions for a journal submission. Creates machine-readable companions, drafts a revision strategy, and updates submission tracking. Invoke when the user receives reviews, gets an R&R, or needs to process editorial correspondence.
allowed-tools: Read, Write, Bash, Glob, Grep, Task
---

# Process Reviews

Guide the user through processing a new round of reviews.

**Arguments:** $ARGUMENTS (expected: round number, or path to review files)

## Step 1: Locate Review Materials

Check `materials/submissions/` for the latest round directory. If it doesn't exist, ask the user:
"Which round is this? I'll create `materials/submissions/round-N/`. Have you already placed the review PDFs there, or should I wait?"

If review files are already present, list them. If not, tell the user to add them and re-run.

## Step 2: Generate Companions

For each PDF/DOCX in the round directory, create a `.pdf.md` companion using the same approach as the `generate-companions` skill. For reviewer reports specifically, structure as:

```markdown
<!-- DERIVED: source=reviewer-1.pdf, generated=YYYY-MM-DD, generator=claude -->
# Reviewer 1 Report

## Overall Assessment
[Reviewer's overall recommendation and summary comments]

## Major Points
1. **[Brief label]**: [Full comment]
2. **[Brief label]**: [Full comment]

## Minor Points
1. **[Brief label]**: [Full comment]
2. **[Brief label]**: [Full comment]

## Specific Suggestions
- [Line-edit type suggestions, typos, etc.]
```

Number every point for easy cross-referencing in the response document.

## Step 3: Read Project Context

Before drafting the strategy, read:
- `.claude/north-star.md` — current project framing
- `docs/submissions/README.md` — submission history
- Previous round strategy if this is R2+
- The decision letter companion you just created

## Step 4: Draft Revision Strategy

Create `docs/submissions/round-N-strategy.md` using this structure:

```markdown
# Round N Revision Strategy

- **Journal:** [NAME]
- **Decision received:** [DATE]
- **Decision type:** [R&R / Major / Minor / Conditional Accept]
- **Git tag (pre-revision):** `submission/JOURNAL-rN`

## Editor's Guidance
[Summarize what the editor is signaling. What's the subtext?]

## Reviewer-by-Reviewer Analysis

### Reviewer 1
- **Overall stance:** [Supportive / Skeptical / Mixed]
- **Key concerns:** [2-3 main issues]
- **Quick wins:** [Easy things to address]

### Reviewer 2
[Same structure]

## Revision Plan

### Must-Do (non-negotiable)
1. [Issue] → [Planned response]

### Should-Do (strengthens the paper)
1. [Issue] → [Planned response]

### Pushback (with respectful justification)
1. [Issue] → [Why we disagree, how to frame it]

### New Analyses Required
| Analysis | Script | Reviewer | Priority |
|----------|--------|----------|----------|
| | `manuscript/code/XX-revision-rN.R` | | |

## Response Letter Outline
[Sketch the structure of the response-to-reviewers document]
```

## Step 5: Update Tracking

Add an entry to `docs/submissions/README.md` with the round info.

## Step 6: Remind About Git Tag

Tell the user:
```
Before starting the revision, tag the current state:
  git tag -a "submission/JOURNAL-rN" -m "Pre-revision state for round N"
  git push origin "submission/JOURNAL-rN"
```

## Step 7: Summary

Report what was created and what to do next:
1. Review and refine `docs/submissions/round-N-strategy.md`
2. Discuss strategy with co-authors
3. Begin implementing revisions
4. Draft response letter at `materials/submissions/round-N/response-to-reviewers.md`

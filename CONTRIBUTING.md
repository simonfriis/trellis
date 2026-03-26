# Contributing

This toolkit is distributed as a Claude Code plugin. The plugin manifest lives at `.claude-plugin/plugin.json`; skills live in `skills/<name>/SKILL.md`. Contributions welcome.

## What would help most

- **Field testing.** Use this on a real project and report what breaks, what's missing, and what's confusing.
- **New skills.** If you find yourself doing the same thing in Claude Code repeatedly, it might belong here. Add a new directory under `skills/` with a `SKILL.md`.
- **Better templates.** The document templates (decision records, meeting notes, etc.) are starting points.
- **Documentation.** Especially worked examples showing a project at various stages.

## Design principles to follow

- **Outcome-focused.** Document what the user achieves, not what the tool does.
- **Preview before acting.** Any skill that creates files should show what it will create first.
- **Opinionated defaults, clear alternatives.** Make a recommendation. Show the other options. Don't force a choice for every decision.
- **Progressive disclosure.** Auto mode should work with zero questions. Interactive mode goes deeper.

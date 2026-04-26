# claude-skills

Personal [Claude Code](https://claude.ai/code) skills — reusable techniques and tools that load automatically into any Claude Code session.

## Setup

Clone this repo into your Claude skills directory:

```bash
git clone https://github.com/javierquevedo/claude-skills ~/.claude/skills
```

That's it. Claude Code will discover all skills automatically on next session start.

## Keeping Skills Up to Date

```bash
cd ~/.claude/skills && git pull
```

## Skills

| Skill | Description |
|-------|-------------|
| [png-to-svg](./png-to-svg/SKILL.md) | Batch convert PNGs to SVG using `potrace`. Skips files that already have an SVG counterpart. |

## Adding a New Skill

```bash
mkdir ~/.claude/skills/my-skill
# Create SKILL.md with YAML frontmatter (name + description)
# Add any supporting scripts
cd ~/.claude/skills && git add . && git commit -m "Add my-skill" && git push
```

Each skill is a folder with a `SKILL.md` file:

```
skills/
  skill-name/
    SKILL.md        # Required — YAML frontmatter + skill content
    script.sh       # Optional supporting files
```

`SKILL.md` frontmatter:

```yaml
---
name: skill-name
description: Use when [triggering conditions]
---
```

## Requirements

- [Claude Code](https://claude.ai/code)
- macOS with Homebrew (for skills that install dependencies)

# LeapLayer Infographics Skill

Generates LeapLayer-branded AI adoption training infographics using Google Gemini image generation.

## Skills

| Skill | Command | What it does |
|-------|---------|--------------|
| `infographic` | `/infographic [topic]` | Generates a training infographic via Gemini image generation. Covers step-by-step guides and concept explainers. Saves PNG to a user-specified path. |
| `skill-builder` | `/skill-builder` | Guides creation or auditing of Claude Code skills. |

## Project Structure

```
.claude/skills/infographic/
  SKILL.md                        ← orchestrator (read this first)
  references/
    gemini-api.md                 ← API key paths (1: setup, 2: paste key, 3: skip)
    brand-guidelines.md           ← LeapLayer colours, fonts, logo, visual style
    prompt-engineering.md         ← how to write Gemini image prompts
    quality-checklist.md          ← pre-generation checks
  scripts/
    generate.sh                   ← Gemini REST API call → saves PNG

output/infographic/               ← generated images saved here (in .gitignore)
  prompts/                        ← saved prompts for Path 3 (manual generation)
```

## Setup

1. Install dependencies: `brew install jq`
2. Copy `.env.example` to `.env` and add your Gemini API key
3. Or export in `~/.zshrc`: `export GEMINI_API_KEY="your-key"`
4. Fill in [.claude/skills/infographic/references/brand-guidelines.md](.claude/skills/infographic/references/brand-guidelines.md) with LeapLayer brand details

## Sharing with Others

Each person needs their own Gemini API key. Share the project files — they copy `.env.example` to `.env` and add their key. The `.gitignore` ensures keys are never committed.

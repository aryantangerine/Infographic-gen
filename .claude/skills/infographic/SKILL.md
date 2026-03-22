---
name: infographic
description: Use when someone asks to create an infographic, generate a training visual, design a concept explainer, or produce a step-by-step guide image for LeapLayer AI adoption training.
argument-hint: [topic]
allowed-tools: Read, Glob, Bash(bash .claude/skills/infographic/scripts/generate.sh *), WebFetch
---

# LeapLayer Infographic Skill

Creates branded AI adoption training infographics using Google Gemini image generation.

---

## Step 1 — Load Brand Guidelines

Read `references/brand-guidelines.md`. Apply the colours, typography, logo placement, and visual style throughout this session. If the file has no content yet, note this to the user and continue with a clean professional style.

---

## Step 2 — Check API Key

Run:
```bash
bash .claude/skills/infographic/scripts/generate.sh --check-key
```
If it fails, read `references/gemini-api.md` for the error message to show the user, then stop.

---

## Step 3 — Gather Content

The topic is `$ARGUMENTS`. If empty, ask: "What topic should this infographic cover?"

Then ask:
> "What are the 3–6 key points, steps, or concepts you want this infographic to communicate?"

Wait for the answer before continuing.

---

## Step 4 — Craft the Image Prompt

Read `references/prompt-engineering.md`. Use that guidance plus the brand guidelines and the user's key points to write a detailed Gemini image prompt.

Show the prompt to the user and ask: "Does this look right, or would you like to adjust anything before I generate?"

Wait for confirmation.

---

## Step 5 — Quality Check

Read `references/quality-checklist.md` and run through it silently. If anything fails, flag it to the user before proceeding.

---

## Step 6 — Generate

Use `output/infographics/[topic-slug].png` as the default output path. Ask the user to confirm or change it.

Then run:

```bash
bash .claude/skills/infographic/scripts/generate.sh "$OUTPUT_PATH" "$PROMPT"
```

---

## Step 7 — Display

After generation succeeds, read the saved image file so it displays inline in the chat:

```
Read the file at $OUTPUT_PATH
```

Then tell the user:

> "Done! Here's your infographic. To regenerate with tweaks, just say what to change and I'll re-run."

---

## Notes

- Never log or display the value of `GEMINI_API_KEY`
- On API error, show the HTTP status and raw response — do not retry automatically
- Keep on-image text short — Gemini renders labels well but struggles with paragraphs
- This skill costs API credits — `disable-model-invocation: true` prevents auto-triggering

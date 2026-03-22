# Quality Checklist

Run this silently before generation (Step 5). Flag any failures to the user before proceeding.

---

## Content

- [ ] Topic is clearly defined — not vague or too broad
- [ ] 3–6 key points identified — not fewer than 3, not more than 6
- [ ] Each point can be expressed in 6 words or fewer as an on-image label
- [ ] The infographic has a single clear purpose (guide, explainer, or comparison — not all three)

## Brand

- [ ] Brand guidelines have been read (even if empty)
- [ ] Hex colour codes are used in the prompt — not colour names
- [ ] Logo placement is specified in the prompt
- [ ] Visual style (flat, minimal, etc.) matches brand guidelines

## Prompt

- [ ] Format template from prompt-engineering.md has been applied
- [ ] Aspect ratio is specified (9:16 default for training docs)
- [ ] All on-image text is explicitly listed in the prompt (exact words, not descriptions)
- [ ] No paragraph-length text is requested in the image
- [ ] Prompt is under 400 words — Gemini degrades with very long prompts

## API / Output

- [ ] GEMINI_API_KEY is set (Path 1 or 2 completed, or Path 3 chosen)
- [ ] Output path has been confirmed with the user
- [ ] Output directory exists or will be created by the script
- [ ] Output filename is descriptive (e.g. `ai-prompting-guide.png`, not `output1.png`)

---

## If a Check Fails

| Failure | Action |
|---------|--------|
| Topic too vague | Ask the user to narrow it: "Can you be more specific about the audience or use case?" |
| Too many key points | Ask: "Which 5 are most important for someone new to AI?" |
| No brand guidelines | Note it and continue — apply clean defaults |
| Prompt requests long text | Rewrite labels to be 6 words or fewer before generating |
| No API key and not Path 3 | Return to Step 2 and resolve the path |

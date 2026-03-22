# Prompt Engineering for Gemini Infographics

Use this reference when crafting the image generation prompt in Step 4.
A well-structured prompt produces a consistent, on-brand result. A vague prompt produces noise.

---

## Prompt Structure

Build the prompt in this order:

```
[Format] + [Layout] + [Visual style] + [Colour palette] + [Content] + [Text labels] + [Logo/branding] + [Aspect ratio]
```

---

## Format Templates

### Step-by-step guide
```
A vertical infographic on a [background colour] background showing [N] steps to [topic].
Each step is in a [card style] card with a [accent colour] icon and a short white label.
Flat design, [font style] typography, [logo placement].
Steps: 1. [label] 2. [label] 3. [label] ...
Aspect ratio 9:16.
```

### Concept explainer
```
A vertical concept explainer infographic on a [background colour] background explaining [concept].
Divided into [N] sections with [accent colour] section headers.
Each section has a simple geometric icon and a 4–6 word label.
Clean flat design, minimal white space, [font style] type.
[Logo placement]. Aspect ratio 9:16.
```

### Before / after comparison
```
A horizontal before-and-after infographic comparing [old way] vs [new way with AI].
Left panel: [old state] in [colour], right panel: [new state] in [colour].
Simple icons, flat design, bold section labels. Aspect ratio 16:9.
```

---

## Colour Specification

Always use hex codes from brand-guidelines.md, not colour names:

- Say `"dark navy #0D1B2A background"` not `"dark background"`
- Say `"teal #00C9A7 accent icons"` not `"colourful icons"`
- This locks the output to brand colours

---

## Text in Images

Gemini renders short text reliably. Follow these rules:

| Do | Don't |
|----|-------|
| Max 6 words per label | Full sentences |
| Max 3–4 labels per section | Paragraphs or bullet lists |
| Title + section headers only | Body copy or explanations |
| ALL CAPS for section headers | Mixed case for headers |

Include the exact text you want rendered in the prompt:
```
Title: "5 Steps to Writing an AI Prompt"
Step labels: "1. Set Context  2. Define Task  3. Add Constraints  4. Specify Format  5. Iterate"
```

---

## Layout Specifics

| Element | What to specify |
|---------|----------------|
| Card style | "rounded rectangle cards", "pill-shaped", "borderless" |
| Icon style | "simple line icons", "filled geometric icons", "emoji-style" |
| Dividers | "teal horizontal rule between sections", "no dividers" |
| Spacing | "generous padding", "tight grid layout" |
| Logo | "LeapLayer wordmark placeholder in top-left corner" |

---

## Aspect Ratios

Gemini supports these — always include one:

| Ratio | Use for |
|-------|---------|
| `9:16` | Portrait — slides, print, mobile |
| `16:9` | Landscape — presentations, screens |
| `1:1` | Square — social media thumbnails |
| `4:3` | Standard slide format |

---

## Full Example Prompt

```
A vertical infographic on a dark navy #0D1B2A background titled "How to Write an AI Prompt".
5 steps, each in a white rounded-rectangle card with a teal #00C9A7 flat icon on the left.
Step labels in bold white sans-serif: "1. Set the Context" "2. Define the Task" "3. Add Constraints" "4. Specify the Format" "5. Iterate and Refine".
Teal section number badges. LeapLayer wordmark placeholder top-centre in white.
Flat design, clean geometric icons, generous white space between cards.
Aspect ratio 9:16.
```

---

## What Degrades Quality

Avoid these in prompts:

- Vague instructions: "make it look professional" → specify exactly what professional means
- Colour names only: "blue background" → use hex codes
- Long text: requesting paragraphs or bullet lists in the image
- Too many elements: more than 6 sections causes crowding
- Contradictions: "minimal design with lots of detail"

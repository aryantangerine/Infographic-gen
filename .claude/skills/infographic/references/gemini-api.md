# Gemini API Integration

The skill reads `GEMINI_API_KEY` from the `.env` file in the project root, or from the shell environment.

**If the key is missing**, stop immediately and tell the user:

> "`GEMINI_API_KEY` is not set. Add it to the `.env` file in the project root:
> ```
> GEMINI_API_KEY=your-key-here
> GEMINI_IMAGE_MODEL=gemini-3-pro-image-preview
> ```
> Get a free key at https://aistudio.google.com/app/apikey"

Do not ask the user to paste their key into chat.

---

## API Reference

- **Model:** `gemini-3-pro-image-preview` (or whatever `GEMINI_IMAGE_MODEL` is set to)
- **Endpoint:** `https://generativelanguage.googleapis.com/v1beta/models/${GEMINI_IMAGE_MODEL}:generateContent`
- **Auth:** `?key=${GEMINI_API_KEY}` query param
- **Script:** `scripts/generate.sh` handles the call, decodes the base64 response, and saves the PNG

On API error, show the full error message and stop. Do not retry.

#!/usr/bin/env bash
# LeapLayer Infographic Generator
# Calls Gemini image generation API and saves the result as a PNG.
#
# Usage:
#   generate.sh <output_path> <prompt>
#
# Auth: Reads GEMINI_API_KEY from environment or .env file in project root.

set -euo pipefail

# ── Load .env if key not already in environment ───────────────────────────────
if [[ -z "${GEMINI_API_KEY:-}" ]] && [[ -f ".env" ]]; then
  set -o allexport
  source .env
  set +o allexport
fi

# ── Key check mode ────────────────────────────────────────────────────────────
if [[ "${1:-}" == "--check-key" ]]; then
  if [[ -z "${GEMINI_API_KEY:-}" ]]; then
    echo "ERROR: GEMINI_API_KEY is not set." >&2
    exit 1
  fi
  echo "OK: GEMINI_API_KEY is set."
  exit 0
fi

# ── Validate ──────────────────────────────────────────────────────────────────
if [[ $# -lt 2 ]]; then
  echo "Usage: generate.sh <output_path> <prompt>" >&2
  exit 1
fi

OUTPUT_PATH="$1"
PROMPT="$2"
MODEL="${GEMINI_IMAGE_MODEL:-gemini-3-pro-image-preview}"

if [[ -z "${GEMINI_API_KEY:-}" ]]; then
  echo "ERROR: GEMINI_API_KEY is not set." >&2
  echo "Set it in .env or export it in your shell before running." >&2
  exit 1
fi

# ── Ensure output directory exists ────────────────────────────────────────────
mkdir -p "$(dirname "$OUTPUT_PATH")"

# ── Build request payload ─────────────────────────────────────────────────────
PAYLOAD=$(jq -n \
  --arg prompt "$PROMPT" \
  '{
    contents: [{
      parts: [{ text: $prompt }]
    }],
    generationConfig: {
      responseModalities: ["IMAGE", "TEXT"]
    }
  }')

# ── Call Gemini API ───────────────────────────────────────────────────────────
ENDPOINT="https://generativelanguage.googleapis.com/v1beta/models/${MODEL}:generateContent"

echo "Calling Gemini image generation API (model: ${MODEL})..."

RESPONSE=$(curl --silent --show-error --fail \
  --request POST \
  --header "Content-Type: application/json" \
  --data "$PAYLOAD" \
  "${ENDPOINT}?key=${GEMINI_API_KEY}")

# ── Extract and decode image ──────────────────────────────────────────────────
IMAGE_B64=$(echo "$RESPONSE" | jq -r \
  '.candidates[0].content.parts[] | select(.inlineData != null) | .inlineData.data // empty' \
  2>/dev/null | head -1)

if [[ -z "$IMAGE_B64" ]]; then
  echo "ERROR: No image data returned. Full API response:" >&2
  echo "$RESPONSE" >&2
  exit 1
fi

echo "$IMAGE_B64" | base64 --decode > "$OUTPUT_PATH"
echo "Saved: $OUTPUT_PATH"

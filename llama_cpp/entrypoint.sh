#!/usr/bin/env bash
set -euo pipefail

: "${LLAMA_CPP_LLM:?Set LLM to a Hugging Face GGUF repo, optionally with a filename}"

exec /app/llama-server \
  --hf-repo "$LLAMA_CPP_LLM" \
  --host 0.0.0.0 \
  --port "${LLAMA_CPP_PORT:-9931}" \
  --metrics

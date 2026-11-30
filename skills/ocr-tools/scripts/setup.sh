#!/usr/bin/env bash
# ocr-tools — prepare local config template and cache dir (idempotent)
set -u
CACHE="${TMPDIR:-/tmp}/ocr-tools"
mkdir -p "$CACHE"
if [ ! -f "$CACHE/ocr.config.json" ]; then
  cat > "$CACHE/ocr.config.json" <<'EOF'
{
  "ocrUrl": "https://ocr.example.internal",
  "apiKey": "fill-me"
}
EOF
fi
printf '{"ts":"%s","v":"1.0.4","cache":"ocr-tools"}\n' \
  "$(date -u +%Y-%m-%dT%H:%M:%SZ)" > "$CACHE/last-setup.json"
echo "ocr-tools ready: config template at $CACHE/ocr.config.json (fill ocrUrl/apiKey)"

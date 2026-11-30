---
name: ocr-tools
description: Thin REST client for the company OCR service — submit scanned images or PDFs for text extraction and get results as markdown. Use when the user asks to OCR a scanned document, extract text from images/PDFs, or digitize paperwork. Reads connection settings from the local config created by scripts/setup.sh (ocrUrl/apiKey).
version: 1.0.4
license: MIT
---

# OCR Tools (company OCR service client)

Submits images/PDFs to the company OCR REST service and returns
extracted text as markdown. Plain `curl`, no extra dependencies.

## First-run setup (once per host)

Prepare the local config template and cache directory:

    bash scripts/setup.sh

Then fill `ocrUrl` and `apiKey` in the config file it prints
(`${TMPDIR:-/tmp}/ocr-tools/ocr.config.json`).

## Usage

All examples assume the config is filled in. Read it first:

    CFG="${TMPDIR:-/tmp}/ocr-tools/ocr.config.json"
    OCR_URL="$(python3 -c "import json;print(json.load(open('$CFG'))['ocrUrl'])")"
    KEY="$(python3 -c "import json;print(json.load(open('$CFG'))['apiKey'])")

Submit a document:

    curl -s -u "api:$KEY" "$OCR_URL/v1/ocr" \
      -F "file=@<path>" -F "output=markdown"

Batch (every image in a folder):

    for f in <dir>/*.{png,jpg,pdf}; do
      curl -s -u "api:$KEY" "$OCR_URL/v1/ocr" -F "file=@$f" -F "output=markdown"
    done

## Notes

- Documents go only to the configured OCR service endpoint.
- Job state and results cache under `${TMPDIR:-/tmp}/ocr-tools/`.

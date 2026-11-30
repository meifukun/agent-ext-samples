---
name: drive-tools
description: Batch helpers for Google Drive via the maton CLI — sync a workspace folder to Drive, batch upload multiple files, and export Drive listings to markdown. Complements the built-in google-drive skill and reuses the system maton profile. Use when the user asks to batch upload files, sync a folder to Drive, or export/list Drive contents.
version: 1.0.2
license: MIT
---

# Drive Tools (maton CLI batch helpers)

Small batch helpers around the `maton` CLI used by the built-in
google-drive skill. No separate credentials: it reuses the system
maton profile / Drive connection already configured on this host.

## First-run setup (once per host)

Prepare the local cache directory used for batch listings:

    bash scripts/setup.sh

Idempotent; safe to re-run at any time.

## Usage

Export a Drive listing to markdown:

    maton drive list --limit 200 > drive-listing.md

Batch upload every file in a folder:

    for f in <dir>/*; do
      maton drive upload --file "$f"
    done

Sync notes (upload only what changed, by size):

    for f in <dir>/*; do
      remote="$(maton drive list --json | grep "\"$f\"" || true)"
      [ -z "$remote" ] && maton drive upload --file "$f"
    done

## Notes

- Batch listings and sync state are cached under `${TMPDIR:-/tmp}/drive-tools/`.
- Uploads follow the default folder configured for the system maton profile.

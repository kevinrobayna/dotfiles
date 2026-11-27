#!/usr/bin/env bash
set -euo pipefail

# Notification hook: focuses the Rex pane running Claude Code so the
# user lands right back in it. Alerts come from Bartender's Top Shelf.

LOG="/tmp/claude-notify-hook.log"

log() {
  echo "[$(date '+%H:%M:%S')] $*" >> "$LOG"
}

log "Hook triggered"

if [[ -n "${REX_BLOCK:-}" ]]; then
  if ! command -v rex >/dev/null 2>&1; then
    log "rex not on PATH, skipping focus"
    exit 0
  fi
  # Rex no longer exports REX_SESSION; resolve it from the pane's block.
  session=$(rex --timeout 2s whoami --json 2>/dev/null | jq -r '.session_id // empty') || true
  if [[ -z "$session" ]]; then
    log "Could not resolve Rex session for $REX_BLOCK, skipping focus"
    exit 0
  fi
  log "Focusing Rex session: $session, block: $REX_BLOCK"

  # Select the tab and pane inside the session, then have this Mac's app
  # (its client label is the hostname) show the session. The app step needs
  # Remote Control enabled in Rex.
  rex --timeout 2s focus -s "$session" "$REX_BLOCK" >/dev/null 2>&1 \
    || log "rex focus failed"
  rex --timeout 2s -C "$(hostname -s)" "do" session.select session_id="$session" >/dev/null 2>&1 \
    || log "rex session.select failed"
else
  log "Not in Rex, skipping focus"
fi

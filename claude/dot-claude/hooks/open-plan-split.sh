#!/usr/bin/env bash
set -euo pipefail

# PostToolUse hook: opens a Rex split showing the plan file when Claude creates/edits one.

LOG="/tmp/claude-plan-hook.log"

log() {
  echo "[$(date '+%H:%M:%S')] $*" >> "$LOG"
}

log "Hook triggered"

# Must be in Rex
if [[ -z "${REX_BLOCK:-}" ]] || ! command -v rex >/dev/null 2>&1; then
  log "Not in Rex, exiting"
  exit 0
fi

# Read hook JSON from stdin
input=$(cat)
log "Input received (tool: $(echo "$input" | jq -r '.tool_name // "unknown"'))"

# Extract file path from tool_input
file_path=$(echo "$input" | jq -r '.tool_input.file_path // .tool_input.filePath // .tool_input.path // ""')
log "Extracted file_path: $file_path"

[[ -z "$file_path" ]] && { log "Empty file_path, exiting"; exit 0; }

# Only trigger for plan files
[[ "$file_path" != */.claude/plans/*.md ]] && { log "Not a plan file: $file_path"; exit 0; }
[[ ! -f "$file_path" ]] && { log "File does not exist: $file_path"; exit 0; }

log "Plan file detected: $file_path"

# Skip if a pane in this session already shows this plan (avoid duplicates)
label="plan-viewer:$(basename "$file_path")"
if rex --timeout 2s block ls --json 2>/dev/null |
  jq -e --arg label "$label" 'any(.blocks[]; .label == $label)' >/dev/null; then
  log "Pane already exists for $label, exiting"
  exit 0
fi

# shellcheck disable=SC2016 # $1 expands in the viewer shell
viewer='clear; glow -w 0 "$1"; fswatch -o "$1" | while read -r _; do clear; glow -w 0 "$1"; done'

log "Opening split next to block: $REX_BLOCK"

# Open a split (30% width, on the right) next to Claude Code's pane, keeping focus there
rex --timeout 2s split -b "$REX_BLOCK" --ratio 30 --focus=false --label "$label" \
  -- bash -c "$viewer" plan-viewer "$file_path" >/dev/null

log "Split opened successfully"

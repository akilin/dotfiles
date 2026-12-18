#!/usr/bin/env bash
# claude/settings.json turns these off for every repo. This repo is where the
# Claude config is edited, so turn them back on in this container only.
# Runs as postStartCommand, after the dotfiles install has merged settings.json.
set -euo pipefail

SETTINGS="${CLAUDE_CONFIG_DIR:-${HOME}/.claude}/settings.json"

if [ ! -s "${SETTINGS}" ] || ! command -v jq >/dev/null 2>&1; then
  echo "No Claude settings or no jq, nothing to change"
  exit 0
fi

updated="$(jq '
  .enabledPlugins["claude-platform@builtin"] = true
  | if .permissions.deny then .permissions.deny -= ["Agent(claude-code-guide)"] else . end
' "${SETTINGS}")"
printf '%s\n' "${updated}" > "${SETTINGS}"
echo "Enabled claude-platform and claude-code-guide in ${SETTINGS}"

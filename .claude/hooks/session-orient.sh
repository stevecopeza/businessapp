#!/usr/bin/env bash
# BusinessApp SessionStart orientation — CONFIG ONLY.
#
# The implementation is shared: ~/.claude/hooks/con-orient.sh (tracked in the Conduct repo, installed
# under the user's home). BusinessApp has no markdown spine — its work-state lives only on the CON
# board — so it sets no ORIENT_INDEX and no ORIENT_SNAPSHOT.
#
# ⛔ NO SSH HOST OR KEY IS EXPORTED HERE, deliberately. con-orient.sh defaults to the board broker
# key; an export here would override that default, and Conduct measured on 2026-09-08 that its own
# override sent the broker payload to a host with no forced command, so every session silently fell
# back to a cached orientation. Set BUSINESSAPP_ORIENT_SSH_HOST / BUSINESSAPP_ORIENT_SSH_KEY only to
# re-point.
set -u
ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/../.." && pwd)"

export ORIENT_LABEL="BUSINESSAPP"
export ORIENT_PROJECT="${BUSINESSAPP_PROJECT:-BusinessApp}"
export ORIENT_CACHE="${BUSINESSAPP_ORIENT_CACHE:-$ROOT/.claude/.cache/con-orient.md}"
if [ -n "${BUSINESSAPP_ORIENT_SSH_HOST:-}" ]; then export ORIENT_SSH_HOST="$BUSINESSAPP_ORIENT_SSH_HOST"; fi
if [ -n "${BUSINESSAPP_ORIENT_SSH_KEY:-}" ]; then export ORIENT_SSH_KEY="$BUSINESSAPP_ORIENT_SSH_KEY"; fi
export ORIENT_TIMEOUT="${BUSINESSAPP_ORIENT_TIMEOUT:-6}"
export ORIENT_SKIP_LIVE="${BUSINESSAPP_ORIENT_SKIP_LIVE:-0}"

exec bash "$HOME/.claude/hooks/con-orient.sh"

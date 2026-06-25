#!/usr/bin/env bash
set -euo pipefail

usage() {
  cat >&2 <<'USAGE'
Usage:
  at.sh <1password-item-name> <METHOD> <PATH-or-URL> [curl args...]

Examples:
  at.sh "Example Airtable PAT" GET /v0/meta/bases/appXXXXXXXXXXXXXX/tables
  at.sh "Example Airtable PAT" GET /v0/appXXXXXXXXXXXXXX/tblXXXXXXXXXXXXXX --get --data-urlencode 'returnFieldsByFieldId=true'

The Airtable personal access token is read from:
  op://Airtable PATs/<1password-item-name>/token
USAGE
}

if [[ $# -lt 3 ]]; then
  usage
  exit 1
fi

OP_ITEM="$1"
METHOD="${2^^}"
TARGET="$3"
shift 3

case "$METHOD" in
  GET|POST|PATCH|DELETE) ;;
  *)
    echo "Unsupported method: $METHOD" >&2
    echo "Expected one of: GET, POST, PATCH, DELETE" >&2
    exit 2
    ;;
esac

if ! command -v op >/dev/null 2>&1; then
  echo "1Password CLI 'op' not found on PATH" >&2
  exit 127
fi

if ! command -v curl >/dev/null 2>&1; then
  echo "curl not found on PATH" >&2
  exit 127
fi

if ! AIRTABLE_PAT="$(op read "op://Airtable PATs/${OP_ITEM}/token")"; then
  echo "Could not read Airtable token from 1Password item: $OP_ITEM" >&2
  echo "Expected token at: op://Airtable PATs/${OP_ITEM}/token" >&2
  exit 3
fi

if [[ -z "$AIRTABLE_PAT" ]]; then
  echo "Airtable token from 1Password item is empty: $OP_ITEM" >&2
  exit 3
fi

case "$TARGET" in
  http://*|https://*) URL="$TARGET" ;;
  /*) URL="https://api.airtable.com${TARGET}" ;;
  *) URL="https://api.airtable.com/${TARGET}" ;;
esac

exec curl --fail-with-body --silent --show-error \
  --request "$METHOD" \
  --header "Authorization: Bearer ${AIRTABLE_PAT}" \
  --header "Content-Type: application/json" \
  --header "Accept: application/json" \
  "$URL" \
  "$@"

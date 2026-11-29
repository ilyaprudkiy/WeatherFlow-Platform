#!/usr/bin/env bash
# Load secrets from repo-root `.env` and run Flutter with --dart-define.
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
ENV_FILE="${ROOT}/.env"

if [[ ! -f "$ENV_FILE" ]]; then
  echo "Missing ${ENV_FILE}" >&2
  echo "Copy .env.example → .env and fill OPENWEATHER_API_KEY / SUPABASE_ANON_KEY." >&2
  exit 1
fi

# shellcheck disable=SC1090
set -a
source "$ENV_FILE"
set +a

: "${OPENWEATHER_API_KEY:?Set OPENWEATHER_API_KEY in .env}"
: "${SUPABASE_ANON_KEY:?Set SUPABASE_ANON_KEY in .env}"

DEFINES=(
  "--dart-define=OPENWEATHER_API_KEY=${OPENWEATHER_API_KEY}"
  "--dart-define=SUPABASE_ANON_KEY=${SUPABASE_ANON_KEY}"
)

if [[ -n "${SUPABASE_URL:-}" ]]; then
  DEFINES+=("--dart-define=SUPABASE_URL=${SUPABASE_URL}")
fi

cd "$ROOT"
exec flutter run "${DEFINES[@]}" "$@"

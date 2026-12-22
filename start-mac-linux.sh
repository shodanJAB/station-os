#!/usr/bin/env bash
set -euo pipefail
if ! command -v node >/dev/null 2>&1; then
  echo "Node.js 20 or newer is required. Install it from https://nodejs.org/" >&2
  exit 1
fi
if [[ -f .env ]]; then node --env-file=.env server.mjs; else node server.mjs; fi

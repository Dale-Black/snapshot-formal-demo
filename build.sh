#!/usr/bin/env bash
# Build this formal-dark Therapy.jl app to dist/. Snapshot app mode runs this in CI.
set -euo pipefail
cd "$(dirname "$0")"
julia --project=. app.jl build
if [ -f package-lock.json ]; then
  npm ci
else
  npm i
fi
npx @tailwindcss/cli -i input.css -o dist/styles.css --minify

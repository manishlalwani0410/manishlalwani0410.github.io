#!/usr/bin/env bash
# Builds the portfolio into site/dist. Needs `blood` (0.0.30) on PATH, plus clang and wasm-ld.
# Usage: site/build.sh [--test]
set -euo pipefail
cd "$(dirname "$0")"

BLOOD_WEB_REPO="https://github.com/anomalyco/blood-web"
BLOOD_WEB_REV="e7fcc1947e1fb3561dd0a773ec0c8c40ffc09051"

if [ ! -d .blood-web ]; then
  git init -q .blood-web
  git -C .blood-web remote add origin "$BLOOD_WEB_REPO"
  git -C .blood-web fetch -q --depth 1 origin "$BLOOD_WEB_REV"
  git -C .blood-web checkout -q FETCH_HEAD
fi

blood pkg lock
if [ "${1:-}" = "--test" ]; then
  blood check --all-errors
  blood lint pf pf/wasm builder
  blood test pf
fi

mkdir -p target
blood build pf.wasm.bw_call -o target/pf.wasm --emit cdylib --target wasm32-unknown-unknown --opt z --lto full
blood build portfolio.main -o target/portfolio-build
./target/portfolio-build dist

#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
reject() {
  local id=$1 expected=$2
  if typst compile --root . - "$tmp/test.pdf" 2>"$tmp/err" <<TYP
#import "lib.typ": exo-define, exam-score-table
#exo-define(id: "empty", exercise: [A])
#exo-define(id: "label", points: [bonus], exercise: [B])
#exam-score-table("$id")
TYP
  then
    echo "Unexpected success for $id"
    exit 1
  fi
  grep -F "exam-score-table: $expected \"$id\"" "$tmp/err" || { cat "$tmp/err"; exit 1; }
}
reject missing 'unknown exercise'
reject empty 'expected numeric points for'
reject label 'expected numeric points for'

#!/usr/bin/env bash
# A group title at the foot of a page: the exercise must start on the title's
# page, the TOC entry and PDF bookmark must point there, and a long exercise
# must still break. Sweeps every badge style, group style, a range of filler
# heights and two page widths (the margin style folds on the narrow one).
# Run from anywhere; pick the compiler with TYPST=..., e.g. the minimum one:
#   TYPST=/path/to/typst-0.13.0 bash tests/check-groups-pagination.sh
set -u
cd "$(dirname "$0")/.."
typst=${TYPST:-typst}
tmp=$(mktemp -d); trap 'rm -rf "$tmp"' EXIT
pass=0; fail=0
for badge in box circled filled-circle pill tag margin border-accent underline rounded-box header-card; do
  for style in rule letter range; do
    for long in false true; do
      for width in 240 420; do
        for filler in 120 130 135 140 145 150 155 160; do
          if "$typst" compile --root . --input filler=$filler --input badge=$badge --input style=$style \
               --input long=$long --input width=$width tests/groups-pagination.typ "$tmp/o.pdf" 2>"$tmp/err"; then
            pass=$((pass + 1))
          else
            fail=$((fail + 1))
            echo "FAIL  badge=$badge style=$style long=$long width=$width filler=$filler: $(grep -o 'error: .*' "$tmp/err" | head -1)"
          fi
        done
      done
    done
  done
done
echo "ok    $pass passed, $fail failed"
[ "$fail" -eq 0 ]

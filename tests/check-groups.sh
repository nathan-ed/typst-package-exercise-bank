#!/usr/bin/env bash
# Assert the text exo-group produces in tests/groups.typ.
# Run from the package root:  bash tests/check-groups.sh
set -u
cd "$(dirname "$0")/.."
tmp=$(mktemp -d); trap 'rm -rf "$tmp"' EXIT
typst compile --root . tests/groups.typ "$tmp/g.pdf" 2>"$tmp/err" || { cat "$tmp/err"; exit 1; }
[ -s "$tmp/err" ] && { echo "FAIL  warnings:"; cat "$tmp/err"; exit 1; }
pdftotext "$tmp/g.pdf" - | tr -s ' \n' ' ' > "$tmp/g.txt"
fail=0
has() { if grep -qF -- "$2" "$tmp/g.txt"; then echo "ok    $1"; else echo "FAIL  $1: \"$2\" not found"; fail=1; fi; }
hasnt() { if grep -qF -- "$2" "$tmp/g.txt"; then echo "FAIL  $1: \"$2\" found"; fail=1; else echo "ok    $1"; fi; }
has   range-two      "exercices 1 et 2"
has   range-many     "exercices 3 à 5"
has   range-one      "exercice 6"
has   toc-entry      "Problèmes"
has   continue       "Exercice 6"
has   letter         "D. Hors sommaire"
has   reset          "Exercice 1 CHK-ex-g"
has   letter-reset   "A. Nouvelle série"
[ "$(grep -o 'Hors sommaire' "$tmp/g.txt" | wc -l)" -eq 1 ] && echo "ok    not-outlined" || { echo "FAIL  not-outlined"; fail=1; }
[ "$(grep -o 'Premier degré' "$tmp/g.txt" | wc -l)" -eq 2 ] && echo "ok    outlined" || { echo "FAIL  outlined"; fail=1; }
exit $fail

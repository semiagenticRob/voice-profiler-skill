#!/usr/bin/env bash
# Voice System Prompt linter — checks a draft against the Universal Floor.
# Usage: ./linter.sh <draft-file>   OR   cat draft.txt | ./linter.sh
# Exit 0 = clean. Exit 1 = violations found.

set -euo pipefail

if [[ $# -gt 0 ]]; then
  input=$(cat "$1")
else
  input=$(cat)
fi

violations=0

check() {
  local label="$1"
  local pattern="$2"
  local flags="${3:--iP}"

  local matches
  matches=$(echo "$input" | grep -n $flags "$pattern" 2>/dev/null || true)
  if [[ -n "$matches" ]]; then
    echo "FAIL  $label"
    echo "$matches" | sed 's/^/      /'
    echo
    violations=$((violations + 1))
  else
    echo "OK    $label"
  fi
}

echo "=== Voice Floor Linter ==="
echo

check "Em-dash (—)"                  '—'                              '-nF'
check "Not X but Y opener"           '^[Nn]ot .+, but '               '-nP'
check "Banned word: delve"           '\bdelve\b'                      '-niP'
check "Banned word: dive into"       '\bdive into\b'                  '-niP'
check "Banned phrase: it's worth noting" "it'?s worth noting"         '-niP'
check "Banned opener: Importantly,"  '^[Ii]mportantly[,.]'           '-nP'
check "Banned phrase: I'd be happy"  "i'?d be happy to"              '-niP'
check "Banned opener: In conclusion" '^[Ii]n conclusion[,.]'         '-nP'
check "Banned opener: To summarize"  '^[Tt]o summarize[,.]'          '-nP'
check "Banned opener: Furthermore,"  '^[Ff]urthermore[,.]'           '-nP'
check "Banned opener: Moreover,"     '^[Mm]oreover[,.]'              '-nP'
check "Banned opener: Additionally," '^[Aa]dditionally[,.]'          '-nP'
check "Abstract-noun subject opener" '^(The [A-Z][a-z]+(ness|tion|ity|ment|ance|ence) (is|was|has|have))' '-nP'
check "It-is-that opener"           '^[Ii]t (is|was) [a-z]+ that\b' '-nP'

echo
if [[ $violations -eq 0 ]]; then
  echo "PASS — no Universal Floor violations found."
  exit 0
else
  echo "FAIL — $violations category/categories with violations. Fix before LLM review."
  exit 1
fi

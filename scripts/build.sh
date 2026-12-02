#!/usr/bin/env bash
# Rebuilds the two files generated from review-fast/SKILL.md:
#   prompt.md        - the same instructions as a paste-in prompt for any chatbot
#   review-fast.zip  - the skill folder, ready to upload to Claude
set -euo pipefail
cd "$(dirname "$0")/.."

desc=$(sed -n 's/^description: //p' review-fast/SKILL.md)
if [ ${#desc} -gt 200 ]; then
  echo "SKILL.md description is ${#desc} characters; Claude allows 200." >&2
  exit 1
fi

{
  echo "<!-- Generated from review-fast/SKILL.md by scripts/build.sh. Edit SKILL.md, not this file. -->"
  echo "<!-- Copy everything below this line into a new chat, then upload your course files. -->"
  echo
  awk 'BEGIN{n=0} /^---$/ && n<2 {n++; next} n>=2' review-fast/SKILL.md
} > prompt.md

rm -f review-fast.zip
zip -rq review-fast.zip review-fast -x '*.DS_Store'
echo "Built prompt.md and review-fast.zip (description: ${#desc} chars)"

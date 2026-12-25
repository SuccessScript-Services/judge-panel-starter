#!/bin/bash
# Build Deliverables.zip after the recording:  bash scripts/make_deliverables.sh
#   input 1/            the repo as committed (the team's workflow)
#   final output 1/     the same repo with the workflow downloaded from n8n on camera
#   final output 2.csv  one row per answer, written by the workflow's Save list block
set -euo pipefail
cd "$(dirname "$0")/.."
FLOW="Judge panel.json"; CSV="final output 2.csv"
NEW="${1:-$(ls -t "$HOME/Downloads/Judge panel"*.json "$HOME/Downloads/Judge_panel"*.json 2>/dev/null | head -1 || true)}"
OUT="${OUT:-$HOME/Documents/Deliverables.zip}"; OLD="$(dirname "$OUT")/Deliverables-old"
[ -f "$CSV" ] || { echo "Missing '$CSV'. Run the workflow in n8n first."; exit 1; }
[ -n "$NEW" ] && [ -f "$NEW" ] || { echo "No downloaded workflow in Downloads. Use the ... menu > Export JSON in n8n."; exit 1; }
grep -q '"Vote value"' "$NEW" || { echo "'$NEW' is still the starting workflow."; exit 1; }
head -1 "$CSV" | grep -q approved_by || { echo "'$CSV' was not written by this workflow."; exit 1; }
WORK="$(mktemp -d)"; trap 'rm -rf "$WORK"' EXIT
D="$WORK/Deliverables"; mkdir -p "$D/input 1" "$D/final output 1"
git archive HEAD | tar -x -C "$D/input 1"; git archive HEAD | tar -x -C "$D/final output 1"
cp -p "$NEW" "$D/final output 1/$FLOW"; cp -p "$CSV" "$D/"
if [ -f "$OUT" ]; then mkdir -p "$OLD"; mv "$OUT" "$OLD/Deliverables-$(date +%Y%m%d-%H%M%S).zip"; fi
(cd "$WORK" && COPYFILE_DISABLE=1 zip -qrX "$OUT" Deliverables)
echo "used $NEW"; echo "wrote $OUT"; unzip -l "$OUT"

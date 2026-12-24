#!/usr/bin/env bash
# Regenerates the typed modules of one project from the CRD URLs in projects.json.
# Usage: scripts/regen.sh <project>
# Prerequisites: ct (with `ct gen crd`) and jq on PATH.
set -euo pipefail

K8S_IMPORT="github.com/cloudticon/k8s@v1.36.2"

if [[ $# -ne 1 ]]; then
  echo "usage: $0 <project>" >&2
  exit 2
fi
project="$1"

if ! command -v ct >/dev/null 2>&1; then
  echo "error: ct not found on PATH; install ct (https://github.com/cloudticon/ct) first" >&2
  exit 1
fi
if ! command -v jq >/dev/null 2>&1; then
  echo "error: jq not found on PATH; install jq first" >&2
  exit 1
fi

root="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$root"

if ! jq -e --arg p "$project" 'has($p)' projects.json >/dev/null; then
  echo "error: project \"$project\" is not listed in projects.json" >&2
  exit 1
fi

mapfile -t urls < <(jq -r --arg p "$project" '.[$p].crds[]' projects.json)
if [[ ${#urls[@]} -eq 0 ]]; then
  echo "error: project \"$project\" has no CRD URLs in projects.json" >&2
  exit 1
fi

ct gen crd "${urls[@]}" -o "$project" --import "$K8S_IMPORT"

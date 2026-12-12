#!/usr/bin/env bash
# Regenerate docs/data-project: the full data-project documentation pack (EKOS RFC 0292–0298) —
# the source estate from the EKOS project's ledger, the target, lineage, quality, governance and
# operations pages from pipeline/ (ekos-lakehouse's lakehouse-docs), composed into one tree with
# coverage, and the machine-readable twin in docs/data-project/_model/.
# Read-only on the project's ledger. Needs EKOS ≥ a14ca41f and ekos-lakehouse ≥ a788c8a (newer
# than the submodules, which pin the video run), and Python 3.11+ with lakehouse-docs' requirements.
#
#   scripts/data-project-docs.sh [project] [ekos-lakehouse checkout]
set -euo pipefail
here="$(cd "$(dirname "$0")/.." && pwd)"
project="${1:-idempiere}"
lakehouse="${2:-$here/src/ekos-lakehouse}"
work="$(mktemp -d)"
trap 'rm -r "$work"' EXIT
# EKOS RFC 0298: the code labels the ledger holds (`CO` Completed), since this pipeline was planned
# before its tests carried them.
ekos --project "$project" ekl "FIND Object WHERE kind = 'ModelTable' RETURN table_name, columns" \
  | python3 "$here/scripts/labels-from-ekl.py" > "$work/labels.json"
(cd "$lakehouse/tools/lakehouse-docs" &&
  python3 -m lakehouse_docs generate --project "$here/project" --config "$here/project/lakehouse-docs.toml" \
    --pipeline "$here/pipeline" --out "$work/lakehouse-docs" --evidence "$work/evidence" --labels "$work/labels.json")
ekos --project "$project" docs generate --layout data-project \
  --include lakehouse-docs="$work/lakehouse-docs" --output "$here/docs/data-project" --twin repo
ekos --project "$project" docs check --docs "$here/docs/data-project" --readability \
  --reader-eval "$here/project/reader-eval.yaml"

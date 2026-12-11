#!/usr/bin/env bash
# Regenerate docs/data-project: the full data-project documentation pack (EKOS RFC 0292–0297) —
# the source estate from the EKOS project's ledger, the target, lineage, quality, governance and
# operations pages from pipeline/ (ekos-lakehouse's lakehouse-docs), composed into one tree with
# coverage, and the machine-readable twin in docs/data-project/_model/.
# Read-only on the project's ledger. Needs EKOS ≥ b83de4fe and ekos-lakehouse ≥ b544d3e (newer
# than the submodules, which pin the video run), and Python 3.11+ with lakehouse-docs' requirements.
#
#   scripts/data-project-docs.sh [project] [ekos-lakehouse checkout]
set -euo pipefail
here="$(cd "$(dirname "$0")/.." && pwd)"
project="${1:-idempiere}"
lakehouse="${2:-$here/src/ekos-lakehouse}"
work="$(mktemp -d)"
trap 'rm -r "$work"' EXIT
(cd "$lakehouse/tools/lakehouse-docs" &&
  python3 -m lakehouse_docs generate --project "$here/project" --config "$here/project/lakehouse-docs.toml" \
    --pipeline "$here/pipeline" --out "$work/lakehouse-docs" --evidence "$work/evidence")
ekos --project "$project" docs generate --layout data-project \
  --include lakehouse-docs="$work/lakehouse-docs" --output "$here/docs/data-project" --twin repo
ekos --project "$project" docs check --docs "$here/docs/data-project"

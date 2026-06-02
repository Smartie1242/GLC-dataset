#!/usr/bin/env bash
set -euo pipefail

if [[ $# -lt 1 ]]; then
  echo "Usage: scripts/rebuild_balanced_glc.sh /path/to/resiliparse-research/code" >&2
  exit 1
fi

RSP_CODE_DIR="$1"
cd "$RSP_CODE_DIR"
python -m rsp.cli.balance_glc --input data/GLC --output data/GLC_balanced --seed 42

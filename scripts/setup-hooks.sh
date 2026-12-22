#!/usr/bin/env bash
# Points git at the committed hooks in scripts/hooks/ — no copying, so the
# hooks in your checkout are always the committed ones. Run once per clone:
#   bash scripts/setup-hooks.sh
# (git deliberately never activates repo hooks automatically: a cloned repo
# must not be able to run code on your machine without you asking.)
set -euo pipefail

ROOT="$(git rev-parse --show-toplevel)"
chmod +x "$ROOT"/scripts/hooks/*
git config core.hooksPath scripts/hooks

echo "core.hooksPath set to scripts/hooks — pre-push tripwire is live."

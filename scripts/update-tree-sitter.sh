#!/usr/bin/env bash
set -euo pipefail

REPO_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")"/.. && pwd)"
TREE_SITTER_DIR="$REPO_ROOT/extensions/buf-proto/syntaxes/tree-sitter-proto"
TMP_DIR="$(mktemp -d)"

cleanup() {
  rm -rf "$TMP_DIR"
}
trap cleanup EXIT

UPSTREAM_REPO="https://github.com/coder3101/tree-sitter-proto.git"

echo "Fetching tree-sitter-proto from $UPSTREAM_REPO"
if ! command -v git >/dev/null 2>&1; then
  echo "error: git is required to vendor tree-sitter grammar" >&2
  exit 1
fi

git clone --depth 1 "$UPSTREAM_REPO" "$TMP_DIR/repo"
rm -rf "$TMP_DIR/repo/.git"

mkdir -p "$TREE_SITTER_DIR"
find "$TREE_SITTER_DIR" -mindepth 1 -maxdepth 1 \
  ! -name queries \
  ! -name README.local.md \
  ! -name .gitignore \
  -exec rm -rf {} +

cp -R "$TMP_DIR/repo"/* "$TREE_SITTER_DIR"/

# Preserve local highlight overrides
if [ -d "$TREE_SITTER_DIR/queries" ]; then
  cp "${REPO_ROOT}/extensions/buf-proto/syntaxes/tree-sitter-proto/queries/highlights.buf.scm" "$TREE_SITTER_DIR/queries/highlights.buf.scm"
fi

# Restore repository-specific docs and ignore rules
cp "${REPO_ROOT}/extensions/buf-proto/syntaxes/tree-sitter-proto/.gitignore" "$TREE_SITTER_DIR/.gitignore"
cp "${REPO_ROOT}/extensions/buf-proto/syntaxes/tree-sitter-proto/README.local.md" "$TREE_SITTER_DIR/README.local.md"

if command -v npx >/dev/null 2>&1; then
  (cd "$TREE_SITTER_DIR" && npx tree-sitter generate)
else
  echo "warning: npx not found, skipping tree-sitter generate. Run manually after installing Node.js." >&2
fi

echo "Updated tree-sitter grammar in $TREE_SITTER_DIR"

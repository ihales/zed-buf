# Zed Buf Extension

This repository provides a Zed language extension that integrates the Buf CLI as a language server for Protocol Buffers files and vendors the `tree-sitter-proto` grammar with edition support.

## Contents

- `extensions/buf-proto`: The extension manifest and syntax assets.
- `scripts/update-tree-sitter.sh`: Helper to vendor or refresh the upstream tree-sitter grammar.

See `extensions/buf-proto/README.md` for usage instructions.

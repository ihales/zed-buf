# Buf Protocol Buffers for Zed

This extension wires Zed's language tooling to the [`buf`](https://buf.build) CLI so that Protocol Buffers files are powered by the Buf language server. It additionally prepares a Tree-sitter grammar with `edition` aware queries so that syntax highlighting stays in-sync with the most recent language evolution.

## Features

- Launches `buf lsp` automatically when Protocol Buffers files are opened.
- Adds folder roots for `buf.yaml`, `buf.gen.yaml`, and `buf.work.yaml` workspaces.
- Configures format-on-save via `buf format -` (you can disable in your user settings if undesired).
- Provides highlight queries that treat `edition` declarations and other Buf keywords as first-class syntax elements.

## Tree-sitter grammar

This repository vendors the [`tree-sitter-proto`](https://github.com/coder3101/tree-sitter-proto) grammar that includes edition support. To refresh the grammar run:

```sh
./scripts/update-tree-sitter.sh
```

The script fetches the upstream grammar sources and generates `src/parser.c`, `src/node-types.json`, and highlight queries expected by Zed. A Buf-specific query file (`queries/highlights.buf.scm`) is copied alongside the upstream highlights so that the new `edition` declarations are tokenised correctly. Because upstream downloads require network access, they are not executed automatically inside the CI environment.

## Language server requirements

Make sure the [`buf`](https://github.com/bufbuild/buf) CLI is available on your `$PATH`. The extension invokes `buf lsp`, so Buf 1.30 or newer is recommended for edition-aware features.

## Developing

1. Install Buf locally following the upstream installation guide.
2. Run `./scripts/update-tree-sitter.sh` to vendor the latest grammar (optional if already committed).
3. Symlink this repository into your Zed extensions directory (usually `~/.config/zed/extensions`) or use `zed --install-extension path/to/repo`.
4. Open a `.proto` file and confirm diagnostics, completion, and hover data is provided by the Buf LSP.

## License

See [LICENSE](../LICENSE).

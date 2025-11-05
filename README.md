# Protocol Buffers Extension for Zed

A Zed IDE extension that provides comprehensive Protocol Buffers support, including:

- 🎨 **Syntax Highlighting** with support for Proto2, Proto3, and Protocol Buffer Editions
- 🔧 **LSP Integration** using the buf LSP server
- 📝 **Code Intelligence** including auto-completion, diagnostics, and formatting
- 🌲 **Tree-sitter Grammar** with the latest editions support

## Prerequisites

Before using this extension, you need to install the buf CLI tool, which includes the buf LSP server:

### Installing buf

**macOS (Homebrew):**
```bash
brew install bufbuild/buf/buf
```

**Linux:**
```bash
# Binary install
curl -sSL "https://github.com/bufbuild/buf/releases/latest/download/buf-$(uname -s)-$(uname -m)" -o /usr/local/bin/buf
chmod +x /usr/local/bin/buf
```

**Windows:**
```powershell
# Using Scoop
scoop install buf
```

For other installation methods, see the [official buf documentation](https://buf.build/docs/installation).

Verify installation:
```bash
buf --version
```

## Installation

### From Zed Extensions Gallery

1. Open Zed
2. Press `Cmd+Shift+P` (macOS) or `Ctrl+Shift+P` (Linux/Windows)
3. Type "zed: extensions" and select it
4. Search for "Protocol Buffers"
5. Click "Install"

### Manual Installation (Development)

1. Clone this repository:
   ```bash
   git clone https://github.com/yourusername/zed-buf.git
   cd zed-buf
   ```

2. Build the extension:
   ```bash
   cargo build --release
   ```

3. Link the extension to Zed:
   ```bash
   mkdir -p ~/.config/zed/extensions
   ln -s $(pwd) ~/.config/zed/extensions/protobuf
   ```

4. Restart Zed

## Features

### Syntax Highlighting

The extension provides comprehensive syntax highlighting for:
- Keywords: `syntax`, `edition`, `package`, `message`, `enum`, `service`, `rpc`, etc.
- Types and identifiers
- Comments (line and block)
- String literals and numbers
- Brackets and punctuation

### Protocol Buffer Editions Support

This extension uses the [tree-sitter-proto](https://github.com/coder3101/tree-sitter-proto) grammar which supports:
- ✅ Proto2 syntax
- ✅ Proto3 syntax
- ✅ Protocol Buffer Editions (the new way of defining proto files)

Example of editions support:
```protobuf
edition = "2023";

package example;

message Person {
  string name = 1;
  int32 age = 2;
}
```

### LSP Features (via buf)

With the buf LSP server, you get:
- **Diagnostics**: Real-time error checking and linting
- **Auto-completion**: Intelligent code completion for messages, fields, and types
- **Go to Definition**: Navigate to message and enum definitions
- **Hover Information**: See type information and documentation
- **Formatting**: Auto-format your proto files
- **Breaking Change Detection**: buf's powerful breaking change detection

### Code Navigation

- **Outline View**: Navigate through messages, enums, services, and RPCs
- **Bracket Matching**: Automatic matching of brackets, braces, and angle brackets
- **Auto-indentation**: Smart indentation for proto file structures

## Configuration

### buf.yaml

To get the most out of the buf LSP, create a `buf.yaml` in your project root:

```yaml
version: v2
modules:
  - path: proto
lint:
  use:
    - STANDARD
breaking:
  use:
    - FILE
```

### Workspace Settings

You can customize proto file settings in Zed by adding to your `settings.json`:

```json
{
  "languages": {
    "Protocol Buffers": {
      "tab_size": 2,
      "hard_tabs": false,
      "format_on_save": "on"
    }
  }
}
```

## Troubleshooting

### LSP not starting

1. **Check buf installation:**
   ```bash
   which buf
   buf --version
   ```

2. **Check buf LSP:**
   ```bash
   buf lsp --help
   ```

3. **View Zed logs:**
   - Open Command Palette (`Cmd+Shift+P`)
   - Type "zed: open log"
   - Look for buf LSP related errors

### Syntax highlighting not working

1. Ensure the file has a `.proto` extension
2. Try restarting Zed
3. Check if the language is set to "Protocol Buffers" in the status bar

## Development

### Building from Source

```bash
# Install Rust if you haven't already
curl --proto '=https' --tlsv1.2 -sSf https://sh.rustup.rs | sh

# Build the extension
cargo build --release

# The compiled extension will be in target/release/
```

### Testing

Open a `.proto` file in Zed to test the extension. You can use this sample:

```protobuf
edition = "2023";

package example.v1;

// A simple person message
message Person {
  string name = 1;
  int32 age = 2;
  repeated string emails = 3;
}

service PersonService {
  rpc GetPerson(GetPersonRequest) returns (Person);
  rpc ListPersons(ListPersonsRequest) returns (ListPersonsResponse);
}
```

## Contributing

Contributions are welcome! Please feel free to submit a Pull Request.

## Resources

- [Zed Extension Documentation](https://zed.dev/docs/extensions)
- [buf Documentation](https://buf.build/docs)
- [buf LSP Documentation](https://buf.build/docs/editor-integration)
- [tree-sitter-proto](https://github.com/coder3101/tree-sitter-proto)
- [Protocol Buffers Documentation](https://protobuf.dev/)

## License

This extension is released under the same license as this repository. See LICENSE for details.

## Acknowledgments

- [buf](https://buf.build) for the excellent LSP server and tooling
- [coder3101/tree-sitter-proto](https://github.com/coder3101/tree-sitter-proto) for the tree-sitter grammar with editions support
- The Zed team for the extensible editor framework

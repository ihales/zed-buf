use zed_extension_api::{self as zed, Result, LanguageServerId, Command, Worktree};
use std::fs;

struct ProtobufExtension;

impl zed::Extension for ProtobufExtension {
    fn new() -> Self {
        Self
    }

    fn language_server_command(
        &mut self,
        language_server_id: &LanguageServerId,
        worktree: &Worktree,
    ) -> Result<Command> {
        // The buf LSP is part of the buf CLI tool
        // Users need to have buf installed: https://buf.build/docs/installation

        // Check if buf is available in PATH
        let buf_path = worktree
            .which("buf")
            .ok_or_else(|| "buf CLI not found in PATH. Please install buf from https://buf.build/docs/installation".to_string())?;

        Ok(Command {
            command: buf_path,
            args: vec!["lsp".to_string()],
            env: Default::default(),
        })
    }

    fn language_server_initialization_options(
        &mut self,
        language_server_id: &LanguageServerId,
        worktree: &Worktree,
    ) -> Result<Option<zed::serde_json::Value>> {
        // The buf LSP supports various initialization options
        // See: https://buf.build/docs/editor-integration
        Ok(Some(zed::serde_json::json!({
            // Enable all buf features
        })))
    }

    fn language_server_workspace_configuration(
        &mut self,
        language_server_id: &LanguageServerId,
        worktree: &Worktree,
    ) -> Result<Option<zed::serde_json::Value>> {
        Ok(Some(zed::serde_json::json!({
            // Workspace-specific configuration can go here
        })))
    }
}

zed::register_extension!(ProtobufExtension);

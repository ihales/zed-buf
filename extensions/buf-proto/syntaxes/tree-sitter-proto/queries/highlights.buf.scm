;; Minimal Buf-specific highlight tweaks.
;; The upstream tree-sitter-proto repository already ships comprehensive queries;
;; this file layers on additional matches for Buf edition syntax once the grammar
;; is vendored via scripts/update-tree-sitter.sh.

((identifier) @keyword (#eq? @keyword "edition"))
((identifier) @keyword (#eq? @keyword "editions"))

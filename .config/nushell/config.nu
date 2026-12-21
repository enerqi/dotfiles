# Nushell Environment Config File
#
# version = "0.111"

# =============================================
# Nushell Improved Config (2026 best practices)
# Minimal overrides + autoload + modules
# =============================================

# === Core Settings (only override what you need) ===
$env.config.show_banner = false
$env.config.rm.always_trash = true
$env.config.history = {
    file_format: "sqlite"
    max_size: 5_000_000
    sync_on_enter: true
    isolation: true
}
$env.config.edit_mode = "emacs"   # or "vi"
$env.config.cursor_shape = {
    emacs: "line"
    vi_insert: "line"
    vi_normal: "block"
}
$env.config.buffer_editor = ["subl", "-w"]   # or "code", "hx", "nvim", etc.

# Report cwd to the terminal via OSC 7 (nu defaults this off on Windows, using OSC 9;9 instead).
# Without it wezterm falls back to probing the shell process for its cwd on every tab-title /
# right-status update, which made input laggy.
$env.config.shell_integration.osc7 = true

# === Prompt: Starship (via autoload) ===
# The actual prompt logic is in autoload/starship.nu

# === Completions: Carapace (via autoload) ===
source ($nu.default-config-dir | path join "cache" "carapace" "init.nu")

# === Custom Modules (your own aliases, functions, etc.) ===
# Load everything from the modules directory
use ($nu.default-config-dir | path join "modules" "aliases.nu") *

# Optional: Load additional user autoload files if you create more
# (anything in ~/.config/nushell/autoload/ gets auto-sourced)

# Example custom command
# export def "git main" [] {
#     git checkout main
# }

# === Final tweaks ===
$env.config = ($env.config | update completions.external {
    enable: true
    max_results: 100
    completer: $carapace_completer  # defined by carapace init
})

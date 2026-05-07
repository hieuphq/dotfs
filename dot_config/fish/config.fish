# ==============================================================
# ~/.config/fish/config.fish — managed by chezmoi
# Edit source: chezmoi edit ~/.config/fish/config.fish
# ==============================================================

# --- XDG Base Directories ---
set -gx XDG_CONFIG_HOME $HOME/.config
set -gx XDG_DATA_HOME $HOME/.local/share
set -gx XDG_CACHE_HOME $HOME/.cache

# --- PATH ---
fish_add_path $HOME/.local/bin
fish_add_path $HOME/bin

# --- mise — version manager (node, python, go, ruby...) ---
if command -q mise
    mise activate fish | source
end

# --- zoxide — smarter cd ---
if command -q zoxide
    zoxide init fish --cmd cd | source
end

# --- fzf ---
if command -q fzf
    fzf --fish | source
end

# --- Starship prompt ---
if command -q starship
    starship init fish | source
end

# --- Local overrides (not tracked in git) ---
# Create ~/.config/fish/conf.d/local.fish for machine-specific config

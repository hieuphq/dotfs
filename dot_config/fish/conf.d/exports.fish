# ==============================================================
# exports.fish — environment variables
# Auto-loaded by fish on startup
# ==============================================================

# Editor
set -gx EDITOR vim
set -gx VISUAL vim

# Language
set -gx LANG en_US.UTF-8
set -gx LC_ALL en_US.UTF-8

# fzf
set -gx FZF_DEFAULT_OPTS "--height 40% --layout=reverse --border --info=inline"
set -gx FZF_DEFAULT_COMMAND "fd --type f --hidden --follow --exclude .git"
set -gx FZF_CTRL_T_COMMAND $FZF_DEFAULT_COMMAND

# bat
set -gx BAT_THEME "Monokai Extended"

# Homebrew (Apple Silicon)
if test -d /opt/homebrew
    fish_add_path /opt/homebrew/bin
    fish_add_path /opt/homebrew/sbin
end

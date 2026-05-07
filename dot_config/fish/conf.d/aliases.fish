# ==============================================================
# aliases.fish — command aliases
# Auto-loaded by fish on startup
# ==============================================================

# --- Navigation ---
alias .. "cd .."
alias ... "cd ../.."
alias .... "cd ../../.."
alias -- - "cd -"

# --- Modern CLI replacements ---
if command -q eza
    alias ls "eza --icons --group-directories-first"
    alias ll "eza -la --icons --git --group-directories-first"
    alias lt "eza --tree --level=2 --icons --git-ignore"
    alias la "eza -a --icons"
end

if command -q bat
    alias cat "bat --pager=never"
    alias less "bat"
end

if command -q fd
    alias find fd
end

if command -q rg
    alias grep rg
end

# --- Git ---
alias g git
alias gs "git status -s"
alias ga "git add"
alias gaa "git add --all"
alias gc "git commit"
alias gcm "git commit -m"
alias gp "git push"
alias gpl "git pull"
alias gco "git checkout"
alias gbr "git branch"
alias glog "git log --oneline --graph --decorate --all"
alias gdiff "git diff"

# --- Dotfiles (chezmoi shortcuts) ---
alias dot chezmoi
alias dots "chezmoi status"
alias dota "chezmoi apply"
alias dotd "chezmoi diff"
alias dote "chezmoi edit"

# --- Utilities ---
alias reload "source ~/.config/fish/config.fish && echo 'fish config reloaded'"
alias myip "curl -s ifconfig.me && echo"
alias ports "lsof -i -P -n | grep LISTEN"
alias flush-dns "sudo dscacheutil -flushcache && sudo killall -HUP mDNSResponder"
alias path "echo $PATH | tr ' ' '\n'"

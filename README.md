# dotfiles

![macOS](https://img.shields.io/badge/macOS-Apple%20Silicon-000?logo=apple&logoColor=white)
![Fish](https://img.shields.io/badge/Fish-Shell-4AAE46?logo=gnubash&logoColor=white)
![chezmoi](https://img.shields.io/badge/chezmoi-Managed-blue)
![mise](https://img.shields.io/badge/mise-Runtimes-green)

Personal macOS dotfiles managed with [chezmoi](https://www.chezmoi.io/).
Shell: [fish](https://fishshell.com/) + [starship](https://starship.rs/).
Language runtimes (Node, Python, Go...) managed with [mise](https://mise.jdx.dev/).

## Quick start

**New Mac — full setup (Homebrew + tools + dotfiles):**
```bash
git clone https://github.com/hieuphan/dotfs ~/dotfiles
cd ~/dotfiles && ./install.sh
```

**Config only — skip Homebrew and packages:**
```bash
./install.sh --config-only
```

**Dry run — preview changes without applying:**
```bash
./install.sh --check
```

## Day-to-day

After setup, use `/dotfiles-sync` in Claude Code to sync changes.

Or manually:
```fish
chezmoi status        # see what has drifted
chezmoi diff          # see the exact diff
chezmoi apply         # apply repo → machine
chezmoi add ~/.config/fish/config.fish  # track a changed file
```

Shortcut aliases (from `aliases.fish`):
```fish
dots    # chezmoi status
dotd    # chezmoi diff
dota    # chezmoi apply
dote    # chezmoi edit
```

## Adding language runtimes (mise)

```fish
mise use --global node@lts      # install and set as global
mise use --global python@3.13
mise install                    # install everything in config.toml
mise ls                         # list installed runtimes
```

## Structure

```
dotfiles/
├── install.sh                          # one-command Mac bootstrap
├── Brewfile                            # all CLI tools and apps
├── scripts/
│   └── macos.sh                        # macOS system defaults
├── docs/
│   └── sync-log.md                     # auto-updated sync history
├── dot_gitconfig.tmpl                  → ~/.gitconfig
├── dot_gitignore_global                → ~/.gitignore_global
├── dot_config/
│   ├── fish/
│   │   ├── config.fish                 → ~/.config/fish/config.fish
│   │   ├── conf.d/
│   │   │   ├── exports.fish            # environment variables
│   │   │   └── aliases.fish            # aliases
│   │   └── functions/
│   │       ├── mkcd.fish
│   │       ├── extract.fish
│   │       └── gi.fish
│   └── mise/
│       └── config.toml                 → ~/.config/mise/config.toml
└── dot_claude/
    └── commands/
        └── dotfiles-sync.md            → ~/.claude/commands/dotfiles-sync.md
```

## Syncing future changes

Open Claude Code from any directory and run `/dotfiles-sync`.
Claude will scan for drift, ask for confirmation, commit, and push.

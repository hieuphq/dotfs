# /dotfiles-sync

Scan this machine for dotfile drift and sync changes to the repo.

## Step 1 — Detect drift

Run the following commands to scan:

```bash
# 1a. Config files changed on disk but not yet in repo
chezmoi status

# 1b. Brew formulae installed but not in Brewfile
comm -23 <(brew list --formula | sort) <(grep '^brew ' ~/dotfiles/Brewfile | sed 's/brew "\(.*\)".*/\1/' | sort)

# 1c. Brew casks installed but not in Brewfile
comm -23 <(brew list --cask | sort) <(grep '^cask ' ~/dotfiles/Brewfile | sed 's/cask "\(.*\)".*/\1/' | sort)

# 1d. mise runtimes currently active
mise ls

# 1e. New fish functions not yet tracked
ls ~/.config/fish/functions/

# 1f. New directories in ~/.config not yet tracked
ls ~/.config/
```

## Step 2 — Report and confirm

Present findings in this format:

```
Dotfiles sync report @ [hostname]  [YYYY-MM-DD]
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

Config drift:
  • ~/.zshrc — modified
  • [other files if any]

New Brew packages (not in Brewfile):
  • formula: [name]
  • cask: [name]

mise runtimes not in config.toml:
  • [runtime@version]

Untracked config dirs:
  • ~/.config/[new folder]
```

For each item, ask: **"Add to dotfiles? (yes / skip / local)"**
- `yes`   — add to repo
- `skip`  — ignore for now
- `local` — keep on this machine only (not committed)

## Step 3 — Apply changes

**Drifted config file:**
```bash
chezmoi re-add ~/.zshrc
# or for a new file:
chezmoi add ~/.config/[tool]
```

**New Brew formula:**
```bash
# Append to Brewfile in the repo source
echo 'brew "[name]"' >> $(chezmoi source-path)/Brewfile
```

**New Brew cask:**
```bash
echo 'cask "[name]"' >> $(chezmoi source-path)/Brewfile
```

**New mise runtime:**
```bash
# Uncomment or add the entry in dot_config/mise/config.toml
```

## Step 4 — Commit

```bash
cd $(chezmoi source-path)
git add -A
git commit -m "sync: [short description] @ $(hostname) $(date +%Y-%m-%d)"
```

## Step 5 — Update sync log

Append an entry to `docs/sync-log.md`:

```markdown
## [YYYY-MM-DD] @ [hostname]

**Added:**
- [list]

**Updated:**
- [list]

**Skipped:**
- [list]
```

## Step 6 — Push

Ask: **"Push to GitHub?"**

If yes:
```bash
git push origin main
```

## Important rules

- **Never add files containing secrets** (API keys, passwords, tokens). If detected, warn the user and suggest using `~/.config/fish/conf.d/local.fish` instead.
- `local.fish` and `.gitconfig.local` are gitignored — use them for machine-specific config that should not be shared.
- When unsure whether a file should be tracked, default to `skip` and ask the user.

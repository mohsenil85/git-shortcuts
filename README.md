# git-shortcuts

Portable git shortcuts for zsh.

## Setup

```bash
git clone https://github.com/mohsenil85/git-shortcuts.git ~/git-shortcuts
```

Add to your `.zshrc`:

```bash
source ~/git-shortcuts/git-shortcuts.zsh
```

## Commands

| Command | Action |
|---------|--------|
| `g` | `git` |
| `co <branch>` | fetch + checkout |
| `cob <branch>` | checkout -b |
| `cod` | checkout default branch (auto-detects dev/main/master) |
| `ga` | `git add` |
| `gap` | `git add -p` |
| `gc` | `git commit` |
| `gac` | add all + commit |
| `gacp [msg]` | add all + commit + push (optional inline message) |
| `gp` | `git push` |
| `gf` | `git fetch` |
| `push` | push current branch to origin |
| `pull` | pull current branch from origin |
| `gundo` | undo last commit, keep changes staged |
| `gd` | `git diff` |
| `gr` | `git rebase` |
| `gs` | `git stash` |
| `s` | `git status` |
| `glog` | `git log --oneline --graph` |
| `lg` | lazygit |

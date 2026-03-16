# git-shortcuts.zsh
# Portable git shortcuts — source from .zshrc

# Smart default branch detection (checks origin/HEAD, then probes common names)
_git_default_branch() {
  local branch=$(git symbolic-ref refs/remotes/origin/HEAD 2>/dev/null | sed 's@^refs/remotes/origin/@@')
  if [ -z "$branch" ]; then
    for b in dev develop development main master; do
      git show-ref --verify --quiet "refs/heads/$b" 2>/dev/null && branch=$b && break
    done
  fi
  echo "${branch:-main}"
}

# Checkout
alias g='git'
co() { git fetch && git checkout "$1" }
cob() { git checkout -b "$1" }
cod() { git checkout "$(_git_default_branch)" }

# Stage
alias ga='git add'
alias gap='git add -p'

# Commit
alias gc='git commit'
gac() { git add --all && git commit }
gacp() {
  if [ -n "$1" ]; then
    git add --all && git commit -m "$1" && git push
  else
    git add --all && git commit && git push
  fi
}

# Push / Pull / Fetch
alias gp='git push'
alias gf='git fetch'
push() { git push origin "$(git rev-parse --abbrev-ref HEAD)" }
pull() { git pull origin "$(git rev-parse --abbrev-ref HEAD)" }

# Undo
alias gundo='git reset --soft HEAD~1'

# Diff / Rebase / Stash
alias gd='git diff'
alias gr='git rebase'
alias gs='git stash'

# Info
alias s='git status'
alias glog='git log --oneline --graph'
alias lg=lazygit

unalias gbr 2>/dev/null || true

git() {
  if [[ $# -eq 2 && $1 == checkout && $2 == main &&
    $(command git rev-parse --path-format=absolute --git-common-dir 2>/dev/null) == "$HOME/code/pmk-code/.git" ]]; then
    command git default
  else
    command git "$@"
  fi
}

gbr() {
  local branch

  branch=$(
    git for-each-ref \
      --sort=-committerdate \
      --format='%(refname:short)%09%(committerdate:relative)' \
      refs/heads/ |
    fzf \
      --ansi \
      --delimiter=$'\t' \
      --with-nth=1,2 \
      --prompt='branch> '
  )

  [[ -z "$branch" ]] && return

  branch="${branch%%$'\t'*}"
  git switch "$branch"
}

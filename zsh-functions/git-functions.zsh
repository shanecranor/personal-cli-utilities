unalias gbr 2>/dev/null || true

git() {
  local ref reply
  if [[ $# -eq 1 && $1 == push ]] &&
    ref=$(command git symbolic-ref -q HEAD 2>/dev/null) &&
    [[ -z "$(command git for-each-ref --format='%(upstream)' "$ref")" ]]; then
    if [[ ! -t 0 ]] || ! read -r "reply?Publish ${ref#refs/heads/} and set its upstream? [y/N] " ||
      [[ ${reply:l} != y && ${reply:l} != yes ]]; then
      echo "Push cancelled." >&2
      return 1
    fi

    # Let Git choose the remote and show its usual output for this push.
    command git -c push.autoSetupRemote=true push
    return $?
  fi

  command git "$@"
}

gbr() {
  local branch

  branch=$(
    git for-each-ref \
      --sort=-committerdate \
      --format='%(refname:lstrip=2)%09%(committerdate:relative)' \
      refs/heads/ |
    fzf \
      --ansi \
      --delimiter=$'\t' \
      --with-nth=1,2 \
      --preview='git log -8 --color=always --format="%C(yellow)%h%Creset %s %C(dim)%cr%Creset" refs/heads/{1} --' \
      --prompt='branch> '
  ) || return

  branch="${branch%%$'\t'*}"
  git switch "$branch"
}

gwcd() {
  local field root selection
  selection=$(
    git worktree list --porcelain -z |
    while IFS= read -r -d '' field; do
      case "$field" in
        'worktree '*) root=${field#worktree } ;;
        'branch refs/heads/'*) [[ -d "$root" ]] && printf '%s\t%s\n' "${field#branch refs/heads/}" "$root" ;;
        detached) [[ -d "$root" ]] && printf 'detached\t%s\n' "$root" ;;
      esac
    done |
    fzf --prompt='worktree> '
  ) || return

  cd -- "${selection#*$'\t'}"
}

# Keep the prompt responsive while Oh My Zsh loads.
if (( ! $+functions[omz] )); then
  instant_prompt="${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh"
  [[ -r "$instant_prompt" ]] && source "$instant_prompt"
  unset instant_prompt

  export ZSH="$HOME/.oh-my-zsh"
  ZSH_THEME="powerlevel10k/powerlevel10k"
  plugins=(git fzf zsh-autosuggestions zsh-syntax-highlighting)
  source "$ZSH/oh-my-zsh.sh"
else
  # An existing .zshrc may already have loaded Oh My Zsh.
  for plugin in fzf zsh-autosuggestions zsh-syntax-highlighting; do
    if (( ! ${plugins[(Ie)$plugin]} )); then
      omz plugin load "$plugin"
      plugins+=("$plugin")
    fi
  done
  unset plugin
fi

[[ -r "$HOME/.p10k.zsh" ]] && source "$HOME/.p10k.zsh"

# Avoid duplicate PATH entries when reloading the shell.
typeset -U path
path=("$HOME/.local/bin" $path)

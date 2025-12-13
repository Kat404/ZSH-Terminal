# Zsh Configuration
# ~/.zshrc
# Responsible for loading everything interactive with the shell session

# Enable Powerlevel10k instant prompt. Should stay close to the top of .zshrc.
# Initialization code that may require console input (password prompts, [y/n]
# confirmations, etc.) must go above this block; everything else may go below.
if [[ -r "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh" ]]; then
  source "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh"
fi

# Lazy-load for antidote and generate the static file only when necessary
#zsh_plugins=${ZDOTDIR:-$HOME}/.zsh_plugins
#if [[ ! ${zsh_plugins}.zsh -nt ${zsh_plugins}.txt ]]; then
#  (
#    source /path-to-antidote/antidote.zsh
#    antidote bundle <${zsh_plugins}.txt >${zsh_plugins}.zsh
#  )
#fi
#source ${zsh_plugins}.zsh

# Creates an awesome Zsh configuration using antidote plugins
source ${ZDOTDIR:-$HOME}/.antidote/antidote.zsh
antidote load

# Sources anything in .zshrc.d
for _rc in ${ZDOTDIR:-$HOME}/.zshrc.d/*.zsh; do
  # Ignores files with tilde
  if [[ $_rc:t != '~'* ]]; then
    source "$_rc"
  fi
done
unset _rc

# To customize prompt, run `p10k configure` or edit .p10k.zsh.
[[ ! -f ${ZDOTDIR:-$HOME}/.p10k.zsh ]] || source ${ZDOTDIR:-$HOME}/.p10k.zsh
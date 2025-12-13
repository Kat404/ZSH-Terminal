# Custom functions for Zsh.
# ~/.zshrc.d/functions.zsh
# The purpose of these functions is to give an experience similar to something more 'fish-like', simulating fish's 'prevd' and 'nextd'.

# Navigates to the previous directory in the history (dirstack) silently.
function gobk {
  cd -1 > /dev/null
}

# Navigates to the next directory in the history (dirstack) silently.
function gonx {
  cd +1 > /dev/null
}

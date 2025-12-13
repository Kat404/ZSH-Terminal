# Options to improve Zsh behavior
# ~/.zshrc.d/options.zsh

# Automatically adds directories to the history (dirstack) when using 'cd'
setopt AUTO_PUSHD

# Do not add duplicate directories to the stack consecutively
setopt PUSHD_IGNORE_DUPS

# Navigate through directory history silently (without printing the path)
setopt PUSHD_SILENT

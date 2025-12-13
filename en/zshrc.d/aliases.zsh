# Terminal Aliases
# ~/.zshrc.d/aliases.zsh

# =============================================
# 1.          SYSTEM COMMANDS
# =============================================
# System update and basic utilities
# alias update='sudo apt update && sudo apt upgrade -y && flatpak update' # <-- Update entire system (APT) including Flatpaks
# alias update='sudo apt update && sudo apt upgrade -y'                   # <-- Update entire system (APT)
# alias update='sudo dnf update -y'                                       # <-- Update entire system (DNF)
# alias update='sudo dnf update -y && flatpak update'                     # <-- Update entire system (DNF) including Flatpaks
# alias update='paru -Syu && flatpak update'                              # <-- Update entire system including AUR (using Paru) and Flatpak
# alias update='sudo pacman -Syu && flatpak update'                       # <-- Update entire system (excluding AUR) including Flatpak
alias cleanup='sudo pacman -Rns (pacman -Qtdq)'  # <-- Clean up orphan packages in Arch Linux
alias fsh='fastfetch'                            # <-- Fewer letters = More speed
alias go='cd'                                    # <-- English naming
alias dirs='yazi'                                # <-- Greater consistency on yazi function, typing speed is prioritized
alias cls='clear'                                # <-- Fewer letters = More speed

# =============================================
# 2.        DIRECTORY NAVIGATION
# =============================================
# Commands to move between directories
alias go='cd'                    # <-- English naming
alias dirs='yazi'                # <-- Greater consistency on yazi function, typing speed is prioritized
alias ..='cd ..'                 # <-- Go up one directory level
alias ...='cd ../..'             # <-- Go up two directory levels
alias ....='cd ../../..'         # <-- Go up three directory levels
alias .....='cd ../../../..'     # <-- Go up four directory levels
alias ......='cd ../../../../..' # <-- Go up five directory levels

# =============================================
# 3.           LS COMMANDS
# =============================================
# Priority is given to providing an out-of-the-box experience with a good range of 'ls' commands, customize to your personal taste
alias ll='ls -lh --color' # <-- Detailed listing with readable size
alias l='ls -CFA --color' # <-- Column listing with type indicators
# Want a better experience changing directories? Try 'eza!'
# Visit https://github.com/eza-community/eza/blob/main/INSTALL.md to see installation instructions for your Linux distribution.
# alias l='eza --classify=auto --color=always --group-directories-first --sort=extension -A --icons' # <-- List files with eza (basic format)
# alias la='eza -a --color=always --group-directories-first --icons'                                 # <-- List files including hidden ones with eza
# alias ll='eza -l --color=always --group-directories-first --icons'                                 # <-- Detailed listing with eza
# alias l.="eza -a | grep -e '^\.'"                                                                  # <-- Show only hidden files with eza

# =============================================
# 4.     TOOLS AND SHORTCUTS
# =============================================
# Quick access to external tools
# alias icat='kitten icat'         # <-- Fast and native image viewer using Kitty terminal
# alias lock='i3lock-fancy -g -p'  # <-- Lock screen aesthetically and beautifully, only works with i3lock installed
# alias tub='pipes-rs'             # <-- Fantastic and attractive pipe generation (using Pipes-RS) in the terminal
# alias lg='lazygit'               # <-- Quick and shortened use of git 'lazy'
alias py='python3'                 # <-- Quick/shortened use for Python 3

# =============================================
# 5.          FILE HANDLING
# =============================================
# Commands for file manipulation
alias untar='tar -xf'    # <-- Shortcut for tar command, following 'unzip' example for '.zip' files
alias tarnow='tar -acf ' # <-- Create compressed tar file (example: tarnow archive.tar.gz directory/)
alias ungz="gunzip -k"   # <-- Decompress .gz files keeping the original
alias wget='wget -c '    # <-- Continue interrupted downloads automatically

# =============================================
# 6.                 GIT
# =============================================
# Aliases/shortcuts for a smoother workflow using git 
alias gi='git init'               # <-- Initialize a new Git repository
alias gs='git status'             # <-- View repository status
alias ga='git add'                # <-- Add files to staging
alias gaa='git add --all'         # <-- Add all files to staging
alias gc='git commit'             # <-- Make commit with message
alias glo='git log --oneline'     # <-- View commit history in one line
alias glo5='git log --oneline -5' # <-- View last 5 commits in one line
alias gco='git checkout'          # <-- Change branch or version
alias gbr='git branch'            # <-- List, create or delete branches
alias gp='git push'               # <-- Upload changes to remote repository
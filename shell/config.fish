# ═══════════════════════════════════════════════════════════
# Fish Shell Configuration
# For: CachyOS + KDE Plasma + Fish
# Author: samuraidontcry
# Last Updated: 2026-02
# ═══════════════════════════════════════════════════════════

# === CachyOS defaults ===
source /usr/share/cachyos-fish-config/cachyos-config.fish

# ═══════════════════════════════════════════════════════════
# Environment Variables
# ═══════════════════════════════════════════════════════════
set -x EDITOR vim
set -x VISUAL vim
set -x BROWSER librewolf

# ═══════════════════════════════════════════════════════════
# Aliases: System
# ═══════════════════════════════════════════════════════════
alias up-clean="sudo pacman -Syu && sudo paccache -rk2 && yay -Sc --noconfirm 2>/dev/null"
alias update="sudo pacman -Syu"
alias upgrade="sudo pacman -Syu"
alias cleanup="sudo paccache -rk2"
alias sysclean="sudo pacman -Rns (pacman -Qtdq) 2>/dev/null"

# ═══════════════════════════════════════════════════════════
# Aliases: Git
# ═══════════════════════════════════════════════════════════
alias g='git'
alias gs='git status'
alias ga='git add'
alias gc='git commit'
alias gco='git checkout'
alias gb='git branch'
alias gl='git log --oneline --graph --decorate'
alias gp='git push'
alias gpl='git pull'
alias gd='git diff'
alias gca='git commit --amend'

# ═══════════════════════════════════════════════════════════
# Aliases: Development
# ═══════════════════════════════════════════════════════════
alias dotfiles='cd ~/dotfiles && vim'
alias projects='cd ~/Projects'
alias cargo-clean='cargo clean && echo "Cargo cache cleaned"'

# ═══════════════════════════════════════════════════════════
# Aliases: Utilities
# ═══════════════════════════════════════════════════════════
alias ll='eza -lah --git --icons'
alias ls='eza --icons'
alias la='eza -A --icons'
alias tree='eza --tree --icons'
alias cat='bat'
alias grep='grep --color=auto'
alias diff='diff --color=auto'
alias mkdir='mkdir -pv'

# ═══════════════════════════════════════════════════════════
# SSH Agent Auto-Start (for JaCarta)
# ═══════════════════════════════════════════════════════════
if not set -q SSH_AUTH_SOCK
    ssh-agent -c | source
end

# ═══════════════════════════════════════════════════════════
# End of config
# ═══════════════════════════════════════════════════════════

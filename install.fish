#!/usr/bin/env fish
# ═══════════════════════════════════════════════════════════
# Dotfiles Installation Script
# For: CachyOS + KDE Plasma + Fish + Alacritty + VSCodium
# Author: samuraidontcry
# Last Updated: 2026-02
# ═══════════════════════════════════════════════════════════

set -l DOTFILES_DIR (realpath (dirname (status -f)))
set -l HOME_DIR $HOME

echo ""
echo "╔══════════════════════════════════════════════════════════╗"
echo "║  🔧 Dotfiles Installation for CachyOS                   ║"
echo "╚══════════════════════════════════════════════════════════╝"
echo ""
echo "📁 Source: $DOTFILES_DIR"
echo " Target: $HOME_DIR"
echo ""

# ═══════════════════════════════════════════════════════════
# Shell (Fish)
# ═══════════════════════════════════════════════════════════
echo "🐚 Настройка Fish shell..."
mkdir -p $HOME_DIR/.config/fish
ln -sf $DOTFILES_DIR/shell/config.fish $HOME_DIR/.config/fish/config.fish

if test -d $DOTFILES_DIR/shell/conf.d
    ln -sf $DOTFILES_DIR/shell/conf.d $HOME_DIR/.config/fish/conf.d
end

if test -d $DOTFILES_DIR/shell/functions
    ln -sf $DOTFILES_DIR/shell/functions $HOME_DIR/.config/fish/functions
end

# ═══════════════════════════════════════════════════════════
# Terminal (Alacritty)
# ═══════════════════════════════════════════════════════════
echo "🪟 Настройка Alacritty..."
mkdir -p $HOME_DIR/.config/alacritty
ln -sf $DOTFILES_DIR/terminal/alacritty.toml $HOME_DIR/.config/alacritty/alacritty.toml

# ═══════════════════════════════════════════════════════════
# Editors
# ═══════════════════════════════════════════════════════════
echo "✏️  Настройка редакторов..."

# Vim (минималистичный)
if test -f $DOTFILES_DIR/editors/vim/vimrc
    ln -sf $DOTFILES_DIR/editors/vim/vimrc $HOME_DIR/.vimrc
end

# VSCodium (опционально, если не используете синхронизацию)
# if test -f $DOTFILES_DIR/editors/vscodium/settings.json
#     mkdir -p $HOME_DIR/.config/VSCodium/User
#     ln -sf $DOTFILES_DIR/editors/vscodium/settings.json $HOME_DIR/.config/VSCodium/User/settings.json
# end

# ═══════════════════════════════════════════════════════════
# Dev Tools
# ═══════════════════════════════════════════════════════════
echo "🔧 Настройка dev-инструментов..."

# Git config
if test -f $DOTFILES_DIR/dev/git/config
    mkdir -p $HOME_DIR/.config/git
    ln -sf $DOTFILES_DIR/dev/git/config $HOME_DIR/.config/git/config
end

# Git ignore global
if test -f $DOTFILES_DIR/dev/git/ignore
    ln -sf $DOTFILES_DIR/dev/git/ignore $HOME_DIR/.config/git/ignore
    git config --global core.excludesfile $HOME_DIR/.config/git/ignore
end

# Rust/Cargo config
if test -f $DOTFILES_DIR/dev/rust/config.toml
    mkdir -p $HOME_DIR/.cargo
    ln -sf $DOTFILES_DIR/dev/rust/config.toml $HOME_DIR/.cargo/config.toml
end

# ═══════════════════════════════════════════════════════════
# Apps
# ═══════════════════════════════════════════════════════════
echo "📦 Настройка приложений..."

# Librewolf overrides
if test -f $DOTFILES_DIR/apps/librewolf/librewolf.overrides.cfg
    mkdir -p $HOME_DIR/.librewolf
    ln -sf $DOTFILES_DIR/apps/librewolf/librewolf.overrides.cfg $HOME_DIR/.librewolf/librewolf.overrides.cfg
end

# Fastfetch config
if test -f $DOTFILES_DIR/apps/fastfetch/config.jsonc
    mkdir -p $HOME_DIR/.config/fastfetch
    ln -sf $DOTFILES_DIR/apps/fastfetch/config.jsonc $HOME_DIR/.config/fastfetch/config.jsonc
end

# ═══════════════════════════════════════════════════════════
# Scripts
# ═══════════════════════════════════════════════════════════
echo "📜 Настройка скриптов..."
mkdir -p $HOME_DIR/bin

for file in $DOTFILES_DIR/scripts/*.fish
    if test -f $file
        ln -sf $file $HOME_DIR/bin/(basename $file)
    end
end

# ═══════════════════════════════════════════════════════════
# Финал
# ═══════════════════════════════════════════════════════════
echo ""
echo "╔══════════════════════════════════════════════════════════╗"
echo "║  ✅ Установка завершена!                                 ║"
echo "╚══════════════════════════════════════════════════════════╝"
echo ""
echo "💡 Следующие шаги:"
echo "   1. Перезапустите Fish: exec fish"
echo "   2. Перезапустите Alacritty для применения темы"
echo "   3. Проверьте симлинки: ls -la ~/.config/fish/"
echo ""
echo "🔐 Примечание:"
echo "   - Git config требует ручной настройки user.name/email"
echo "   - SSH-ключи и секреты не включены в репозиторий"
echo ""

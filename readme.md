# 👋 Dotfiles — samuraidontcry's CachyOS Setup

> 🖥️ **OS**: CachyOS (Arch-based) + KDE Plasma  
> 🐚 **Shell**: Fish + Alacritty (Rose Pine theme)  
> ✏️ **Editors**: vim (terminal), VSCodium (Wayland)  
> 🦀 **Dev**: Rust, Podman, Git  
> 🔐 **Auth**: JaCarta PKCS#11 + SSH  

## 📁 Структура

~/dotfiles/
├── .gitignore
├── .gitattributes
├── README.md
├── install.fish
│
├── shell/
│   ├── config.fish              # Только алиасы и переменные
│   ├── conf.d/                  # Автозагружаемые конфиги
│   │   └── ssh-agent.fish       # Опционально: автозапуск ssh-agent
│
│
├── terminal/
│   └── alacritty.toml
│
├── editors/
│   ├── vim/
│   │   └── vimrc
│   └── vscodium/
│       └── settings.json
│
├── dev/
│   ├── git/
│   │   ├── config
│   │   └── ignore
│   └── rust/
│       └── config.toml
│
└── apps/
    ├── librewolf/
    │   └── librewolf.overrides.cfg
    └── fastfetch/
        └── config.jsonc

## 🚀 Быстрая установка

```fish
# 1. Клонируйте репозиторий
git clone git@github.com:samuraidontcry/dotfiles.git ~/dotfiles
cd ~/dotfiles

# 2. Запустите установщик
fish install.fish

# 3. Перезапустите shell
exec fish

⚙️ Требования

    CachyOS / Arch Linux
    Fish shell (sudo pacman -S fish)
    Alacritty (sudo pacman -S alacritty)
    JetBrains Mono font (для терминала)

🔐 Безопасность

    Никогда не коммитьте приватные ключи, токены или пароли
    SSH-аутентификация через JaCarta PKCS#11
    Секреты храните в менеджере паролей

🔄 Обновление dotfiles

cd ~/dotfiles
git pull
fish install.fish  # применит изменения

Managed with ❤️ via Git • Last updated: 2026-02
Author: samuraidontcry

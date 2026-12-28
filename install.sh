#!/bin/zsh
# Restore this terminal setup. Existing files are moved to a backup folder first.
set -e
SRC=${0:A:h}
BACKUP=$HOME/.dotfiles-backup-$(date +%Y%m%d-%H%M%S)
mkdir -p $BACKUP

command -v brew >/dev/null || { echo "Install Homebrew first: https://brew.sh"; exit 1; }
brew bundle --file=$SRC/Brewfile

[[ -d ~/.oh-my-zsh ]] || git clone --depth=1 https://github.com/ohmyzsh/ohmyzsh.git ~/.oh-my-zsh
clone() { [[ -d $2 ]] || git clone --depth=1 $1 $2; }
C=~/.oh-my-zsh/custom
clone https://github.com/romkatv/powerlevel10k.git $C/themes/powerlevel10k
clone https://github.com/zsh-users/zsh-autosuggestions.git $C/plugins/zsh-autosuggestions
clone https://github.com/zsh-users/zsh-syntax-highlighting.git $C/plugins/zsh-syntax-highlighting

for f in .zshrc .zprofile .p10k.zsh .dracula.zsh .gitconfig; do
  [[ -e ~/$f ]] && mv ~/$f $BACKUP/
  cp $SRC/home/$f ~/$f
done

mkdir -p ~/Library/Fonts && cp $SRC/fonts/*.ttf ~/Library/Fonts/

mkdir -p ~/.config
[[ -e ~/.config/nvim ]] && mv ~/.config/nvim $BACKUP/nvim
cp -R $SRC/nvim ~/.config/nvim

P="$HOME/Library/Application Support/iTerm2/DynamicProfiles"
mkdir -p $P && cp $SRC/iterm2/dracula.json $P/

mkdir -p ~/.claude/themes
[[ -e ~/.claude/themes/dracula.json ]] && mv ~/.claude/themes/dracula.json $BACKUP/claude-dracula.json
cp $SRC/claude/themes/dracula.json ~/.claude/themes/

# The study-session command in .zshrc starts here
mkdir -p ~/dev/manuelr/study

echo "Done. Backup of previous files: $BACKUP"
echo "Set your Git email: git config --global user.email you@example.com"

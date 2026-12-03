#!/bin/bash

set -e

echo "1. Installing required packages..."
sudo apt update && sudo apt upgrade 
sudo apt install -y zsh git curl

echo "2. Install OMZ"
if [ ! -d "$HOME/.oh-my-zsh" ]; then
    sh -c "$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)" "" --unattended
fi

echo "3. Setting plugin directory..."
ZSH_CUSTOM="$HOME/.oh-my-zsh/custom"

echo "4. Installing zsh-autosuggestions..."
if [ ! -d "$ZSH_CUSTOM/plugins/zsh-autosuggestions" ]; then
	git clone https://github.com/zsh-users/zsh-autosuggestions.git $ZSH_CUSTOM/plugins/zsh-autosuggestions
fi

echo "5. Installing zsh-syntax-highlighting..."
if [ ! -d "$ZSH_CUSTOM/plugins/zsh-syntax-highlighting" ]; then
	git clone https://github.com/zsh-users/zsh-syntax-highlighting.git $ZSH_CUSTOM/plugins/zsh-syntax-highlighting
fi

echo "6. Configuring .zshrc..."
cp ~/.zshrc ~/.zshrc

sed -i 's/^ZSH_THEME=.*/ZSH_THEME="agnoster"/' ~/.zshrc
sed -i 's/^plugins=.*/plugins=(git zsh-autosuggestions zsh-syntax-highlighting)/' ~/.zshrc


echo "7. Changing default shell to Zsh..."
sudo chsh -s "$(command -v zsh)" "$(whoami)"

echo "Zsh setup completed successfully!"
echo "Please log out and log back in."
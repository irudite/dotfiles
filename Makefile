DPL := echo "y" | sudo pacman -S # Download packages on Arch-based Linux 
LK := ln -svfn                   # Link config directories/files
GHOSTTY_MAC := "$(HOME)/Library/Application Support/com.mitchellh.ghostty"

.PHONY: zsh linux_packages mac_packages yay link

all_linux: zsh linux_packages link
	echo "Finished Linux setup"

all_mac: mac_packages link
	echo "Finished MacOS setup"

zsh:
	echo "---------------------------------------------------------------------"
	echo "Installing zsh..."
	$(DPL) zsh
	chsh -s $(which zsh)
	echo "---------------------------------------------------------------------"

yay:
	git clone https://aur.archlinux.org/yay-bin.git
	cd yay-bin
	makepkg -si

linux_packages: yay
	$(DPL) git base-devel neovim clang cmake gdb yay docker tmux
	$(DPL) nodejs npm jdk-openjdk python-pip
	$(DPL) unzip tree
	$(DPL) discord firefox
	yay -S spotify

mac_packages:
	brew bundle --file=~/dotfiles/Brewfile

link:
	mkdir -p ~/.config
	rm -rf ~/.config/nvim ~/.config/ghostty ~/.config/btop ~/.config/fastfetch
	rm -f ~/.gitconfig ~/.zshrc ~/.p10k.zsh
	# Ghostty on macOS also loads this file, which would override ~/.config/ghostty
	rm -f $(GHOSTTY_MAC)/config.ghostty $(GHOSTTY_MAC)/config
	$(LK) ~/dotfiles/nvim ~/.config/nvim
	$(LK) ~/dotfiles/ghostty ~/.config/ghostty
	$(LK) ~/dotfiles/btop ~/.config/btop
	$(LK) ~/dotfiles/fastfetch ~/.config/fastfetch
	$(LK) ~/dotfiles/.gitconfig ~/.gitconfig
	$(LK) ~/dotfiles/.zshrc ~/.zshrc
	$(LK) ~/dotfiles/.p10k.zsh ~/.p10k.zsh

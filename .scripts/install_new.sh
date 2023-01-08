#!/bin/bash

###############################################
##         git configuration
###############################################

function setup_git() {
	git config --global alias.dt difftool
	git config --global alias.co checkout
	git config --global alias.mt mergetool
	git config --global alias.ci commit
	git config --global alias.st status
	git config --global alias.s "status --untracked=no"
	git config --global alias.br branch
	git config --global alias.hist "log --pretty=format:'%h %ad | %s%d [%an]' --graph --date=short"
	git config --global push.default simple
	# Set neovim as difftool
	git config --global merge.tool vimdiff
	git config --global mergetool.vimdiff.path nvim
	git config --global merge.conflictstyle diff3
}

function initial_dotfiles() {
	# Add SSH Key
	eval "$(ssh-agent -s)"
	ssh-add ~/.ssh/id_ed25519

	git clone --bare git@github.com:fleer/dotfiles.git $HOME/.cfg
	function config {
		/usr/bin/git --git-dir=$HOME/.cfg/ --work-tree=$HOME $@
	}
	mkdir -p .config-backup
	config checkout
	if [ $? = 0 ]; then
		echo "Checked out config."
	else
		echo "Backing up pre-existing dot files."
		config checkout 2>&1 | egrep "\s+\." | awk {'print $1'} | xargs -I{} mv {} .config-backup/{}
	fi
	config checkout
	config config status.showUntrackedFiles no
}

function install_fonts() {

	if command -v fc-cache &>/dev/null; then
		echo -e "fontconfig is already installed\n"
	else
		if echo "$suPassword" | sudo -S sh -c "apt install -y fontconfig"; then
			echo -e "fontconfig Installed\n"
		else
			echo -e "Please install the following packages first, then try again: fontconfig \n" && exit
		fi
	fi
	# Create fonts folder
	mkdir ~/.fonts

	# INSTALL FONTS

	echo -e "Installing Nerd Fonts version of Hack, Roboto Mono, DejaVu Sans Mono, MesloLGF NF, Fira Code NF\n"

	wget -q --show-progress -N https://github.com/ryanoasis/nerd-fonts/raw/master/patched-fonts/Hack/Regular/complete/Hack%20Regular%20Nerd%20Font%20Complete.ttf -P ~/.fonts/
	wget -q --show-progress -N https://github.com/ryanoasis/nerd-fonts/raw/master/patched-fonts/RobotoMono/Regular/complete/Roboto%20Mono%20Nerd%20Font%20Complete.ttf -P ~/.fonts/
	wget -q --show-progress -N https://github.com/ryanoasis/nerd-fonts/raw/master/patched-fonts/DejaVuSansMono/Regular/complete/DejaVu%20Sans%20Mono%20Nerd%20Font%20Complete.ttf -P ~/.fonts/

	####################
	# MesloLGF NF
	####################
	wget -q --show-progress -N https://github.com/romkatv/powerlevel10k-media/raw/master/MesloLGS%20NF%20Regular.ttf -P ~/.fonts/
	wget -q --show-progress -N https://github.com/romkatv/powerlevel10k-media/raw/master/MesloLGS%20NF%20Bold.ttf -P ~/.fonts/
	wget -q --show-progress -N https://github.com/romkatv/powerlevel10k-media/raw/master/MesloLGS%20NF%20Italic.ttf -P ~/.fonts/
	wget -q --show-progress -N https://github.com/romkatv/powerlevel10k-media/raw/master/MesloLGS%20NF%20Bold%20Italic.ttf -P ~/.fonts/

	####################
	# Fira Code NF
	####################
	wget https://github.com/tonsky/FiraCode/releases/download/6.2/Fira_Code_v6.2.zip
	unzip Fira_Code_v6.2.zip -d FiraCode
	cp FiraCode/ttf/* ~/.fonts/
	rm -r FiraCode
	rm Fira_Code_v6.2.zip

	# Update font library
	fc-cache -f -v
}

function install_zsh() {
	if mv -n ~/.zshrc ~/.zshrc-backup-$(date +"%Y-%m-%d"); then # backup .zshrc
		echo -e "Backed up the current .zshrc to .zshrc-backup-date\n"
	fi

	echo -e "Installing oh-my-zsh\n"
	if [ -d ~/.oh-my-zsh ]; then
		echo -e "oh-my-zsh is already installed\n"
	else
		sh -c "$(wget https://raw.github.com/ohmyzsh/ohmyzsh/master/tools/install.sh -O -)"
	fi

	if [ -d ~/.oh-my-zsh/plugins/zsh-autosuggestions ]; then
		cd ~/.oh-my-zsh/plugins/zsh-autosuggestions && git pull
	else
		git clone --depth=1 https://github.com/zsh-users/zsh-autosuggestions ~/.oh-my-zsh/custom/plugins/zsh-autosuggestions
	fi

	if [ -d ~/.oh-my-zsh/custom/plugins/zsh-syntax-highlighting ]; then
		cd ~/.oh-my-zsh/custom/plugins/zsh-syntax-highlighting && git pull
	else
		git clone --depth=1 https://github.com/zsh-users/zsh-syntax-highlighting.git ~/.oh-my-zsh/custom/plugins/zsh-syntax-highlighting
	fi

	if [ -d ~/.oh-my-zsh/custom/plugins/zsh-completions ]; then
		cd ~/.oh-my-zsh/custom/plugins/zsh-completions && git pull
	else
		git clone --depth=1 https://github.com/zsh-users/zsh-completions ~/.oh-my-zsh/custom/plugins/zsh-completions
	fi

	if [ -d ~/.oh-my-zsh/custom/plugins/zsh-history-substring-search ]; then
		cd ~/.oh-my-zsh/custom/plugins/zsh-history-substring-search && git pull
	else
		git clone --depth=1 https://github.com/zsh-users/zsh-history-substring-search ~/.oh-my-zsh/custom/plugins/zsh-history-substring-search
	fi

	if [ -d ~/.oh-my-zsh/custom/themes/powerlevel10k ]; then
		cd ~/.oh-my-zsh/custom/themes/powerlevel10k && git pull
	else
		git clone --depth=1 https://github.com/romkatv/powerlevel10k.git ~/.oh-my-zsh/custom/themes/powerlevel10k
	fi

	if command -v fzf &>/dev/null; then
		echo -e "fzf is already installed\n"
	else
		if sudo apt install -y fzf || sudo pacman -S fzf || sudo dnf install -y fzf || sudo yum install -y fzf || sudo brew install fzf || pkg install fzf; then
			echo -e "fzf Installed\n"
		else
			echo -e "Please install the following packages first, then try again: fzf\n" && exit
		fi
	fi

	if command -v rgrep &>/dev/null; then
		echo -e "ripgrep is already installed\n"
	else
		if sudo apt install -y ripgrep || sudo pacman -S ripgrep || sudo dnf install -y ripgrep || sudo yum install -y ripgrep || sudo brew install ripgrep || pkg install ripgrep; then
			echo -e "ripgrep Installed\n"
		else
			echo -e "Please install the following packages first, then try again: ripgrep\n" && exit
		fi
	fi

	if [ -d ~/.oh-my-zsh/custom/plugins/k ]; then
		cd ~/.oh-my-zsh/custom/plugins/k && git pull
	else
		git clone --depth 1 https://github.com/supercrabtree/k ~/.oh-my-zsh/custom/plugins/k
	fi

	# if [ -d ~/.config/marker ]; then
	#     cd ~/.config/marker && git pull
	# else
	#     git clone --depth 1 https://github.com/jotyGill/marker ~/.config/marker
	# fi

	# if ~/.config/marker/install.py; then
	#     echo -e "Installed Marker\n"
	# else
	#     echo -e "Marker Installation Had Issues\n"
	# fi

	# source ~/.zshrc
	echo -e "\nSudo access is needed to change default shell\n"

	# if chsh -s $(which zsh) && /bin/zsh -i -c 'omz update'; then
	if chsh -s $(which zsh); then
		echo -e "Installation Successful, exit terminal and enter a new session"
	else
		echo -e "Something is wrong"
	fi
	exit

}

###############################################
##         Execute Script
###############################################

function install_tools() {

	# Install usefull tools
	echo "$suPassword" | sudo -S sh -c "apt update && apt upgrade -q -y"

	if command -v lsb-release &>/dev/null && command -v zsh &>/dev/null && command -v git &>/dev/null && command -v wget &>/dev/null && command -v curl &>/dev/null && command -v unzip &>/dev/null; then
		echo -e "lsb-release, wget, curl, unzip, ZSH and Git are already installed\n"
	else
		if echo "$suPassword" | sudo -S sh -c "apt install -y lsb-release zsh git wget curl unzip"; then #|| sudo pacman -S zsh git wget curl unzip || sudo dnf install -y zsh git wget curl unzip || sudo yum install -y zsh git wget curl unzip || sudo brew install git zsh wget || pkg install git zsh wget ; then
			echo -e "lsb-release, wget, curl, unzip, zsh wget and git Installed\n"
		else
			echo -e "Please install the following packages first, then try again: lsb-release zsh git wget curl unzip \n" && exit
		fi
	fi

	if command -v neofetch &>/dev/null; then
		echo -e "neofetch is already installed\n"
	else
		if echo "$suPassword" | sudo -S sh -c "apt install -y neofetch"; then
			echo -e "neofetch Installed\n"
		else
			echo -e "Please install the following packages first, then try again: neofetch \n" && exit
		fi
	fi
}

function install_python() {
	if command -v python3 &>/dev/null; then
		echo -e "python is already installed\n"
	else
		if echo "$suPassword" | sudo -S sh -c "apt install -y python3-dev python3-pip python3-venv"; then
			echo -e "python Installed\n"
		else
			echo -e "Please install the following packages first, then try again: python \n" && exit
		fi
	fi
}


function install_miniconda() {
	if command -v conda &>/dev/null; then
		echo -e "conda is already installed\n"
	else
          wget https://repo.anaconda.com/miniconda/Miniconda3-latest-Linux-x86_64.sh -O ~/miniconda.sh
          bash ~/miniconda.sh -b -p $HOME/miniconda3
          rm ./miniconda.sh
          echo -e "conda is installed...\n"
	fi
}

function install_r() {
	if command -v R &>/dev/null; then
		echo -e "R is already installed\n"
	else
		if echo "$suPassword" | sudo -S sh -c "echo 'deb https://cloud.r-project.org/bin/linux/ubuntu $(lsb_release --codename --short)-cran40/' >> /etc/apt/sources.list"; then
			echo -e "R package added...\n"
			if echo "$suPassword" | sudo -S sh -c " wget -qO- https://cloud.r-project.org/bin/linux/ubuntu/marutter_pubkey.asc | tee -a /etc/apt/trusted.gpg.d/cran_ubuntu_key.asc"; then
				echo -e "GPG key added...\n"
			else
				echo -e "Erro: GPG key could not be added...\n" && exit
			fi

			if echo "$suPassword" | sudo -S sh -c "apt update && apt install -y r-base r-base-dev"; then
				echo -e "R installed...\n"
			else
				echo -e "Error: R could not be installed\n" && exit
			fi
		else
			echo -e "Error: R could not be installed\n" && exit
		fi
	fi
}

function install_neovim() {
	if command -v nvim &>/dev/null; then
		echo -e "nvim is already installed\n"
	else
		wget https://github.com/neovim/neovim/releases/download/stable/nvim-linux64.deb
		echo "$suPassword" | sudo -S sh -c "dpkg -i nvim-linux64.deb"
		rm nvim-linux64.deb
		echo "$suPassword" | sudo -S sh -c "apt install -y python3-neovim"
		if command -v nvim &>/dev/null; then
			echo -e "neovim Installed\n"
		else
			echo -e "Please install the following packages first, then try again: neovim \n" && exit
		fi
	fi
}

function install_nvm() {
	if command -v nvm &>/dev/null; then
		echo -e "nvm is already installed\n"
	else
		curl -o- https://raw.githubusercontent.com/nvm-sh/nvm/v0.39.3/install.sh | bash
		export NVM_DIR="$HOME/.nvm"
		[ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh"                   # This loads nvm
		[ -s "$NVM_DIR/bash_completion" ] && \. "$NVM_DIR/bash_completion" # This loads nvm bash_completion
		echo -e "nvm installed...\n"
	fi
	if command -v node &>/dev/null; then
		echo -e "node is already installed\n"
	else
		nvm ls-remote
		nvm install --lts
		nvm use --lts
		echo -e "node installed...\n"
	fi
}

function install_rust() {
	if command -v rustup &>/dev/null; then
		echo -e "rustup is already installed\n"
	else
		curl --proto '=https' --tlsv1.2 -sSf https://sh.rustup.rs | sh
		source "$HOME/.cargo/env"
		echo -e "rustup installed...\n"
	fi
}

function install_julia() {
	if command -v julia &>/dev/null; then
		echo -e "julia is already installed\n"
	else
                wget https://julialang-s3.julialang.org/bin/linux/x64/1.8/julia-1.8.4-linux-x86_64.tar.gz
                tar -xzvf julia-1.8.4-linux-x86_64.tar.gz
		echo "$suPassword" | sudo -S sh -c "cp -r julia-1.8.4 /opt/ && ln -s /opt/julia-1.8.4/bin/julia /usr/local/bin/julia"
		echo -e "julia installed...\n"
	fi
}

echo "Please enter your UNIX password:"
read -s suPassword
echo -e "\n"

# install_tools
# Setup git
#setup_git
# Setup Fonts
#install_fonts
# Setup zsh
#install_zsh
# Setup dotfiles
#initial_dotfiles
# install_python
# install_neovim
# install_r
#install_nvm
# install_rust
# install_julia
install_miniconda

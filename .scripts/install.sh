#!/bin/bash

# Setup git
# replace "config_type"
function setup_git() {
  git config --global alias.dt difftool;
  git config --global alias.co checkout;
  git config --global alias.mt mergetool;
  git config --global alias.ci commit;
  git config --global alias.st status;
  git config --global alias.s "status --untracked=no";
  git config --global alias.br branch;
  git config --global alias.hist "log --pretty=format:'%h %ad | %s%d [%an]' --graph --date=short";
  git config --global push.default simple;
  # Set neovim as difftool
  git config --global merge.tool vimdiff
  git config --global mergetool.vimdiff.path nvim
  git config --global merge.conflictstyle diff3
}

function setup_nvim() {
  # Install ltex language server
  mkdir -p $HOME/.local/bin
  curl -sL https://github.com/valentjn/ltex-ls/releases/download/15.0.0/ltex-ls-15.0.0-linux-x64.tar.gz | tar xvz -C $HOME/.local;
  ln -s "$HOME/.local/ltex-ls-15.0.0/bin/ltex-cli" $HOME/.local/bin/ltex-cli
  ln -s "$HOME/.local/ltex-ls-15.0.0/bin/ltex-ls" $HOME/.local/bin/ltex-ls

  # npm install -g pyright typescript typescript-language-server @angular/language-server @angular/language-service eslint_d prettier neovim tree-sitter tree-sitter-cli vscode-langservers-extracted
  npm install -g eslint_d prettier neovim
  # npm install -g sql-language-server;
  npm install -g nginxbeautifier
  npm install -g fixjson
  npm install -g shfmt;
  npm install -g yarn ;
  # Markdown
  npm install -g write-good;
  # npm install -g dockerfile-language-server-nodejs;
  # yarn global add yaml-language-server;

  which go &> /dev/null
  if [[ "$?" == 1 ]]; then
    printf "\t\033[41mPlease install go\033[0m"
  else
    # efm language server
    # go install github.com/mattn/efm-langserver@latest
    go install mvdan.cc/sh/v3/cmd/shfmt@latest
  fi

  which Rscript &> /dev/null
  if [[ "$?" == 1 ]]; then
    printf "\t\033[41mPlease install R\033[0m"
  else
    Rscript -e 'install.packages("languageserver")';
  fi

  which cargo &> /dev/null
  if [[ "$?" == 1 ]]; then
    printf "\t\033[41mPlease install rust\033[0m"
  else
    cargo install stylua
  fi

  ###############################################
  ##                   python packages         ##
  ###############################################
  which pip &> /dev/null
  if [[ "$?" == 1 ]]; then
    printf "\t\033[41mPlease install python and pip\033[0m"
  else
    pip install flake8 pyright pytest pynvim pipenv black isort flake8-docstrings pipenv
  fi
}

function setup_utils() {

  test $(uname) = "Darwin" && .scripts/osx_install.sh ;
  test $(uname) = "Linux" && .scripts/linux_install.sh ;

  # Set rights for global nodemodules
  sudo chown -R $USER /usr/local/lib/node_modules;
  ###############################################
  ##                    tmux                   ##
  ###############################################

  # Set rights for tmux sh
  chmod +x .scripts/tmux.sh
  # Install tmux plugin manager
  [ ! -d "~/.tmux/plugins/tpm" ] && git clone https://github.com/tmux-plugins/tpm ~/.tmux/plugins/tpm

  ###############################################
  ##                    zsh                    ##
  ###############################################
  # oh-my-zsh
  # [ ! -d "~/.oh-my-zsh/" ] && sh -c "$(wget -O- https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)";
  # [ ! -f "~/.zshrc.pre-oh-my-zsh" ] && mv ~/.zshrc.pre-oh-my-zsh ~/.zshrc;
  # Powerlin10k
  # [ ! -d "${ZSH_CUSTOM:-$HOME/.oh-my-zsh/custom}/themes/powerlevel10k" ] && git clone --depth=1 https://github.com/romkatv/powerlevel10k.git ${ZSH_CUSTOM:-$HOME/.oh-my-zsh/custom}/themes/powerlevel10k
  # syntax highlighting
  # [ ! -d "$ZSH_CUSTOM/plugins/zsh-syntax-highlighting" ] && git clone https://github.com/zsh-users/zsh-syntax-highlighting.git $ZSH_CUSTOM/plugins/zsh-syntax-highlighting ;
  # auto sugggestions
  # [ ! -d "$ZSH_CUSTOM/plugins/zsh-autosuggestions" ] && git clone https://github.com/zsh-users/zsh-autosuggestions.git $ZSH_CUSTOM/plugins/zsh-autosuggestions ;
  # if [ echo $ZSH ]
  # then
  #   unset ZSH;
  # fi
  ###############################################
  ##                    ranger                 ##
  ###############################################
  [ ! -d "~/.config/ranger/plugins/ranger_devicons" ] && git clone https://github.com/alexanderjeurissen/ranger_devicons ~/.config/ranger/plugins/ranger_devicons && echo "default_linemode devicons" >> $HOME/.config/ranger/rc.conf

}

setup_git;
setup_utils;
setup_nvim;

# alias setup-git='$(setup_git)'
# alias setup-utils'$(setup-utils)'
# alias setup-nvim='$(setup-nvim)'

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
  mkdir $HOME/.local
  curl -sL https://github.com/valentjn/ltex-ls/releases/download/15.0.0/ltex-ls-15.0.0-linux-x64.tar.gz | tar xvz -C $HOME/.local;
  ln -s "$HOME/.local/ltex-ls-15.0.0/bin/ltex-cli" $HOME/.local/bin
  ln -s "$HOME/.local/ltex-ls-15.0.0/bin/ltex-ls" $HOME/.local/bin

  npm install -g pyright typescript typescript-language-server @angular/language-service eslint_d prettier neovim tree-sitter tree-sitter-cli;
  npm install -g dockerfile-language-server-nodejs;
  yarn global add yaml-language-server;
  Rscript -e 'install.packages("languageserver")';
  # efm language server
  go get github.com/mattn/efm-langserver@latest
}

function setup_utils() {

  test $(uname) = "Darwin" && .scripts/osx_install.sh
  test $(uname) = "Linux" && .scripts/linux_install.sh

  # Set rights for global nodemodules
  sudo chown -R $USER /usr/local/lib/node_modules
  ###############################################
  ##                    tmux                   ##
  ###############################################

  # Set rights for tmux sh
  chmod +x .scripts/tmux.sh
  # Install tmux plugin manager
  git clone https://github.com/tmux-plugins/tpm ~/.tmux/plugins/tpm

  ###############################################
  ##                    zsh                    ##
  ###############################################
  # syntax highlighting
  git clone https://github.com/zsh-users/zsh-syntax-highlighting.git $ZSH_CUSTOM/plugins/zsh-syntax-highlighting;
  # auto sugggestions
  git clone https://github.com/zsh-users/zsh-autosuggestions.git $ZSH_CUSTOM/plugins/zsh-autosuggestions;

                                                                                                     ✔
  ###############################################
  ##                    ranger                 ##
  ###############################################
  git clone https://github.com/alexanderjeurissen/ranger_devicons ~/.config/ranger/plugins/ranger_devicons;
  echo "default_linemode devicons" >> $HOME/.config/ranger/rc.conf

  ###############################################
  ##                   python packages         ##
  ###############################################
  pip instal flake8 pyright pytest pynvim pipenv
}

setup_git;
setup_utils;
setup_nvim

# alias setup-git='$(setup_git)'
# alias setup-utils'$(setup-utils)'
# alias setup-nvim='$(setup-nvim)'

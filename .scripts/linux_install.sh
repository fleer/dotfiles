sudo apt update && sudo apt upgrade -q -y ;
sudo apt install -q -y  ranger zsh git tmux curl wget ;

# Install FzF
git clone --depth 1 https://github.com/junegunn/fzf.git ~/.fzf;
~/.fzf/install

# Install nvm and node.js
wget -qO- https://raw.githubusercontent.com/nvm-sh/nvm/v0.39.0/install.sh | bash && \
  . $HOME/.nvm/nvm.sh && nvm install --lts

# Install rust python3
sudo apt install -q -y  rustc python3 python3-dev ;

# Install go
# Export path to check
if [ -f "/usr/local/go/bin/go" ] ; then
  echo "Go already installed"
else
  wget https://golang.org/dl/go1.17.3.linux-amd64.tar.gz ;
  sudo tar -xvf go1.17.3.linux-amd64.tar.gz ;
  sudo mv go /usr/local ;
fi

# Requirements for installing R && R language server
# sudo apt install -q -y  libxml2-dev libssl-dev libcurl4-openssl-dev dirmngr gnupg apt-transport-https ca-certificates software-properties-common && \
# sudo apt-key adv --keyserver keyserver.ubuntu.com --recv-keys E298A3A825C0D65DFD57CBB651716619E084DAB9 && \
# sudo add-apt-repository 'deb https://cloud.r-project.org/bin/linux/ubuntu focal-cran40/' && \
# sudo apt install -q -y  r-base ;

# sudo usermod -a -G staff $USER

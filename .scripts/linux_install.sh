sudo apt update && sudo apt upgrade;
sudo apt install --y ranger zsh git tmux curl wget;

# Install nvm and node.js
wget -qO- https://raw.githubusercontent.com/nvm-sh/nvm/v0.39.0/install.sh | bash && \
  . $HOME/.nvm/nvm.sh && nvm install --lts

# Install go, rust python3
sudo apt install --y golang rustc python3 python3-dev;

# Requirements for installing R && R language server
sudo apt install --y libxml2-dev libssl-dev libcurl4-openssl-dev dirmngr gnupg apt-transport-https ca-certificates software-properties-common && \
sudo apt-key adv --keyserver keyserver.ubuntu.com --recv-keys E298A3A825C0D65DFD57CBB651716619E084DAB9 && \
sudo add-apt-repository 'deb https://cloud.r-project.org/bin/linux/ubuntu focal-cran40/' && \
sudo apt install --y r-base;

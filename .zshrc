source ~/.aliases
#####################################
# Start ssh-agent
#####################################

SSH_ENV="$HOME/.ssh/env"

function start_agent {
    #echo "Initialising new SSH agent..."
    /usr/bin/ssh-agent | sed 's/^echo/#echo/' > "${SSH_ENV}"
    #echo succeeded
    chmod 600 "${SSH_ENV}"
    . "${SSH_ENV}" > /dev/null
    /usr/bin/ssh-add 2> /dev/null;
}

# Source SSH settings, if applicable

if [ -f "${SSH_ENV}" ]; then
    . "${SSH_ENV}" > /dev/null
    #ps ${SSH_AGENT_PID} doesn't work under cywgin
    ps -ef | grep ${SSH_AGENT_PID} | grep ssh-agent$ > /dev/null || {
        start_agent;
    }
else
    start_agent;
fi

# If you come from bash you might have to change your $PATH.
export PATH=$HOME/bin:$HOME/.local/bin:/usr/local/go/bin:$HOME/carco/bin:/usr/local/bin:$PATH

# Preferred editor for local and remote sessions
if [[ -n $SSH_CONNECTION ]]; then
  export EDITOR='vim'
else
  export EDITOR='nvim'
fi

# Don't track me
export DO_NOT_TRACK=true

# Windows Terminal truecolor support
export COLORTERM=truecolor

# Set global locale
export LC_ALL=en_US.UTF-8

# Create pipenv environments in Project Directory
export PIPENV_VENV_IN_PROJECT=1
# Create poetry environments in Project Directory
export POETRY_VIRTUALENVS_IN_PROJECT=1

###############################################
##                   go                      ##
###############################################
export GOROOT="/usr/local/go"
export GOPATH="$HOME/go"
export PATH="$GOPATH/bin:$GOROOT/bin:$PATH"


###############################################
##                  Bat                     ##
###############################################
export BAT_THEME="OneHalfDark"

###############################################
##                   FZF                     ##
###############################################

# FZF keybindings
# source <(fzf --zsh)
# for older fzf versions use
source /usr/share/doc/fzf/examples/key-bindings.zsh

# Use bat for preview
export FZF_CTRL_T_OPTS="
  --preview 'batcat -n --color=always {}'
  --bind 'ctrl-/:change-preview-window(down|hidden|)'"

# CTRL-/ to toggle small preview window to see the full command
# CTRL-Y to copy the command into clipboard using pbcopy
export FZF_CTRL_R_OPTS="
  --preview 'echo {}' --preview-window up:3:hidden:wrap
  --bind 'ctrl-/:toggle-preview'
  --bind 'ctrl-y:execute-silent(echo -n {2..} | pbcopy)+abort'
  --color header:italic
  --header 'Press CTRL-Y to copy command into clipboard'"

###############################################
##                   NVM                     ##
###############################################
export NVM_DIR="$([ -z "${XDG_CONFIG_HOME-}" ] && printf %s "${HOME}/.nvm" || printf %s "${XDG_CONFIG_HOME}/nvm")"
[ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh" # This loads nvm

# Load Angular CLI autocompletion.
if command -v ng &> /dev/null; then
  source <(ng completion script)
fi

###############################################
##                   Ruby                    ##
###############################################

# Install Ruby Gems to ~/gems
export GEM_HOME="$HOME/gems"
export PATH="$HOME/gems/bin:$PATH"

source ~/.zsh_config

. "$HOME/.cargo/env"

fpath+=~/.zfunc; autoload -Uz compinit; compinit

zstyle ':completion:*' menu select

# >>> juliaup initialize >>>

# !! Contents within this block are managed by juliaup !!

path=('/home/fleer1b4/.juliaup/bin' $path)
export PATH

# <<< juliaup initialize <<<
###############################################
##                   zoxide                    ##
###############################################
eval "$(zoxide init --cmd cd zsh)"

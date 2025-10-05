if test -f /usr/share/cachyos-fish-config/cachyos-config.fish
    source /usr/share/cachyos-fish-config/cachyos-config.fish
end

if not pgrep --full ssh-agent | string collect > /dev/null
  eval (ssh-agent -c)
  set -Ux SSH_AGENT_PID $SSH_AGENT_PID
  set -Ux SSH_AUTH_SOCK $SSH_AUTH_SOCK
end

## Functions
# Add function for using nvm
# Depends on edc/bass (install via `fisher install edc/bass`)
function nvm
    bass source ~/.nvm/nvm.sh -- no-use ';' nvm $argv
end

set -x NVM_DIR ~/.nvm
nvm use default --silent

## nvim
alias nvim="bob run nightly"

# >>> lig pre >>>
eval ('/usr/bin/lig' init fish pre | string collect)
# <<< lig pre <<<
if test -f /usr/share/cachyos-fish-config/cachyos-config.fish
    source /usr/share/cachyos-fish-config/cachyos-config.fish
end

# Source user environment variables if the file exists
if test -f ~/.config/fish/environment.fish
    source ~/.config/fish/environment.fish
end

# Source work environment variables if the file exists
if test -f ~/.config/fish/work.fish
    source ~/.config/fish/work.fish
end

# Source taskwarrior review commands if the file exists
if test -f ~/.config/fish/taskwarrior.fish
    source ~/.config/fish/taskwarrior.fish
end

if not pgrep --full ssh-agent | string collect > /dev/null
  eval (ssh-agent -c)
  set -Ux SSH_AGENT_PID $SSH_AGENT_PID
  set -Ux SSH_AUTH_SOCK $SSH_AUTH_SOCK
end

## Functions

# overwrite greeting
function fish_greeting
    # if type -q fastfetch
    #     fastfetch
    # end
    check_tools
end

# List external tools used by this config (aliases, key bindings, sourced files, plugins) that are not installed
function check_tools
    # Skip Windows drives on WSL: looking up a missing command there takes ~40ms per tool
    set -l PATH (string match -v -r '^/mnt/[a-z]/' -- $PATH)
    set -l missing

    # for cmd in bat bob cachyos-rate-mirrors docker eza fzf hwinfo opencode pacman pet ssh-agent starship task tmux zoxide
    #     command -q $cmd; or set -a missing $cmd
    # end
    for cmd in bob eza fzf hwinfo opencode pet ssh-agent starship task tmux zoxide
        command -q $cmd; or set -a missing $cmd
    end
    command -q bat batcat; or set -a missing bat
    command -q fd fdfind; or set -a missing fd
    command -q python3 python; or set -a missing python3
    command -q /usr/bin/lig; or set -a missing lig
    command -q ~/.local/share/bob/nvim-bin/nvim; or set -a missing nvim
    test -f ~/.nvm/nvm.sh; or set -a missing nvm

    # Fisher plugins
    functions -q fisher; or set -a missing jorgebucaran/fisher
    functions -q bass; or set -a missing edc/bass
    functions -q fzf_configure_bindings; or set -a missing patrickf1/fzf.fish
    functions -q pet-select; or set -a missing otms61/fish-pet

    if set -q missing[1]
        set_color yellow
        echo "Missing tools: $missing"
        set_color normal
    end
end

# Add function for using nvm
# Depends on edc/bass (install via `fisher install edc/bass`)
function nvm
    bass source ~/.nvm/nvm.sh -- no-use ';' nvm $argv
end

set -x NVM_DIR ~/.nvm
nvm use default --silent

function fish_user_key_bindings
    bind \cf "fish ~/.scripts/tmux-sessionizer.fish"

    # Bind Ctrl+S to pet select with bottom-up layout
    bind \cs 'pet-select'
end

## Aliases
# nvim
alias nvim="~/.local/share/bob/nvim-bin/nvim"
alias k9s="docker run --rm -it -v ~/.kube/config:/root/.kube/config -v ~/.config/k9s:/root/.config/k9s derailed/k9s"
# Run LaTeX Distro from Docker
# e.g. dlatex pdflatex main.tex
alias xelatex="docker run --rm -i --user='$(id -u):$(id -g)' --net=none -v '$(pwd):/data' blang/latex:ubuntu xelatex"
alias biber="docker run --rm -i --user='$(id -u):$(id -g)' --net=none -v '$(pwd)':/data blang/latex:ubuntu biber"
alias pdflatex="docker run --rm -i --user='$(id -u):$(id -g)' --net=none -v '$(pwd)':/data texlive/texlive:TL2025-historic-doc pdflatex"

# A tool similar to cloc, sloccount and tokei. For counting the lines of code, blank lines, comment lines, and physical lines of source code in many programming languages.
alias scc="docker run --rm -it -v '$PWD:/pwd'  ghcr.io/boyter/scc:master scc /pwd"

## Useful aliases
# Replace ls with eza
alias k='eza -al --color=always --group-directories-first --icons always' # preferred listing
alias ls='eza -al --color=always --group-directories-first --icons always' # preferred listing
alias la='eza -a --color=always --group-directories-first --icons always'  # all files and dirs
alias ll='eza -l --color=always --group-directories-first --icons always'  # long format
alias lt='eza -aT --color=always --group-directories-first --icons always' # tree listing
alias l.="eza -a | grep -e '^\.'"                                     # show only dotfiles
alias ..='cd ..'
alias ...='cd ../..'
alias ....='cd ../../..'
alias .....='cd ../../../..'
alias ......='cd ../../../../..'
alias update='sudo pacman -Syu'

# Get fastest mirrors
alias mirror="sudo cachyos-rate-mirrors"

# Cleanup orphaned packages
alias cleanup='sudo pacman -Rns (pacman -Qtdq)'

alias hw='hwinfo --short'                                   # Hardware Info

# Development
# start dev postgres database
alias dev-postgres="docker run --rm --net bridge --attach STDOUT --name dev-postgres -e POSTGRES_PASSWORD=postgres -e POSTGRES_PASSWORD=postgres -e POSTGRES_DB=postgres -p 5432:5432 postgres:18"

###############################################
##                   FZF                     ##
###############################################

# FZF keybindings
# fzf --fish | source
# source /usr/share/doc/fzf/examples/key-bindings.fish

# set -g FZF_CTRL_T_COMMAND "command find -L \$dir -type f 2> /dev/null | sed '1d; s#^\./##'"
# # Use bat for preview
# set -g FZF_CTRL_T_OPTS "
#   --preview 'batcat -n --color=always {}'
#   --bind 'ctrl-/:change-preview-window(down|hidden|)'"
#
# # CTRL-/ to toggle small preview window to see the full command
# # CTRL-Y to copy the command into clipboard using pbcopy
# set -g FZF_CTRL_R_OPTS "
#   --preview 'echo {}' --preview-window up:3:hidden:wrap
#   --bind 'ctrl-/:toggle-preview'
#   --bind 'ctrl-y:execute-silent(echo -n {2..} | pbcopy)+abort'
#   --color header:italic
#   --header 'Press CTRL-Y to copy command into clipboard'"

fzf_configure_bindings --directory=ctrl-t

## start starship
starship init fish | source

## enable zoxide
zoxide init fish --cmd cd | source



# opencode
fish_add_path /home/fleer1b4/.opencode/bin
# >>> lig post >>>
eval ('/usr/bin/lig' init fish post | string collect)
# <<< lig post <<<

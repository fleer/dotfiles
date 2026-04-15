#!/usr/bin/env fish

set session (find ~/projects/ -mindepth 1 -maxdepth 1 -type d | fzf)

if test -z "$session"
    exit 0
end

set session_name (basename "$session" | tr . _)

if not tmux has-session -t "$session_name" 2>/dev/null
    tmux new-session -s "$session_name" -c "$session" -d
end

tmux switch-client -t "$session_name"

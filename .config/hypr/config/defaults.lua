-- ┏━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━┓
-- ┃                     Defaults Configuration                  ┃
-- ┗━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━┛

-- General
-- Exposed as globals so other config modules can reference them.
-- Note: mainMod is defined globally in hyprland.lua.
filemanager = "dolphin"
applauncher = "~/.config/scripts/user/menu.sh"
terminal = "kitty"
idlehandler = "swayidle -w timeout 300 'swaylock -f -c 000000' before-sleep 'swaylock -f -c 000000'"
scripts = "~/.config/scripts/user/"

-- Screenshots
shotregion = "grimblast copy area"
shotwindow = "grimblast copy active"
shotscreen = "grimblast copy output"

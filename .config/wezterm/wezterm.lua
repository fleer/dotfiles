local wezterm = require 'wezterm'
return {
        font = wezterm.font 'Hack Nerd Font',
        font_size = 14,
        color_scheme = "Catppuccin Frappe",
        window_background_opacity = .85,
        hide_tab_bar_if_only_one_tab = true,
        -- disable the title bar but enable the resizable border
        window_decorations = "RESIZE"
}


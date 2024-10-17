local wezterm = require("wezterm")
return {
	font = wezterm.font("MonaspiceNe Nerd Font Mono"),
	font_size = 14,
	color_scheme = "Tokyo Night",
	window_background_opacity = 0.85,
	macos_window_background_blur = 5,
	hide_tab_bar_if_only_one_tab = true,
	-- disable the title bar but enable the resizable border
	-- window_decorations = "RESIZE"
	window_padding = {
		left = 0,
		right = 0,
		top = 0,
		bottom = 0,
	},
}

local wezterm = require("wezterm");
local config = wezterm.config_builder();

config.color_scheme = 'rose-pine'

config.font = wezterm.font("Hack");
config.font_size = 10;

config.initial_cols = 90;
config.initial_rows = 30;

config.enable_tab_bar = false;
config.enable_scroll_bar = true;

config.window_padding = {
  left = "1cell",
  right = 0,
  top = "0.5cell",
  bottom = 0,
}
config.window_background_opacity = 0.92;

return config;

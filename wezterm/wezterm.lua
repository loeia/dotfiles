local wezterm = require("wezterm")

local config = wezterm.config_builder()

config.automatically_reload_config = true
-- config.enable_tab_bar = false
local bar = wezterm.plugin.require("https://github.com/adriankarlen/bar.wezterm")
bar.apply_to_config(config, {
  modules = {
    workspace = { enabled = false },
    username = { enabled = false },
    hostname = { enabled = false },
    clock = { enabled = false },
  },
})

config.window_close_confirmation = "NeverPrompt"
config.window_decorations = "RESIZE"
config.color_scheme = 'Solarized Dark - Vivid'
config.font_size = 16
config.font = wezterm.font_with_fallback({
    { family = "PlemolJP Console NF", weight = "Regular" },
    "Symbols Nerd Font",
    "Monaco",
})
config.initial_cols = 135
config.initial_rows = 41
config.window_padding = {
  left = 3,
  right = 3,
  top = 0,
  bottom = 0,
}

-- config.window_background_opacity = 0.8
-- config.macos_window_background_blur = 20

-- Match Ghostty: cursor-style = block, cursor-style-blink = false
config.default_cursor_style = "SteadyBlock"
config.cursor_blink_rate = 0

config.keys = {
  {
    key = "d",
    mods = "CMD",
    action = wezterm.action.SplitHorizontal { domain = "CurrentPaneDomain" },
  },
  {
    key = "d",
    mods = "CMD|SHIFT",
    action = wezterm.action.SplitVertical { domain = "CurrentPaneDomain" },
  },
  {
    key = "t",
    mods = "CMD",
    action = wezterm.action.SpawnTab "CurrentPaneDomain",
  },
  {
    key = "[",
    mods = "CMD",
    action = wezterm.action.ActivatePaneDirection "Prev",
  },
  {
    key = "]",
    mods = "CMD",
    action = wezterm.action.ActivatePaneDirection "Next",
  },
  {
    key = "w",
    mods = "CMD",
    action = wezterm.action.CloseCurrentPane { confirm = false },
  },
}
return config

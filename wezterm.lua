-- Pull in the wezterm API
local wezterm = require 'wezterm'
-- This table will hold the configuration.
local config = {}

-- In newer versions of wezterm, use the config_builder which will
-- help provide clearer error messages
if wezterm.config_builder then
 config = wezterm.config_builder()
end

-- This is where you actually apply your config choices

-- font
config.font = wezterm.font 'Fira Code'
config.font_size = 14

-- get rid of borders
config.window_decorations = "NONE"
config.enable_tab_bar = true

-- For example, changing the color scheme:
config.color_scheme = 'duskfox'

-- Tab bar to bottom
config.tab_bar_at_bottom = true

local act = wezterm.action

-- keymaps
config.keys = {
    { key = 'l', mods = 'CTRL|SHIFT', action = act.ActivateTabRelative(1) },
    { key = 'h', mods = 'CTRL|SHIFT', action = act.ActivateTabRelative(-1) },
    { key = 'l', mods = 'CTRL|SHIFT|ALT', action = act.MoveTabRelative(1) },
    { key = 'h', mods = 'CTRL|SHIFT|ALT', action = act.MoveTabRelative(-1) },
    {
      key = 'r',
      mods = 'CTRL|SHIFT',
      action = act.PromptInputLine {
        description = 'Enter new name for tab',
        action = wezterm.action_callback(function(window, pane, line)
          -- line will be `nil` if they hit escape without entering anything
          -- An empty string if they just hit enter
          -- Or the actual line of text they wrote
          if line then
            window:active_tab():set_title(line)
          end
        end),
      },
    },
}

-- get rid of popup notification
config.check_for_updates = false

-- and finally, return the configuration to wezterm
return config

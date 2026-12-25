local wezterm = require 'wezterm'
local act = wezterm.action
local config = wezterm.config_builder()

local ssh_menu = require 'ssh_menu'
require('appearance')(config)

local vi_key = 'mapped:' .. string.char(92)
config.keys = {
  { key = 'h', mods = 'ALT', action = act.ActivatePaneDirection 'Left' },
  { key = 'j', mods = 'ALT', action = act.ActivatePaneDirection 'Down' },
  { key = 'k', mods = 'ALT', action = act.ActivatePaneDirection 'Up' },
  { key = 'l', mods = 'ALT', action = act.ActivatePaneDirection 'Right' },
  { key = 's', mods = 'CTRL|SHIFT', action = ssh_menu },
  { key = 'c', mods = 'CTRL|SHIFT', action = act.CopyTo 'Clipboard' },
  { key = 'v', mods = 'CTRL|SHIFT', action = act.PasteFrom 'Clipboard' },
  { key = vi_key, mods = 'CTRL', action = act.ActivateCopyMode },
  { key = 'n', mods = 'CTRL|SHIFT', action = act.SpawnWindow },
}
if wezterm.gui then
  local copy_mode = wezterm.gui.default_key_tables().copy_mode
  table.insert(copy_mode, { key = vi_key, mods = 'CTRL', action = act.CopyMode 'Close' })
  config.key_tables = { copy_mode = copy_mode }
end

-- WezTerm copies mouse selections to the clipboard by default.
config.mouse_bindings = {
  {
    event = { Down = { streak = 1, button = 'Right' } },
    mods = 'CTRL',
    action = act.PasteFrom 'Clipboard',
  },
}

return config

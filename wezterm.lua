local wezterm = require 'wezterm'
local act = wezterm.action
local config = wezterm.config_builder()

local function open_ssh(destination)
  wezterm.background_child_process {
    'wezterm',
    'ssh', '--', destination,
  }
end

local ssh_menu = wezterm.action_callback(function(window, pane)
  local hosts = {}
  for alias, options in pairs(wezterm.enumerate_ssh_hosts()) do
    table.insert(hosts, {
      id = options.user and (options.user .. '@' .. alias) or alias,
      label = alias,
    })
  end
  table.sort(hosts, function(a, b) return a.label < b.label end)

  local choices = {
    { id = ':new', label = 'Connect to another host' },
    { id = ':edit', label = 'Add, edit, or remove saved hosts' },
  }
  for _, host in ipairs(hosts) do
    table.insert(choices, host)
  end

  window:perform_action(act.InputSelector {
    title = 'SSH connections',
    fuzzy = true,
    choices = choices,
    action = wezterm.action_callback(function(win, selected_pane, id)
      if id == ':edit' then
        wezterm.background_child_process {
          'wezterm', 'start', '--', 'nvim', wezterm.home_dir .. '/.ssh/config',
        }
      elseif id == ':new' then
        win:perform_action(act.PromptInputLine {
          description = 'SSH destination (alias or user@host[:port])',
          action = wezterm.action_callback(function(prompt_win, _, line)
            local destination = line and line:match('^%s*(.-)%s*$')
            if not destination or destination == '' then
              return
            end
            if destination:match('^[%w_][%w_.@:%[%]%%-]*$') then
              open_ssh(destination)
            else
              prompt_win:toast_notification('SSH connections', 'Enter an SSH alias or user@host[:port].', nil, 4000)
            end
          end),
        }, selected_pane)
      elseif id then
        open_ssh(id)
      end
    end),
  }, pane)
end)

wezterm.on('augment-command-palette', function()
  return { { brief = 'SSH connections', action = ssh_menu } }
end)

config.font = wezterm.font_with_fallback { 'AtkynsonMono Nerd Font Mono', 'Noto Sans Mono' }
config.font_size = 12.0
config.harfbuzz_features = { 'calt=0', 'clig=0', 'liga=0' }

config.window_decorations = 'TITLE | RESIZE'
config.window_padding = {
  left = 8, right = 8, top = 8, bottom = 8,
}
config.hide_tab_bar_if_only_one_tab = true

config.default_cursor_style = 'BlinkingBlock'
config.cursor_blink_rate = 750
config.cursor_blink_ease_in = 'Constant'
config.cursor_blink_ease_out = 'Constant'
config.hide_mouse_cursor_when_typing = false
config.scrollback_lines = 10000

config.bold_brightens_ansi_colors = false

-- Solarized Osaka Day UI colors, with lavender for active controls.
local cream = '#fdf5e0'
local sand = '#eee8d5'
local slate = '#475b61'
local ink = '#073642'
local divider = '#9a8e73'
local lavender = '#eae0f1'
local plum = '#594675'
local hover = '#e2d6eb'

config.window_frame = {
  font = config.font,
  active_titlebar_bg = sand,
  inactive_titlebar_bg = sand,
  active_titlebar_fg = ink,
  inactive_titlebar_fg = slate,
}
config.command_palette_bg_color = cream
config.command_palette_fg_color = ink
config.char_select_bg_color = cream
config.char_select_fg_color = ink

-- Solarized Osaka Day from the Alacritty theme import.
config.colors = {
  foreground = '#586e74',
  background = '#fdf5e0',
  ansi = {
    '#073642', '#dc322f', '#859900', '#b58900',
    '#268bd2', '#d33682', '#2aa198', '#eee8d5',
  },
  brights = {
    '#4c4c4c', '#cb4b16', '#586e75', '#657b83',
    '#839496', '#6c71c4', '#93a1a1', '#fdf6e3',
  },
  cursor_bg = '#586e74',
  cursor_border = '#586e74',
  cursor_fg = '#fdf5e0',
  selection_bg = '#586e74',
  selection_fg = '#fdf5e0',
  split = divider,
  tab_bar = {
    background = sand,
    inactive_tab_edge = divider,
    active_tab = { bg_color = lavender, fg_color = plum },
    inactive_tab = { bg_color = sand, fg_color = slate },
    inactive_tab_hover = { bg_color = hover, fg_color = plum },
    new_tab = { bg_color = sand, fg_color = slate },
    new_tab_hover = { bg_color = hover, fg_color = plum },
  },
  quick_select_label_bg = { Color = plum },
  quick_select_label_fg = { Color = cream },
  quick_select_match_bg = { Color = lavender },
  quick_select_match_fg = { Color = plum },
  copy_mode_active_highlight_bg = { Color = plum },
  copy_mode_active_highlight_fg = { Color = cream },
  copy_mode_inactive_highlight_bg = { Color = lavender },
  copy_mode_inactive_highlight_fg = { Color = plum },
}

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

local wezterm = require 'wezterm'

return function(config)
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
end

local wezterm = require 'wezterm'
local act = wezterm.action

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

return ssh_menu

# WezTerm on Fedora

A light Solarized Osaka Day palette, keyboard pane navigation and a searchable SSH menu.

## Setup

Install WezTerm and AtkynsonMono Nerd Font Mono. Noto Sans Mono is the fallback.
Link the whole checkout so WezTerm can load the sibling Lua modules. From the
repository root, run the following only if the destination is unused.

```sh
mkdir -p ~/.config
ln -sT "$PWD" ~/.config/wezterm
wezterm show-keys
wezterm ls-fonts
```

An existing ~/.wezterm.lua can take precedence. Check which configuration is
active before replacing any files.

## Configuration

- [wezterm.lua](wezterm.lua) builds the configuration and defines key and mouse bindings.
- [appearance.lua](appearance.lua) controls fonts, colors, window chrome and the cursor.
- [ssh_menu.lua](ssh_menu.lua) reads SSH aliases at runtime. Keep hosts and identities in
  ~/.ssh/config outside this checkout. Editing hosts from the menu requires Neovim.

## Shortcuts

| Keys | Action |
| --- | --- |
| Alt + H / J / K / L | Focus the pane left / down / up / right |
| Ctrl + Shift + S | Search SSH connections or enter a destination |
| Ctrl + Shift + N | Open a window |
| Ctrl + Shift + C / V | Copy / paste |
| Ctrl + right-click | Paste |
| Ctrl + backslash | Toggle copy mode |

With the [companion Neovim configuration](https://github.com/kreshank/nvim),
press Space then V then P in normal mode (lowercase letters) to toggle the preview pane.
Neovim owns the preview shortcuts and rendering dependencies.

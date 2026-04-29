# waybar-focus-mode NEJEN

Simple Focus Mode toggle for Hyprland + Waybar + Mako.\
NEJEN is inspired by RX-105 Gundam XI NEJEN System.

When enabled:

- Mako notifications are hidden
- Existing notifications are dismissed
- Waybar shows `NEJEN` in red

When disabled:

- Mako notifications work normally again
- Waybar hides the label `NEJEN` 
## Structure

```text
waybar-focus-mode
├── README.md
├── install.sh
├── uninstall.sh
├── examples
│   ├── mako-config.ini
│   ├── waybar-config.jsonc
│   └── waybar-style.css
└── scripts
    └── focus-mode
```

## Install

```bash
./install.sh
```

This symlinks:

```text
~/.local/bin/focus-mode -> scripts/focus-mode
```

## Mako

Add this to `~/.config/mako/config`:

```ini
[mode=do-not-disturb]
invisible=1
```

Reload:

```bash
makoctl reload
```

## Waybar(Set-up examples)

Add the module:

```jsonc
"custom/focus-mode": {
  "exec": "focus-mode status",
  "return-type": "json",
  "interval": 2,
  "signal": 8,
  "on-click": "focus-mode toggle",
  "tooltip": true
}
```

Add it to your module list:

```jsonc
"modules-right": [
  "custom/focus-mode",
  "pulseaudio",
  "network",
  "clock"
]
```

Style:

```css
#custom-focus-mode.focus {
  color: #ff3030;
  border: 1px solid #ff3030;
  padding: 0 10px;
  border-radius: 8px;
  font-weight: 700;
  letter-spacing: 1px;
}

#custom-focus-mode.normal {
  padding: 0;
  margin: 0;
  border: none;
  min-width: 0;
}
```

## Hyprland

```ini
bind = SUPER, N, exec, focus-mode toggle
```



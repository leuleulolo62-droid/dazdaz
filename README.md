# Atlanta UI Library — upgraded fork

A polished Luau UI library for Roblox executor environments.

## Load

```lua
local library, themes = loadstring(game:HttpGet(
    "https://raw.githubusercontent.com/leuleulolo62-droid/dazdaz/refs/heads/main/Library.lua"
))()
```

See [`Example.lua`](./Example.lua) for a complete menu using windows, tabs, reorderable columns, sections, multi-sections, toggles, keybinds, sliders, searchable dropdowns, color pickers, notifications, ESP preview, music, configs, and unload cleanup.

## Upgrade highlights

- Window `size` and optional `position` are respected.
- `visible = false`, `open = false`, slider `default = 0`, and color-picker `alpha = 0` work correctly.
- Slider and dropdown tooltips work.
- Config names/data/filesystem failures are validated instead of crashing.
- Config names are sorted and parsed across Windows/Unix paths.
- Connections and long-running rainbow/preview tasks are tracked for cleanup.
- Unload is idempotent and removes tracked connections, drawings, GUIs, and instances.
- Theme bookkeeping prunes destroyed objects safely.
- Example flags are unique; duplicated sections were removed.
- Example loads this repository's raw `Library.lua` URL.

## Compatibility

The library uses executor APIs such as `gethui` and optionally filesystem/custom-asset/request APIs for configs, music metadata, and other extended components. Availability depends on the runtime.

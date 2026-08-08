-- Atlanta example
-- This URL points at the upgraded library in this repository.
local LIBRARY_URL = "https://raw.githubusercontent.com/leuleulolo62-droid/dazdaz/refs/heads/main/Library.lua"
local library, themes = loadstring(game:HttpGet(LIBRARY_URL))()

local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer
local hex = Color3.fromHex

local window = library:window({
    name = os.date("Atlanta | %b %d %Y"),
    size = UDim2.fromOffset(750, 700),
})

local aiming_tab = window:tab({name = "Aiming"})
local visuals_tab = window:tab({name = "Visuals"})
local misc_tab = window:tab({name = "Misc"})

-- AIMING
local aiming_left = aiming_tab:column(nil, {reorderable = true})
local selection, lock = aiming_left:multi_section({names = {"Selection", "Lock"}, height = 330})

local aiming_toggle = selection:toggle({
    name = "Enabled",
    flag = "aim_enabled",
    tooltip = "Enables target selection and the configured aim mode.",
}):keybind({
    name = "Aiming",
    flag = "aim_keybind",
    key = Enum.UserInputType.MouseButton2,
    mode = "hold",
})

selection:dropdown({
    name = "Keybind List",
    flag = "aim_keybind_list_mode",
    items = {"Always", "Only When Active"},
    default = "Always",
    callback = function(mode)
        aiming_toggle.set_list_mode(mode)
    end,
})
selection:toggle({name = "Auto Select", flag = "aim_auto_select", tooltip = "Automatically refreshes the selected target."})
selection:toggle({name = "Enemies Only", flag = "aim_enemies_only"})
selection:dropdown({name = "Selection Origin", flag = "aim_origin", items = {"Mouse", "Distance"}, default = "Mouse"})
selection:slider({name = "Refresh Delay", flag = "aim_refresh_ms", min = 0, max = 1000, default = 40, interval = 1, suffix = "ms", tooltip = "Higher values reduce selection update frequency."})
selection:toggle({name = "Wall Check", flag = "aim_wall_check"})
selection:toggle({name = "Knocked Check", flag = "aim_knocked_check"})
selection:toggle({name = "ForceField Check", flag = "aim_forcefield_check"})
selection:toggle({name = "Distance Check", flag = "aim_distance_check"})

lock:toggle({name = "Enabled", flag = "aim_lock_enabled"})
lock:toggle({name = "Auto Action", flag = "aim_auto_action"})
lock:dropdown({name = "Target Part", flag = "aim_target_part", items = {"Head", "HumanoidRootPart", "UpperTorso"}, default = "Head"})
lock:slider({name = "Smoothness", flag = "aim_smoothness", min = 1, max = 100, default = 20, interval = 1, suffix = "%"})

local aiming_right = aiming_tab:column(nil, {reorderable = true})
local aim_visuals = aiming_right:section({name = "Target Visuals"})
aim_visuals:toggle({name = "Tracer", flag = "target_tracer"})
    :colorpicker({name = "Tracer", flag = "target_tracer_color", color = hex("#7D0DC3")})
    :colorpicker({name = "Outline", flag = "target_tracer_outline", color = hex("#000000")})
aim_visuals:slider({name = "Tracer Thickness", flag = "target_tracer_thickness", min = 1, max = 5, default = 1, interval = 1})
aim_visuals:toggle({name = "Highlight", flag = "target_highlight"})
    :colorpicker({name = "Outline", flag = "target_highlight_outline", color = hex("#000000")})
    :colorpicker({name = "Fill", flag = "target_highlight_fill", color = hex("#7D0DC3"), alpha = 0.5})
aim_visuals:toggle({name = "Field Of View", flag = "target_fov"})
    :colorpicker({name = "Primary", flag = "target_fov_primary", color = hex("#7D0DC3"), alpha = 0.5})
    :colorpicker({name = "Secondary", flag = "target_fov_secondary", color = hex("#B85CFF"), alpha = 0.5})
aim_visuals:slider({name = "FOV Radius", flag = "target_fov_radius", min = 0, max = 1000, default = 100, interval = 1, suffix = "px"})
aim_visuals:toggle({name = "Spin FOV", flag = "target_fov_spin"})
aim_visuals:slider({name = "Spin Speed", flag = "target_fov_spin_speed", min = 0, max = 100, default = 35, interval = 1})

local aim_other = aiming_right:section({name = "Other"})
aim_other:toggle({name = "Look At Target", flag = "target_look_at"})
aim_other:toggle({name = "Spectate Target", flag = "target_spectate"})

-- VISUALS
local esp
local function refresh_preview()
    if esp and esp.refresh_elements then esp.refresh_elements() end
end

local visuals_left = visuals_tab:column(nil, {reorderable = true})
local esp_section = visuals_left:section({name = "ESP"})
esp_section:toggle({name = "Enabled", flag = "Enabled", callback = refresh_preview})
esp_section:toggle({name = "Names", flag = "Names", callback = refresh_preview})
    :colorpicker({name = "Name", flag = "Name_Color", color = Color3.new(1, 1, 1), callback = refresh_preview})
esp_section:toggle({name = "Boxes", flag = "Boxes", callback = refresh_preview})
    :colorpicker({name = "Box", flag = "Box_Color", color = hex("#7D0DC3"), callback = refresh_preview})
esp_section:dropdown({name = "Box Type", flag = "Box_Type", items = {"Corner", "Full"}, default = "Corner", callback = refresh_preview})
esp_section:toggle({name = "Health Bar", flag = "Healthbar", callback = refresh_preview})
    :colorpicker({name = "High HP", flag = "Health_High", color = hex("#40D970"), callback = refresh_preview})
    :colorpicker({name = "Low HP", flag = "Health_Low", color = hex("#E94B4B"), callback = refresh_preview})
esp_section:toggle({name = "Distance", flag = "Distance", callback = refresh_preview})
    :colorpicker({name = "Distance", flag = "Distance_Color", color = Color3.new(1, 1, 1), callback = refresh_preview})
esp_section:toggle({name = "Weapon", flag = "Weapon", callback = refresh_preview})
    :colorpicker({name = "Weapon", flag = "Weapon_Color", color = Color3.new(1, 1, 1), callback = refresh_preview})

local visuals_right = visuals_tab:column(nil, {reorderable = true})
local preview_controls = visuals_right:section({name = "Preview"})
local player_names = {}
for _, player in Players:GetPlayers() do player_names[#player_names + 1] = player.Name end
if #player_names == 0 then player_names[1] = LocalPlayer.Name end

preview_controls:dropdown({
    name = "Preview Player",
    flag = "preview_player",
    items = player_names,
    default = LocalPlayer.Name,
    searchable = true,
    callback = function(name)
        local player = Players:FindFirstChild(name)
        if player and esp then esp.set_player(player) end
    end,
})
preview_controls:dropdown({name = "Preview Animation", flag = "preview_animation", items = {"Stand", "Walk", "Jump"}, default = "Stand", callback = function(kind)
    if esp and esp.set_animation then esp.set_animation(kind) end
end})
esp = window.esp_section:esp_preview({})

-- MISC
local misc_left = misc_tab:column(nil, {reorderable = true})
local interface = misc_left:section({name = "Interface"})
interface:toggle({name = "Show Watermark", flag = "example_watermark", default = true, callback = function(enabled)
    if window.watermark and window.watermark.set_visible then window.watermark.set_visible(enabled) end
end})
interface:toggle({name = "Show Keybind List", flag = "example_keybind_list", callback = function(enabled)
    if library.keybind_list_frame then library.keybind_list_frame.Visible = enabled end
end})
interface:button_holder({})
interface:button({name = "Test Notification", callback = function()
    library:notification({text = "Atlanta is ready.", time = 3})
end})

local misc_right = misc_tab:column(nil, {reorderable = true})
local music_section = misc_right:section({name = "Music"})
local music = music_section:music_player({flag = "music_asset", volume = 0.5})
music_section:slider({name = "Volume", min = 0, max = 100, default = 50, interval = 1, suffix = "%", flag = "example_music_volume", callback = function(value)
    music.sound.Volume = value / 100
end})

library:on_unload(function()
    -- Put cleanup for your own connections/instances here.
end)

aiming_tab.open_tab()
library:config_list_update()
for theme, value in themes.preset do
    library:update_theme(theme, value)
end
library.old_config = library:get_config()

local DEFAULT_BY_CLASS = {
    -- ["discord"] = 1,
}

hl.config({ input = {
    kb_layout = "us,ru",
    kb_variant = "",
    kb_options = "caps:super",
} })

local layouts = {}
local current_layout

local function default_for(window)
    return (window.class and DEFAULT_BY_CLASS[window.class]) or 0
end

local function set_layout(index)
    if current_layout == index then return end

    current_layout = index
    hl.exec_cmd(("hyprctl switchxkblayout all %d"):format(index))
end

local function toggle_layout()
    local window = hl.get_active_window()
    if not window or not window.address then return end

    local current = current_layout or layouts[window.address] or default_for(window)
    local next_layout = current == 0 and 1 or 0

    layouts[window.address] = next_layout
    set_layout(next_layout)
end

local function on_window_active(window)
    if not window or not window.address then return end

    local index = layouts[window.address]
    if index == nil then
        index = default_for(window)
        layouts[window.address] = index
    end

    set_layout(index)
end

hl.bind("Alt_L + Shift_L", toggle_layout, {
    description = "Switch keyboard layout",
    non_consuming = true,
})
hl.bind("Shift_L + Alt_L", toggle_layout, {
    description = "Switch keyboard layout",
    non_consuming = true,
})

hl.on("window.active", on_window_active)

hl.on("window.destroy", function(window)
    if window and window.address then layouts[window.address] = nil end
end)

local active = hl.get_active_window()
for _, device in ipairs(hl.get_devices()) do
    if device.type == "keyboard" then
        current_layout = device.active_layout_index
        break
    end
end
if active and active.address then
    layouts[active.address] = current_layout or default_for(active)
end


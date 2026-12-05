hl.window_rule({
  name           = "suppress-maximize-events",
  match          = { class = ".*" },
  suppress_event = "maximize",
})

hl.window_rule({
  name     = "fix-xwayland-drags",
  match    = {
    class      = "^$",
    title      = "^$",
    xwayland   = true,
    float      = true,
    fullscreen = false,
    pin        = false,
  },
  no_focus = true,
})

hl.layer_rule({
  match = { namespace = "notifications" },
  no_anim = true,
})

hl.window_rule({
    name = "quickshell-menu",
    match = {
        class = "^org\\.quickshell$",
        initial_title = "^Quickshell Menu$",
    },
    float = true,
    center = true,
    decorate = false,
    border_size = 0,
    rounding = 0,
    no_shadow = true,
})

hl.window_rule({
  name = "scrolling-full-width",
  match = {
    class = "^zen-beta$",
  },
  scrolling_width = 1.0,
})

hl.window_rule({
  name = "picture-in-picture",
  match = {
    title = "^(Picture-in-Picture|Картинка в картинке)$",
  },
  float = true,
  pin = true,
  keep_aspect_ratio = true,
  no_initial_focus = true,
  move = { "monitor_w-window_w-10", "monitor_h-window_h-10" },
})

hl.window_rule({
  name = "floating-dialogs",
  match = {
    class = "^(pavucontrol|org\\.pulseaudio\\.pavucontrol|qt6ct|nwg-look|kvantummanager)$",
  },
  float = true,
  center = true,
  size = { "monitor_w * 0.45", "monitor_h * 0.55" },
})

hl.window_rule({
  name = "steam-dialogs",
  match = {
    class = "^steam$",
    title = "^(Friends List|Settings|Список друзей|Настройки)$",
  },
  float = true,
})

hl.window_rule({
  name = "steam-updater",
  match = {
    class = "^$",
    title = "^(Steam.*)$",
    xwayland = true,
  },
  workspace = "special:silent silent",
  no_initial_focus = true,
  no_anim = true,
})


hl.workspace_rule({
  workspace = "1",
  default = true,
  persistent = true,
  layout = "scrolling"
})

hl.window_rule({
  name = "mpv",
  match = {
    class = "^mpv$",
  },
  idle_inhibit = "focus",
  workspace = "2 silent",
  fullscreen = true,
  no_vrr = true,
})

local launcher_games = {
  ["244210"] = "^Assetto Corsa$",    -- Assetto Corsa (Content Manager)
  ["284160"] = "^BeamNG\\.drive.*$", -- BeamNG.drive
}

local launcher_ids = {}
for id, _ in pairs(launcher_games) do
  table.insert(launcher_ids, id)
end

hl.window_rule({
  name = "games-all",
  match = {
    class = "^(steam_app_.*|.*\\.exe|BeamNG\\.drive)$",
  },
  tag = "+game",
})

hl.window_rule({
  name = "proton-wayland-game-tag",
  match = {
    xdg_tag = "proton-game",
  },
  tag = "+game",
})

hl.window_rule({
  name = "proton-strip-launcher-tag",
  match = {
    class = "^steam_app_(" .. table.concat(launcher_ids, "|") .. ")$",
  },
  tag = "-game",
})

for id, title_regex in pairs(launcher_games) do
  hl.window_rule({
    name = "proton-restore-game-" .. id,
    match = {
      class = "^steam_app_" .. id .. "$",
      title = title_regex,
    },
    tag = "+game",
  })
end

hl.window_rule({
  name = "fullscreen-games",
  match = {
    tag = "game",
  },
  content = "game",
  workspace = "3 silent",
  fullscreen = true,
  border_size = 0,
  rounding = 0,
  no_anim = true,
  no_blur = true,
  no_dim = true,
  no_shadow = true,
  idle_inhibit = "always",
  suppress_event = "fullscreenoutput activate activatefocus",
})

-- 3058630 - Assetto Corsa EVO: prevent brightness flicker on loading/dips
hl.window_rule({
  name = "ac-evo-no-vrr",
  match = {
    class = "(?i)^(steam_app_3058630|assettocorsaevo\\.exe)$",
  },
  no_vrr = true,
})

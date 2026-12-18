-- settings.locals
local browser = "zen-beta"
local terminal = "ghostty"

-- settings.curve
hl.curve("easeOutQuint", {
  points = {
    { 0.23, 1.0 },
    { 0.32, 1.0 },
  },
  type = "bezier",
})
hl.curve("linear", {
  points = {
    { 0.0, 0.0 },
    { 1.0, 1.0 },
  },
  type = "bezier",
})
hl.curve("almostLinear", {
  points = {
    { 0.5,  0.5 },
    { 0.75, 1.0 },
  },
  type = "bezier",
})
hl.curve("quick", {
  points = {
    { 0.15, 0.0 },
    { 0.1,  1.0 },
  },
  type = "bezier",
})

-- settings.animation
hl.animation({
  bezier = "default",
  enabled = true,
  leaf = "global",
  speed = 10,
})
hl.animation({
  bezier = "easeOutQuint",
  enabled = true,
  leaf = "border",
  speed = 5.39,
})
hl.animation({
  bezier = "easeOutQuint",
  enabled = true,
  leaf = "windows",
  speed = 4.79,
})
hl.animation({
  bezier = "easeOutQuint",
  enabled = true,
  leaf = "windowsIn",
  speed = 4.1,
  style = "popin 87%",
})
hl.animation({
  bezier = "linear",
  enabled = true,
  leaf = "windowsOut",
  speed = 1.49,
  style = "popin 87%",
})
hl.animation({
  bezier = "almostLinear",
  enabled = true,
  leaf = "fadeIn",
  speed = 1.73,
})
hl.animation({
  bezier = "almostLinear",
  enabled = true,
  leaf = "fadeOut",
  speed = 1.46,
})
hl.animation({
  bezier = "quick",
  enabled = true,
  leaf = "fade",
  speed = 3.03,
})
hl.animation({
  bezier = "easeOutQuint",
  enabled = true,
  leaf = "layers",
  speed = 3.81,
})
hl.animation({
  bezier = "easeOutQuint",
  enabled = true,
  leaf = "layersIn",
  speed = 4.0,
  style = "fade",
})
hl.animation({
  bezier = "linear",
  enabled = true,
  leaf = "layersOut",
  speed = 1.5,
  style = "fade",
})
hl.animation({
  bezier = "almostLinear",
  enabled = true,
  leaf = "fadeLayersIn",
  speed = 1.79,
})
hl.animation({
  bezier = "almostLinear",
  enabled = true,
  leaf = "fadeLayersOut",
  speed = 1.39,
})
hl.animation({
  bezier = "almostLinear",
  enabled = true,
  leaf = "workspaces",
  speed = 1.94,
  style = "fade",
})
hl.animation({
  bezier = "almostLinear",
  enabled = true,
  leaf = "workspacesIn",
  speed = 1.21,
  style = "fade",
})
hl.animation({
  bezier = "almostLinear",
  enabled = true,
  leaf = "workspacesOut",
  speed = 1.94,
  style = "fade",
})

-- settings.config
hl.config({
  animations = {
    enabled = true,
  },
  decoration = {
    active_opacity = 1.0,
    blur = {
      enabled = true,
      passes = 1,
      size = 2,
      vibrancy = 0.1696,
    },
    inactive_opacity = 1.0,
    rounding = 0,
    rounding_power = 4,
    shadow = {
      enabled = true,
      range = 4,
      render_power = 3,
    },
    wobble = {
      enabled = true,
    },
  },
  dwindle = {
    preserve_split = true,
  },
  general = {
    allow_tearing = false,
    border_size = 3,
    gaps_in = 2,
    gaps_out = 6,
    layout = "dwindle",
    resize_on_border = false,
  },
  group = {
    groupbar = {},
  },
  input = {
    follow_mouse = 1,
    kb_layout = "de",
    kb_variant = "nodeadkeys",
    sensitivity = 0,
    touchpad = {
      natural_scroll = false,
    },
  },
  master = {
    new_status = "master",
  },
  misc = {
    disable_hyprland_logo = true,
    force_default_wallpaper = 0,
  },
})

-- settings.env
hl.env("XCURSOR_SIZE", "12")
hl.env("HYPRCURSOR_SIZE", "12")
hl.env("NIXOS_OZONE_WL", "1")

-- settings.monitor
hl.monitor({
  mode = "preferred",
  output = "eDP-1",
  position = "auto",
  scale = 1,
})
hl.monitor({
  mode = "2560x1440@120",
  output = "HDMI-A-1",
  position = "auto",
  scale = "auto",
})
hl.monitor({
  disabled = true,
  output = "DP-1",
})
hl.monitor({
  disabled = true,
  output = "DP-2",
})

-- settings.window_rule
hl.window_rule({
  match = { class = "^(zen-beta)$" },
  monitor = 1,
  no_blur = true,
})
hl.window_rule({
  match = { class = "^(heroic)$" },
  workspace = 3,
  no_initial_focus = true,
})
hl.window_rule({
  match = {
    class = "^(com.mitchellh.ghostty)$",
  },
  monitor = 0,
})
hl.window_rule({
  match = {
    class = ".*",
  },
  suppress_event = "maximize",
})
hl.window_rule({
  match = { class = "^(spotify)$" },
  monitor = 0,
  no_initial_focus = true,
})
hl.window_rule({
  match = {
    class = "zoom",
    title = "Zoom Workplace",
  },
  no_initial_focus = true,
})
hl.window_rule({
  match = {
    class = "zoom",
    title = "menu window",
  },
  float = true,
  move = "onscreen cursor",
  no_initial_focus = true,
})

-- Zen extension windows
hl.on("window.open", function(w)
  if w.class ~= "zen-beta" then return end
  if w.initial_title ~= "Zen Browser" then return end

  local ff_windows = hl.get_windows({ class = "zen-beta" })
  if #ff_windows <= 1 then return end

  hl.dispatch(hl.dsp.window.float({ action = "set", window = w }))

  local sub
  sub = hl.on("window.title", function(tw)
    if tw.address ~= w.address then return end
    if tw.title == ""
        or tw.title == "Zen Beta"
        or tw.title == "about:blank"
        or tw.title:match("^about:.*Zen Beta$") then
      return
    end

    sub:remove()

    if tw.title:match("^Extension:") then
      hl.dispatch(hl.dsp.window.resize({ x = 800, y = 600, window = tw }))
      hl.dispatch(hl.dsp.window.center({ window = tw }))
      hl.dispatch(hl.dsp.focus({ window = tw }))
    else
      hl.dispatch(hl.dsp.window.float({ action = "unset", window = tw }))
    end
  end)
end)

-- Little Zen
hl.on("window.open", function(w)
  if w.class ~= "zen-beta" then return end
  if w.initial_title ~= "Little Zen" then return end

  hl.dispatch(hl.dsp.window.float({ action = "set", window = w }))
  hl.dispatch(hl.dsp.window.resize({ x = 800, y = 600, window = w }))
  hl.dispatch(hl.dsp.window.center({ window = w }))
  hl.dispatch(hl.dsp.focus({ window = w }))
end)
hl.bind("CTRL + O", function()
  local active = hl.get_active_window()

  if active and active.class == "zen-beta" and active.initial_title == "Little Zen" then
    local windows = hl.get_windows({ class = "zen-beta" })
    for _, w in ipairs(windows) do
      if w.initial_title ~= "Little Zen" then
        hl.dispatch(hl.dsp.send_shortcut({ mods = "CTRL", key = "O" }))
        hl.dispatch(hl.dsp.focus({ window = w }))
        return
      end
    end
  end

  -- Pass Ctrl+O through if not in Little Zen (or no main Zen window was found)
  hl.dispatch(hl.dsp.send_shortcut({ mods = "CTRL", key = "O" }))
end)

-- Autostart
hl.on("hyprland.start", function()
  hl.exec_cmd(terminal)
  hl.exec_cmd(browser)
  hl.exec_cmd("waybar")
  hl.exec_cmd("hyprsunset -t 5200")
  hl.exec_cmd("systemctl --user start hyprpolkitagent")
  hl.exec_cmd("hyprnotify")
  hl.exec_cmd("gnome-keyring-daemon --start --components=secrets")
  hl.exec_cmd("discord --start-minimized")
end)

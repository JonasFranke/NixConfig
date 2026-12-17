-- settings.config
hl.config({
  general = {
    gaps_in = 5,
    gaps_out = 8,
    border_size = 2,
    resize_on_border = false,
    allow_tearing = false,
    layout = "dwindle",
  },
  decoration = {
    rounding = 8,
    rounding_power = 4,
    active_opacity = 1.0,
    inactive_opacity = 1.0,
    wobble = {
      enabled = true,
    },
    shadow = {
      enabled = true,
      range = 4,
      render_power = 3,
    },
    blur = {
      enabled = true,
      size = 2,
      passes = 1,
      vibrancy = 0.1696,
    },
  },
  dwindle = {
    preserve_split = true,
  },
  master = {
    new_status = "master",
  },
  misc = {
    force_default_wallpaper = 0,
    disable_hyprland_logo = true,
  },
  input = {
    kb_layout = "de",
    kb_variant = "nodeadkeys",
    follow_mouse = 1,
    sensitivity = 0,
    touchpad = {
      natural_scroll = true,
    },
  },
})

-- settings.monitor
hl.monitor({
  output = "eDP-1",
  mode = "preferred",
  position = "auto",
  scale = 1,
})
hl.monitor({
  output = "HDMI-A-1",
  mode = "preferred",
  position = "auto-up",
  scale = 1,
})
hl.monitor({
  output = "DP-1",
  mode = "preferred",
  position = "auto-up",
  scale = 1.5,
})
hl.monitor({
  output = "desc:Acer Technologies XZ322QU V3 000000000000",
  mode = "preferred",
  position = "auto-up",
  scale = "auto",
})

-- settings.curve
hl.curve("easeOutQuint", {
  type = "bezier",
  points = {
    { 0.23, 1 },
    { 0.32, 1 },
  },
})
hl.curve("easeInOutCubic", {
  type = "bezier",
  points = {
    { 0.65, 0.05 },
    { 0.36, 1 },
  },
})
hl.curve("linear", {
  type = "bezier",
  points = {
    { 0, 0 },
    { 1, 1 },
  },
})
hl.curve("almostLinear", {
  type = "bezier",
  points = {
    { 0.5,  0.5 },
    { 0.75, 1.0 },
  },
})
hl.curve("quick", {
  type = "bezier",
  points = {
    { 0.15, 0 },
    { 0.1,  1 },
  },
})

-- settings.animation
hl.animation({
  leaf = "global",
  enabled = true,
  speed = 10,
  bezier = "default",
})
hl.animation({
  leaf = "border",
  enabled = true,
  speed = 5.39,
  bezier = "easeOutQuint",
})
hl.animation({
  leaf = "windows",
  enabled = true,
  speed = 4.79,
  bezier = "easeOutQuint",
})
hl.animation({
  leaf = "windowsIn",
  enabled = true,
  speed = 4.1,
  bezier = "easeOutQuint",
  style = "popin 87%",
})
hl.animation({
  leaf = "windowsOut",
  enabled = true,
  speed = 1.49,
  bezier = "linear",
  style = "popin 87%",
})
hl.animation({
  leaf = "fadeIn",
  enabled = true,
  speed = 1.73,
  bezier = "almostLinear",
})
hl.animation({
  leaf = "fadeOut",
  enabled = true,
  speed = 1.46,
  bezier = "almostLinear",
})
hl.animation({
  leaf = "fade",
  enabled = true,
  speed = 3.03,
  bezier = "quick",
})
hl.animation({
  leaf = "layers",
  enabled = true,
  speed = 3.81,
  bezier = "easeOutQuint",
})
hl.animation({
  leaf = "layersIn",
  enabled = true,
  speed = 4,
  bezier = "easeOutQuint",
  style = "fade",
})
hl.animation({
  leaf = "layersOut",
  enabled = true,
  speed = 1.5,
  bezier = "linear",
  style = "fade",
})
hl.animation({
  leaf = "fadeLayersIn",
  enabled = true,
  speed = 1.79,
  bezier = "almostLinear",
})
hl.animation({
  leaf = "fadeLayersOut",
  enabled = true,
  speed = 1.39,
  bezier = "almostLinear",
})
hl.animation({
  leaf = "workspaces",
  enabled = true,
  speed = 1.94,
  bezier = "almostLinear",
  style = "fade",
})
hl.animation({
  leaf = "workspacesIn",
  enabled = true,
  speed = 1.21,
  bezier = "almostLinear",
  style = "fade",
})
hl.animation({
  leaf = "workspacesOut",
  enabled = true,
  speed = 1.94,
  bezier = "almostLinear",
  style = "fade",
})

-- settings.bind
local mod = "SUPER"
hl.bind("switch:on:Lid Switch", hl.dsp.exec_cmd("hyprlock"), {
  locked = true,
})

for i = 1, 9 do
  local workspace = tostring(i)
  local key = "code:1" .. tostring(i - 1)
  hl.bind(mod .. " + " .. key, hl.dsp.focus({ workspace = workspace }))
  hl.bind(mod .. " + SHIFT + " .. key, hl.dsp.window.move({ workspace = workspace }))
end

-- settings.window_rule
hl.window_rule({
  match = { class = "^zen-beta$", initial_title = "negative:^Little Zen$" },
  workspace = "2",
})
hl.window_rule({
  match = { class = "^zen-beta$" },
  no_blur = true,
})
hl.window_rule({
  match = { class = "^texstudio$" },
  workspace = "3",
})
hl.window_rule({
  match = { class = "^com.mitchellh.ghostty$" },
  workspace = "1",
})
hl.window_rule({
  match = { class = ".*" },
  suppress_event = "maximize",
})
-- IntelliJ IDEA: suppress animation and auto-focus for floating popups
hl.window_rule({
  match = {
    class = "^jetbrains-.*$",
    title = "^win.*$",
  },
  no_anim = true,
  no_focus = true,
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
  hl.exec_cmd("zen-beta")
  hl.exec_cmd("ghostty")
  hl.exec_cmd("waybar & hyprsunset -t 5500 & hyprnotify")
  hl.exec_cmd("systemctl --user start hyprpolkitagent")
end)

---@module 'hl'

hl.config({
	debug = {
		disable_logs = false,
	},
})

----------------
--- MONITORS ---
----------------
hl.monitor({
	output = "",
	mode = "preferred",
	position = "auto",
	scale = 1,
})

-------------------
--- MY PROGRAMS ---
-------------------

local terminal = "foot"
local fileManager = "dolphin"
local screenshot = "hyprshot -m region"

-----------------------------
--- ENVIRONMENT VARIABLES ---
-----------------------------

-- source = $configs/env.conf -> requires manual conversion
-- local env = require("env")
-- TODO: convert $configs/env.conf to .lua and use require()
require("configs/env")

---------------------
--- LOOK AND FEEL ---
---------------------

-- ----- general -----
-- https://wiki.hyprland.org/Configuring/Variables/#general
hl.config({
	general = {
		gaps_in = 0,
		gaps_out = 0,
		border_size = 2,
		-- https://wiki.hyprland.org/Configuring/Variables/#variable-types for info about colors
		-- Set to true enable resizing windows by clicking and dragging on borders and gaps
		resize_on_border = false,
		-- Please see https://wiki.hyprlanid.org/Configuring/Tearing/ before you turn this on
		allow_tearing = false,
		layout = "scrolling",
		col = {
			active_border = { colors = { "rgba(33ccffee)", "rgba(00ff99ee)" }, angle = 45 },
			inactive_border = "rgba(595959aa)",
		},
	},
})
-- snap
hl.config({
  general = {
    snap = {
      enabled = true;
    }
  },
})

-- ----- decoration -----
-- https://wiki.hyprland.org/Configuring/Variables/#decoration
hl.config({
	decoration = {
		rounding = 4,
		-- Change transparency of focused and unfocused windows
		active_opacity = 1.0,
		inactive_opacity = 1.0,

    -- blur
		blur = {
			enabled = true,
			size = 8,
			passes = 2,
			ignore_opacity = true,
			new_optimizations = true,
			noise = 0.2,
			vibrancy = 0.2696,
		},

    -- shadow
    shadow = {
      enabled = false,
		   range = 4,
		   render_power = 3,
		   color = "0xee1a1a1a",
    },

    -- glow
    -- glow = {
    --   enabled = true,
    --   color_inactive = "0000000000",
    -- },

    -- motion blur
    motion_blur = {
      enabled = false,
    },

    -- wobble
    -- wobble = {
    --   enabled = true,
    -- },
	},
})

-- ----- animations -----
hl.curve("OutBack", { type = "bezier", points = { { 0.15, 1.39 }, { 0.76, 0.96 } } })
hl.curve("OutCubic", { type = "bezier", points = { { 0.33, 1 }, { 0.68, 1 } } })
hl.curve("Spring1", { type = "spring", mass = 1, stiffness = 200, dampening = 20 })
hl.animation({ leaf = "global", enabled = true, speed = 5, spring = "Spring1" })
hl.animation({ leaf = "workspaces", enabled = true, speed = 4, bezier = "OutCubic", style = "slidevert" ,})
-- hl.animation({ leaf = "workspacesIn", enabled = true, speed = 6, bezier = "default", style = "slide" })
-- hl.animation({ leaf = "workspacesOut", enabled = true, speed = 6, bezier = "default", style = "slidefade" })
-- hl.animation({ leaf = "windows", enabled = true, speed = 10, spring = "my_epic_spring", style = "slide"})
-- hl.animation({ leaf = "fade", enabled = 0 })
-- hl.animation({ leaf = "windows", enabled = true, speed = 5.5, bezier = "myBezier", style = "slide" })
-- hl.animation({ leaf = "windowsOut", enabled = true, speed = 6.5, bezier = "myBezier", style = "popin" })
-- hl.animation({ leaf = "border", enabled = true, speed = 10, bezier = "default" })
-- hl.animation({ leaf = "borderangle", enabled = true, speed = 8, bezier = "default" })
-- hl.animation({ leaf = "fade", enabled = true, speed = 9, bezier = "default" })
-- hl.animation({ leaf = "layers", enabled = true, speed = 6, bezier = "myBezier", style = "slide" })



hl.config({
	dwindle = {
		--     pseudotile = true # Master switch for pseudotiling. Enabling is bound to mainMod + P in the keybinds section below
		preserve_split = true,
	},
})


------------
--- misc ---
------------

-- https://wiki.hyprland.org/Configuring/Variables/#misc
hl.config({
	misc = {
		force_default_wallpaper = -1,
		-- Set to 0 or 1 to disable the anime mascot wallpapers
		disable_hyprland_logo = false,
		-- If true disables the random hyprland logo / anime girl background. :(

    vrr = 0,
	},

  render = {
    direct_scanout = 0,
  },
})

-------------
--- INPUT ---
-------------

-- https://wiki.hyprland.org/Configuring/Variables/#input

hl.config({
	input = {
		kb_layout = "us",
		-- 跟随鼠标移动聚焦
		follow_mouse = 0,
		accel_profile = "flat",
		sensitivity = 0,
		-- -1.0 - 1.0, 0 means no modification.
		touchpad = {
			natural_scroll = true,
		},
	},
})

----------------
--- GESTURES ---
----------------
-- hl.config({
-- 	gestures = {
-- 		gesture = { 3, "down", "mod:ALT", "close" },
-- 		gesture = { 3, "up", "mod:SUPER", "scale:1.5", "fullscreen" },
-- 		-- gesture = 3, left, scale: 1.5, float
-- 		gesture = { 3, "vertical", "workspace" },
-- 		gesture = { 3, "right", "dispatcher", "movefocus", "l" },
-- 		gesture = { 3, "left", "dispatcher", "movefocus", "r" },
-- 	},
-- })

-- hl.gesture({ fingers = 3, direction = "down", modifier = "ALT", dispatcher = "close" })
-- hl.gesture({ fingers = 3, direction = "up", modifier = "SUPER", dispatcher = "scale:1.5", dispatcher = "fullscreen" })
-- hl.gesture({ fingers = 3, direction = "vertical", dispatcher = "workspace" })
-- hl.gesture({ fingers = 3, direction = "right", dispatcher = "movefocus", arg = "l" })
-- hl.gesture({ fingers = 3, direction = "left", dispatcher = "movefocus", arg = "r" })

-- Example per-device config
-- See https://wiki.hyprland.org/Configuring/Keywords/#per-device-input-configs for more

hl.device({
	name = "epic-mouse-v1",
	sensitivity = -0.5,
})

--------------------
--- KEYBINDINGSS ---
--------------------

-- source = $configs/keybinds.conf -> requires manual conversion
-- local keybinds = require("keybinds")
-- TODO: convert $configs/keybinds.conf to .lua and use require()
require("configs/keybinds")

------------------------------
--- WINDOWS AND WORKSPACES ---
------------------------------

-- windowrulev2 = suppressevent maximize, class:.*
-- TODO: manual review: windowrulev = "match:class ^(.*polkit-kde.*)$", "float"
-- TODO: manual review: windowrulev = "match:class ^(.*pavucontrol*.)$", "float"

hl.window_rule({
	name = "fix-xwayland-drags",
	match = {
		class = "^$",
		title = "^$",
		xwayland = true,
		float = true,
		fullscreen = false,
		pin = false,
	},
	no_focus = true,
})

-- Hyprland-run windowrule

hl.window_rule({
	name = "move-hyprland-run",
	match = {
		class = "hyprland-run",
	},
	move = { 20, "monitor_h-120" },
	float = true,
})

hl.window_rule({
    match = { class = "org.pulseaudio.pavucontrol" },  -- 匹配窗口类别
    float = true,                       -- 强制浮动
    size = { "1200", "800" },
    move = { "monitor_w - 1200 - 2", "36" }  -- 右上角
})

-- hl.window_rule({
--     match = { class = "hyprpolkitagent" },  -- 匹配窗口类别
--     float = true,
-- })


-----------------
--- Autostart ---
-----------------

-- exec-once = mpvpaper -vps -o "--loop --no-audio video-sync=display-vdrop hwdec=auto panscan=1.0" '*' $HOME/Pictures/wpp/3533272074/芙宁娜furina.mp4
-- exec-once = hyprpaper

hl.on("hyprland.start", function()
	hl.exec_cmd("awww-daemon")
	local home = os.getenv("HOME")
	hl.exec_cmd(home .. "/.config/hypr/scripts/wallpaper.sh b")
	hl.exec_cmd("hypridle")
	hl.exec_cmd("waybar")
	hl.exec_cmd("swaync")
	hl.exec_cmd("systemctl --user start hyprpolkitagent")
	hl.exec_cmd("fcitx5 --replace -d")
	hl.exec_cmd("wl-paste --type text --watch cliphist store")
	hl.exec_cmd("wl-paste --type image --watch cliphist store")
	hl.exec_cmd("sleep 2 ;mpv " .. home .. "/.config/hypr/scripts/mac.mp3")
  hl.exec_cmd("dbus-update-activation-environment --systemd HYPRLAND_INSTANCE_SIGNATURE")
	-- hl.exec_cmd("dbus-update-activation-environment --systemd HYPRLAND_INSTANCE_SIGMATURE")
	hl.exec_cmd("dbus-update-activation-environment --all")
	hl.exec_cmd("kbuildsycoca6 --noincremental")
end)

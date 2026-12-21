---@module 'hl'

-- See https://wiki.hyprland.org/Configuring/Keywords/

local mainMod = "SUPER"

local terminal = "foot" -- 与主配置文件保持一致
local screenshot = "hyprshot -m region"
local home = os.getenv("HOME")

-- 切换布局change layout
-- hl.bind(mainMod .. " + " .. "ALT" .. " + " .. 1, hl.dsp.exec_cmd("hyprctl keyword general:layout scrolling"))
-- hl.bind(mainMod .. " + " .. "ALT" .. " + " .. 2, hl.dsp.exec_cmd("hyprctl keyword general:layout dwindle"))
-- hl.bind(mainMod .. " + " .. "ALT" .. " + " .. 3, hl.dsp.exec_cmd("hyprctl keyword general:layout master"))

hl.bind(mainMod .. " + " .. "return", hl.dsp.exec_cmd(terminal))
hl.bind(mainMod .. " + F", hl.dsp.exec_cmd(terminal, { float = true, size = { 1300, 800 },}))
hl.bind(mainMod .. " + " .. "Q", hl.dsp.window.close())
hl.bind("ALT + CTRL" .. " + " .. "E", hl.dsp.exit())
hl.bind("ALT + CTRL" .. " + " .. "L", hl.dsp.exec_cmd("hyprlock"))
hl.bind(mainMod .. " + " .. "d", hl.dsp.exec_cmd("pkill wofi || wofi --show drun"))
hl.bind(mainMod .. " + " .. "r", hl.dsp.exec_cmd("pkill wofi || wofi --show run"))
hl.bind("ALT" .. " + " .. "space", hl.dsp.window.float())
hl.bind(mainMod .. " + " .. "space", hl.dsp.window.fullscreen())
hl.bind(mainMod .. " + " .. "Print", hl.dsp.exec_cmd(screenshot))
hl.bind(mainMod .. " + " .. "SHIFT" .. " + " .. "P", hl.dsp.exec_cmd(screenshot))
hl.bind(
	mainMod .. " + " .. "P",
	hl.dsp.exec_cmd("pkill wofi || cliphist list| wofi -S dmenu| cliphist decode| wl-copy")
)
hl.bind(mainMod .. " + " .. "w", hl.dsp.exec_cmd("pkill wofi || " .. home .. "/.config/hypr/scripts/wallpaper.sh"))

-- Change focus to another window
-- Move focus with mainMod + arrow keys
hl.bind(mainMod .. " + " .. "left", hl.dsp.focus({ direction = "left" }))
hl.bind(mainMod .. " + " .. "right", hl.dsp.focus({ direction = "right" }))
hl.bind(mainMod .. " + " .. "up", hl.dsp.focus({ direction = "up" }))
hl.bind(mainMod .. " + " .. "down", hl.dsp.focus({ direction = "down" }))
hl.bind(mainMod .. " + " .. "H", hl.dsp.focus({ direction = "left" }))
hl.bind(mainMod .. " + " .. "L", hl.dsp.focus({ direction = "right" }))
hl.bind(mainMod .. " + " .. "K", hl.dsp.focus({ direction = "up" }))
hl.bind(mainMod .. " + " .. "J", hl.dsp.focus({ direction = "down" }))
hl.bind(mainMod .. " + " .. "Tab", hl.dsp.window.cycle_next())

-- Switch workspaces with mainMod + [0-9]
hl.bind(mainMod .. " + " .. 1, hl.dsp.focus({ workspace = 1 }))
hl.bind(mainMod .. " + " .. 2, hl.dsp.focus({ workspace = 2 }))
hl.bind(mainMod .. " + " .. 3, hl.dsp.focus({ workspace = 3 }))
hl.bind(mainMod .. " + " .. 4, hl.dsp.focus({ workspace = 4 }))
hl.bind(mainMod .. " + " .. 5, hl.dsp.focus({ workspace = 5 }))
hl.bind(mainMod .. " + " .. 6, hl.dsp.focus({ workspace = 6 }))
hl.bind(mainMod .. " + " .. 7, hl.dsp.focus({ workspace = 7 }))
hl.bind(mainMod .. " + " .. 8, hl.dsp.focus({ workspace = 8 }))
hl.bind(mainMod .. " + " .. 9, hl.dsp.focus({ workspace = 9 }))
hl.bind(mainMod .. " + " .. 0, hl.dsp.focus({ workspace = 10 }))

-- swap active window to a diretion with mainMod + SHIFT + hjkl/arrow
-- hl.bind(mainMod .. " + " .. "SHIFT" .. " + " .. "H", hl.dsp.layout("swapcol l"))
-- hl.bind(mainMod .. " + " .. "SHIFT" .. " + " .. "L", hl.dsp.layout("swapcol r"))
hl.bind(mainMod .. " + " .. "SHIFT" .. " + " .. "k", hl.dsp.window.swap({ direction = "up" }))
hl.bind(mainMod .. " + " .. "SHIFT" .. " + " .. "j", hl.dsp.window.swap({ direction = "down" }))
hl.bind(mainMod .. " + " .. "SHIFT" .. " + " .. "h", hl.dsp.window.swap({ direction = "left" }))
hl.bind(mainMod .. " + " .. "SHIFT" .. " + " .. "l", hl.dsp.window.swap({ direction = "right" }))
hl.bind(mainMod .. " + " .. "SHIFT" .. " + " .. "UP", hl.dsp.window.swap({ direction = "up" }))
hl.bind(mainMod .. " + " .. "SHIFT" .. " + " .. "DOWN", hl.dsp.window.swap({ direction = "down" }))
hl.bind(mainMod .. " + " .. "SHIFT" .. " + " .. "LEFT", hl.dsp.window.swap({ direction = "left" }))
hl.bind(mainMod .. " + " .. "SHIFT" .. " + " .. "RIGHT", hl.dsp.window.swap({ direction = "right" }))


-- Move active window to a diretion with ALT + SHIFT + hjkl/arrow
hl.bind("ALT" .. " + " .. "SHIFT" .. " + " .. "k", hl.dsp.window.move({ direction = "up" }))
hl.bind("ALT" .. " + " .. "SHIFT" .. " + " .. "j", hl.dsp.window.move({ direction = "down" }))
hl.bind("ALT" .. " + " .. "SHIFT" .. " + " .. "h", hl.dsp.window.move({ direction = "left" }))
hl.bind("ALT" .. " + " .. "SHIFT" .. " + " .. "l", hl.dsp.window.move({ direction = "right" }))
hl.bind("ALT" .. " + " .. "SHIFT" .. " + " .. "UP", hl.dsp.window.move({ direction = "up" }))
hl.bind("ALT" .. " + " .. "SHIFT" .. " + " .. "DOWN", hl.dsp.window.move({ direction = "down" }))
hl.bind("ALT" .. " + " .. "SHIFT" .. " + " .. "LEFT", hl.dsp.window.move({ direction = "left" }))
hl.bind("ALT" .. " + " .. "SHIFT" .. " + " .. "RIGHT", hl.dsp.window.move({ direction = "right" }))

-- Move active window to a workspace with mainMod + SHIFT + [0-9]
hl.bind(mainMod .. " + " .. "SHIFT" .. " + " .. 1, hl.dsp.window.move({ workspace = 1 }))
hl.bind(mainMod .. " + " .. "SHIFT" .. " + " .. 2, hl.dsp.window.move({ workspace = 2 }))
hl.bind(mainMod .. " + " .. "SHIFT" .. " + " .. 3, hl.dsp.window.move({ workspace = 3 }))
hl.bind(mainMod .. " + " .. "SHIFT" .. " + " .. 4, hl.dsp.window.move({ workspace = 4 }))
hl.bind(mainMod .. " + " .. "SHIFT" .. " + " .. 5, hl.dsp.window.move({ workspace = 5 }))
hl.bind(mainMod .. " + " .. "SHIFT" .. " + " .. 6, hl.dsp.window.move({ workspace = 6 }))
hl.bind(mainMod .. " + " .. "SHIFT" .. " + " .. 7, hl.dsp.window.move({ workspace = 7 }))
hl.bind(mainMod .. " + " .. "SHIFT" .. " + " .. 8, hl.dsp.window.move({ workspace = 8 }))
hl.bind(mainMod .. " + " .. "SHIFT" .. " + " .. 9, hl.dsp.window.move({ workspace = 9 }))
hl.bind(mainMod .. " + " .. "SHIFT" .. " + " .. 0, hl.dsp.window.move({ workspace = 10 }))

-- resizewindow with keyboard
hl.bind(mainMod .. " + CTRL + H", hl.dsp.window.resize({ x = -55, y = 0, relative = true }))
hl.bind(mainMod .. " + CTRL + L", hl.dsp.window.resize({ x = 55, y = 0, relative = true }))
hl.bind(mainMod .. " + CTRL + K", hl.dsp.window.resize({ x = 0, y = -38, relative = true }))
hl.bind(mainMod .. " + CTRL + J", hl.dsp.window.resize({ x = 0, y = 38, relative = true }))
hl.bind(mainMod .. " + CTRL + LEFT", hl.dsp.window.resize({ x = -55, y = 0, relative = true }))
hl.bind(mainMod .. " + CTRL + RIGHT", hl.dsp.window.resize({ x = 55, y = 0, relative = true }))
hl.bind(mainMod .. " + CTRL + UP", hl.dsp.window.resize({ x = 0, y = -38, relative = true }))
hl.bind(mainMod .. " + CTRL + DOWN", hl.dsp.window.resize({ x = 0, y = 38, relative = true }))

-- Example special workspace (scratchpad)
hl.bind(mainMod .. " + " .. "S", hl.dsp.workspace.toggle_special("magic"))
hl.bind(mainMod .. " + " .. "SHIFT" .. " + " .. "S", hl.dsp.window.move({ workspace = "special:magic" }))
-- hl.bind(mainMod .. " + " .. "CTRL" .. " + " .. "S", hl.dsp.window.move({ direction = "+0" }))

-- Scroll through existing workspaces with mainMod + scroll
hl.bind(mainMod .. " + " .. "mouse_down", hl.dsp.focus({ workspace = "e+1" }))
hl.bind(mainMod .. " + " .. "mouse_up", hl.dsp.focus({ workspace = "e-1" }))

-- Move/resize windows with mainMod + LMB/RMB and dragging
hl.bind(mainMod .. " + " .. "mouse:272", hl.dsp.window.drag(), { mouse = true })
hl.bind(mainMod .. " + " .. "mouse:273", hl.dsp.window.resize(), { mouse = true })

local hostname = require("lua/utils").get_hostname()
local monitors = require("lua/monitors")
monitors.setup()
local appearance = require("lua/appearance")
appearance.setup()

-- AUTOSTART
hl.on("hyprland.start", function()
	if hostname == "nixos-desktop" then
		hl.exec_cmd("hyprctl output create headless STREAM")
	end

	hl.exec_cmd("kitty", { workspace = 3 })
	-- I could do launching apps at startup like this, but i don't want to enable xp waste
	for _, app in ipairs({ "firefox", "obsidian", "sone" }) do
		hl.exec_cmd(app)
	end
end)

-- ENVIRONMENT VARIABLES
hl.env("XCURSOR_SIZE", "24")
hl.env("HYPRCURSOR_SIZE", "24")

-- CONFIG
hl.config({
	general = {
		layout = "master",
	},

	debug = {
		disable_logs = true,
	},

	misc = {
		allow_session_lock_restore = true,
		disable_autoreload = false,
		disable_hyprland_logo = true, -- If true disables the random hyprland logo / anime girl background. :(
		disable_splash_rendering = true,
		force_default_wallpaper = 1, -- Set to 0 or 1 to disable the anime mascot wallpapers
	},

	-- makes windows like bspwm
	dwindle = {
		preserve_split = true,
	},

	-- master stack like dwm
	master = {
		new_status = "slave",
		mfact = 0.55,
	},

	-- scrolling like niri
	scrolling = {
		fullscreen_on_one_column = true,
	},
})

-- zoom indicator
local function updateDots()
	for _, ws in ipairs(hl.get_workspaces()) do
		local id = tostring(ws.id)

		if ws.id > 0 and (ws.name == id or ws.name == id .. " 󰍉") then
			local win = ws.fullscreen_window
			local name = (win and win.fullscreen == 1) and id .. " 󰍉" or id

			if ws.name ~= name then
				hl.dispatch(hl.dsp.workspace.rename({
					workspace = ws,
					name = name,
				}))
			end
		end
	end
end

for _, event in ipairs({
	"window.fullscreen",
	"window.move_to_workspace",
	"window.open",
	"window.destroy",
	"config.reloaded",
}) do
	hl.on(event, function()
		hl.timer(updateDots, { timeout = 10, type = "oneshot" })
	end)
end

require("lua/input")

-- rules for workspace assignments, etc.
require("lua/rules")

-- For Noctalia Color templates
require("noctalia").apply_theme()

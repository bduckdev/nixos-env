local utils = require("lua/utils")
local hostname = utils.get_hostname()

-- Handles monitor setup and workspace assignment
local builtin = { output = "eDP-1", mode = "1900x1200@60", position = "auto", scale = 1 }

-- Monitor Configurations
local asus_27inch_5k = {
	output = "desc:ASUSTek COMPUTER INC XG27JCG",
	mode = "5120x2880@120",
	position = "auto",
	scale = 2,
}

local asus_16inch_hd = {
	output = "desc:ASUSTek COMPUTER INC MQ16FC",
	mode = "1920x1200@60",
	disabled = true,
	position = "auto",
	scale = 1.25,
	--	transform = 1,
}

local virtual_moonlight = {
	output = "STREAM",
	mode = "1920x1080@60",
	position = "auto",
	scale = 1,
}

local Monitors = {
	primary = builtin,
	secondary = asus_16inch_hd,
}

-- Sets up persistent workspaces. secondary_monitor is optional
local function set_workspaces(primary_monitor, secondary_monitor)
	for i = 1, 10 do
		hl.workspace_rule({
			monitor = primary_monitor.ouput,
			workspace = tostring(i),
			default = i == 3,
			persistent = true,
		})
	end

	if secondary_monitor == nil then
		return
	end

	for i = 11, 12 do
		hl.workspace_rule({ monitor = secondary_monitor.output, workspace = tostring(i), persistent = true })
	end
end

-- Checks connected monitors and sets up monitors accordingly
function Monitors.update()
	local docked = false
	local hyprland_monitors = hl.get_monitors({ all = true })

	for _, monitor in ipairs(hyprland_monitors) do
		-- it would be nicer to check for caldigit, but checking for asus is fine
		if monitor.description:find(asus_27inch_5k.output:gsub("^desc:", ""), 1, true) then
			docked = true
			break
		end
	end

	if docked then
		Monitors.primary = asus_27inch_5k
	else
		Monitors.primary = builtin
	end

	hl.monitor({ output = builtin.output, disabled = docked })

	if not Monitors.secondary.disabled then
		set_workspaces(Monitors.primary, Monitors.secondary)
	else
		set_workspaces(Monitors.primary, nil)
	end
end

function Monitors.setup()
	if hostname == "nixos-desktop" then
		hl.monitor(virtual_moonlight)
	elseif hostname == "nixos-laptop" then
		hl.monitor(builtin)
	end

	hl.monitor(asus_27inch_5k)
	hl.monitor(asus_16inch_hd)

	Monitors.update()
end

function Monitors.toggle_secondary()
	Monitors.secondary.disabled = not Monitors.secondary.disabled
	Monitors.setup()
end

hl.on("monitor.added", Monitors.update)
hl.on("monitor.removed", Monitors.update)

return Monitors

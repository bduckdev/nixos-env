local Utils = {}

-- Merge two tables together
function Utils.merge(a, b)
	local result = {}
	for k, v in ipairs(a) do
		result[k] = v
	end
	for k, v in ipairs(b) do
		result[k] = v
	end
	return result
end

-- Gets the hostname of the current machine with a guard for machines not setup
function Utils.get_hostname()
	local hosts = {
		["nixos-laptop"] = true,
		["nixos-desktop"] = true,
	}
	local file = assert(io.open("/etc/hostname", "r"))
	local hostname = file:read("*l")
	file:close()
	assert(hosts[hostname], "Hyprland not configured for current host: " .. tostring(hostname))
	return hostname
end

-- Debounce an event
local pending_update
function Utils.schedule_event(cb)
	if pending_update then
		pending_update:set_enabled(false)
	end

	pending_update = hl.timer(function()
		cb()
	end, {
		timeout = 2000,
		type = "oneshot",
	})
end

return Utils

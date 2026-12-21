-- Window Rules

-- Assignments

---- Workspace 1: Floating
--hl.window_rule({
--	name = "workspace-1-floating",
--	match = {
--		workspace = "1",
--	},
--	float = true,
--})
-- Workspace 2: Informational GUI Apps
hl.window_rule({
	match = { class = "^Chatgpt$" },
	workspace = "2",
})
hl.window_rule({
	match = { class = "^readest$" },
	workspace = "2",
})
-- Workspace 3: Terminal
-- Workspace 4: Browser
hl.window_rule({
	match = { class = "^helium$" },
	workspace = "4 silent",
})
hl.window_rule({
	match = { class = "^firefox$" },
	workspace = "4 silent",
})
-- Workspace 5: Obsidian/Zotero
hl.window_rule({
	match = { class = "^md.obsidian.Obsidian$" },
	workspace = "5 silent",
})
-- Workspace 7: LibreOffice
hl.window_rule({
	match = { class = "^libreoffice.*$" },
	workspace = "7",
})
hl.window_rule({
	match = { class = "^soffice" },
	workspace = "7",
})
-- Workspace 8: Hypervisors
hl.window_rule({
	match = { class = "^com.moonlight_stream.Moonlight$" },
	workspace = "8",
})
-- Workspace 9: Communication
hl.window_rule({
	match = { class = "^org.telegram.desktop$" },
	workspace = "9 silent",
	float = false,
	--size = { 750, 650 },
	--move = { 1100, 150 },
})
hl.window_rule({
	match = { class = "^discord$" },
	workspace = "9 silent",
	float = false,
	--size = { 1000, 900 },
	--move = { 50, 70 },
})
-- Workspace 10: Music
hl.window_rule({
	match = { class = "^sone$" },
	workspace = "10 silent",
})
hl.window_rule({
	match = { class = "^Spotify$" },
	workspace = "10 silent",
})

-- Other Rules

-- Smart gaps
--hl.workspace_rule({ workspace = "w[tv1]", gaps_out = 0, gaps_in = 0 })
--hl.workspace_rule({ workspace = "f[1]", gaps_out = 0, gaps_in = 0 })
-- Smart borders
hl.window_rule({ match = { float = false, workspace = "w[tv1]" }, border_size = 0 })
hl.window_rule({ match = { float = false, workspace = "f[1]" }, border_size = 0 })
-- Smart rounding (useless on my config)
hl.window_rule({ match = { float = false, workspace = "w[tv1]" }, rounding = 0 })
hl.window_rule({ match = { float = false, workspace = "f[1]" }, rounding = 0 })

-- Ignore maximize requests from all apps.
hl.window_rule({
	name = "suppress-maximize-events",
	match = { class = ".*" },

	suppress_event = "maximize",
})

-- Fix some dragging issues with XWayland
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
-- Hyprland-run windowrule (emergency application launcher)
hl.window_rule({
	name = "move-hyprland-run",
	match = { class = "hyprland-run" },

	move = "20 monitor_h-120",
	float = true,
})

-- Noctalia Rules
hl.window_rule({
	match = { class = "dev.noctalia.Noctalia" },
	float = true,
	size = { 1080, 920 },
})
hl.layer_rule({
	name = "noctalia",
	match = {
		namespace = "^noctalia-(bar-.+|notification|dock|panel|attached-panel|osd|window-switcher)$",
	},
	no_anim = true,
	ignore_alpha = 0.5,
	blur = true,
	blur_popups = true,
})

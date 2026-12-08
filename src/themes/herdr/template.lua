local interpolate = require("lib/strings").interpolate

local tokens = {
	"accent",
	"panel_bg",
	"sidebar_bg",
	"active_row_bg",
	"selection_bg",
	"surface0",
	"surface1",
	"surface_dim",
	"text",
	"subtext0",
	"overlay1",
	"overlay0",
	"mauve",
	"green",
	"yellow",
	"red",
	"blue",
	"teal",
	"peach",
}

local function render_tokens(colors)
	local lines = {}
	for _, token in ipairs(tokens) do
		table.insert(
			lines,
			interpolate(
				string.format('%s = "${herdr_%s}"', token, token),
				colors
			)
		)
	end
	return table.concat(lines, "\n")
end

-- Renders a TOML fragment that can be merged into Herdr's config.toml. The
-- base theme is 'terminal' so that any token we don't override falls back to
-- the terminal's ANSI palette instead of some unrelated built-in theme.
return function(colors)
	return interpolate(
		[[
[theme]
name = "terminal"
auto_switch = true
light_name = "terminal"
dark_name = "terminal"

[theme.custom.light]
${light}

[theme.custom.dark]
${dark}
]],
		{
			light = render_tokens(colors.light),
			dark = render_tokens(colors.dark),
		}
	)
end

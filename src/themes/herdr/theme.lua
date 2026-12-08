-- Herdr (https://herdr.dev) UI theme. Herdr exposes a fixed set of palette
-- tokens (named after Catppuccin) which can be overridden in config.toml
-- under [theme.custom.light] and [theme.custom.dark]. Keys here are prefixed
-- with 'herdr_' so they don't clash with other themes in the shared kv table.
local function gen_variant(t, dsl)
	local get = dsl.get
	local blend = dsl.blend
	return {
		-- Primary accent (focused pane border, highlights). Same color as the
		-- terminal cursor.
		herdr_accent = t.accent.fg_normal,
		-- Tab bar, floating panels, overlays, modals.
		herdr_panel_bg = t.layer1.bg,
		-- Desktop sidebar background.
		herdr_sidebar_bg = get { "Normal", "guibg" },
		-- Active workspace / focused agent row.
		herdr_active_row_bg = get { "CursorLine", "guibg" },
		-- Navigate-mode cursor row in the sidebar.
		herdr_selection_bg = get { "Visual", "guibg" },
		-- Subtle surface for selected/focused items.
		herdr_surface0 = t.layer2.bg,
		-- Slightly stronger surface for hover/active states.
		herdr_surface1 = t.layer3.bg,
		-- Very dim surface for separators and scrollbar tracks.
		herdr_surface_dim = t.layer1.bg,
		-- Text, from brightest to dimmest: text > subtext0 > overlay1 > overlay0
		herdr_text = get { "Normal", "guifg" },
		herdr_subtext0 = blend(t.canvas.fg, t.canvas.bg, 0.2),
		herdr_overlay1 = blend(t.canvas.fg, t.canvas.bg, 0.35),
		herdr_overlay0 = t.canvas.fg_muted,
		-- Branch names / special labels.
		herdr_mauve = t.colors.purple.fg_normal,
		-- Agent states: done/idle, working, blocked, notifications, interrupted.
		herdr_green = t.success.fg_normal,
		herdr_yellow = t.warning.fg_normal,
		herdr_red = t.error.fg_normal,
		herdr_blue = t.info.fg_normal,
		herdr_teal = t.colors.cyan.fg_normal,
		herdr_peach = t.accent.fg_normal,
	}
end

return function(context, dsl)
	return {
		light = gen_variant(context.light, dsl),
		dark = gen_variant(context.dark, dsl),
	}
end

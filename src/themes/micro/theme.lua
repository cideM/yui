-- micro (https://micro-editor.github.io) colorscheme. Keys are prefixed with
-- 'micro_' so they don't clash with other themes in the shared kv table.
-- micro can't express "only bold, keep the colors", so every group gets an
-- explicit color even where Neovim uses NONE or fg.
local function gen_variant(t, dsl)
	local get = dsl.get
	return {
		micro_fg = get { "Normal", "guifg" },
		micro_bg = get { "Normal", "guibg" },
		-- Same as 'yui_comments = "emphasize"' in Neovim: accent color.
		micro_comment = get { "OptionEmphasizedComments", "guifg" },
		micro_punctuation = get { "Punctuation", "guifg" },
		micro_error = get { "DiffDelete", "guifg" },
		micro_selection_fg = get { "Visual", "guifg" },
		micro_selection_bg = get { "Visual", "guibg" },
		micro_search_fg = get { "Search", "guifg" },
		micro_search_bg = get { "Search", "guibg" },
		micro_statusline_fg = get { "StatusLine", "guifg" },
		micro_statusline_bg = get { "StatusLine", "guibg" },
		micro_statusline_inactive_fg = get { "StatusLineNC", "guifg" },
		micro_statusline_inactive_bg = get { "StatusLineNC", "guibg" },
		micro_suggestions_fg = get { "Pmenu", "guifg" },
		micro_suggestions_bg = get { "Pmenu", "guibg" },
		micro_tabbar_fg = get { "TabLine", "guifg" },
		micro_tabbar_bg = get { "TabLine", "guibg" },
		micro_indent_char = get { "Whitespace", "guifg" },
		micro_line_number = get { "OptionFadeSignColumn", "guifg" },
		micro_cursor_line = get { "CursorLine", "guibg" },
		micro_color_column = get { "ColorColumn", "guibg" },
		micro_gutter_info = t.info.fg_normal,
		micro_gutter_error = t.error.fg_normal,
		micro_gutter_warning = t.warning.fg_normal,
		micro_diff_added = get { "GitSignsAdd", "guifg" },
		micro_diff_modified = get { "GitSignsChange", "guifg" },
		micro_diff_deleted = get { "GitSignsDelete", "guifg" },
		micro_divider = get { "VertSplit", "guifg" },
		micro_scrollbar = t.canvas.fg_muted,
		micro_error_message_fg = get { "ErrorMsg", "guifg" },
		micro_error_message_bg = get { "ErrorMsg", "guibg" },
		-- micro paints the background of bad whitespace with this color.
		micro_whitespace_error = t.error.bg,
	}
end

return function(context, dsl)
	return {
		light = gen_variant(context.light, dsl),
		dark = gen_variant(context.dark, dsl),
	}
end

local interpolate = require("lib/strings").interpolate

-- A group without a background uses the one of 'default'. Sub-groups such as
-- 'constant.string' fall back to their parent ('constant'), so only the ones
-- that differ from it are listed.
--
-- 'divider' has its colors swapped on purpose: micro's 'divreverse' option, on
-- by default, draws it reversed.
return function(colors)
	return interpolate(
		[[
color-link default "${micro_fg},${micro_bg}"
color-link comment "${micro_comment}"
color-link identifier "${micro_fg}"
color-link constant "${micro_fg}"
color-link constant.bool "bold ${micro_fg}"
color-link constant.specialChar "bold ${micro_fg}"
color-link statement "bold ${micro_fg}"
color-link symbol "${micro_fg}"
color-link symbol.operator "bold ${micro_fg}"
color-link symbol.brackets "${micro_punctuation}"
color-link symbol.tag "${micro_fg}"
color-link preproc "bold ${micro_fg}"
color-link type "bold ${micro_fg}"
color-link special "bold ${micro_fg}"
color-link underlined "underline ${micro_fg}"
color-link error "bold ${micro_error}"
color-link todo "bold ${micro_fg}"
color-link ignore "${micro_line_number}"
color-link selection "${micro_selection_fg},${micro_selection_bg}"
color-link hlsearch "bold ${micro_search_fg},${micro_search_bg}"
color-link match-brace "bold underline ${micro_fg}"
color-link statusline "${micro_statusline_fg},${micro_statusline_bg}"
color-link statusline.inactive "${micro_statusline_inactive_fg},${micro_statusline_inactive_bg}"
color-link statusline.suggestions "${micro_suggestions_fg},${micro_suggestions_bg}"
color-link tabbar "${micro_tabbar_fg},${micro_tabbar_bg}"
color-link tabbar.active "${micro_statusline_fg},${micro_statusline_bg}"
color-link indent-char "${micro_indent_char}"
color-link line-number "${micro_line_number}"
color-link current-line-number "${micro_fg},${micro_cursor_line}"
color-link cursor-line "${micro_cursor_line}"
color-link color-column "${micro_color_column}"
color-link gutter-info "${micro_gutter_info}"
color-link gutter-error "${micro_gutter_error}"
color-link gutter-warning "${micro_gutter_warning}"
color-link diff-added "${micro_diff_added}"
color-link diff-modified "${micro_diff_modified}"
color-link diff-deleted "${micro_diff_deleted}"
color-link divider "${micro_bg},${micro_divider}"
color-link scrollbar "${micro_scrollbar}"
color-link message "${micro_fg}"
color-link error-message "${micro_error_message_fg},${micro_error_message_bg}"
color-link tab-error "${micro_whitespace_error}"
color-link trailingws "${micro_whitespace_error}"]],
		colors
	)
end

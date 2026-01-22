-- gfm.lua
-- Copyright (C) 2026

_quarto.ast.add_renderer("PanelLayout", function(_)
	return _quarto.format.isGithubMarkdownOutput()
end, function(layout)
	local function make_panel_content()
		local panel_content = pandoc.Blocks({})
		-- layout
		for i, row in ipairs(layout.layout) do
			local cells = pandoc.List()
			for _, cell in ipairs(row) do
				cells:insert(cell)
			end

			-- add it to the panel
			panel_content:insert(pandoc.utils.blocks_to_inlines(cells))
		end
		return panel_content
	end

	return make_panel_content()
end)

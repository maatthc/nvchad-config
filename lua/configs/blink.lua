return {
	keymap = {
		preset = "default", -- or "super-tab" / "enter"
		["<Up>"] = { "select_prev", "fallback" },
		["<Down>"] = { "select_next", "fallback" },
		-- ["<S-CR>"] = { "select_and_accept", "fallback" },
	},
	completion = {
		ghost_text = { enabled = true },
		list = {
			selection = {
				preselect = false,
			},
		},
	},
	cmdline = {
		enabled = true,
		keymap = {
			preset = "cmdline",
			["<Up>"] = { "select_prev", "fallback" },
			["<Down>"] = { "select_next", "fallback" },
			-- ["<S-CR>"] = { "select_and_accept", "fallback" },
		},
		completion = {
			menu = {
				auto_show = true,
			},
			list = {
				selection = {
					preselect = false,
				},
			},
		},
	},
	sources = {
		default = { "lsp", "path", "snippets", "buffer" },
		providers = {
			snippets = {
				-- Ensure snippets aren't suppressed by keyword length or trigger rules
				min_keyword_length = 0,
				score_offset = 10,
			},
		},
		-- Filter out items that don't match case when you type an uppercase letter
		transform_items = function(ctx, items)
			local line = ctx.line
			local col = ctx.cursor[2]
			-- Grab the current word being typed before the cursor
			local word = line:sub(1, col):match("[%w_]+$") or ""

			-- If the typed word has no uppercase letters, keep everything (case-insensitive)
			if not word:match("%u") then
				return items
			end

			-- Otherwise, strictly keep only items that start with the exact typed prefix
			return vim.tbl_filter(function(item)
				local text = item.filterText or item.label
				return vim.startswith(text, word)
			end, items)
		end,
	},
}

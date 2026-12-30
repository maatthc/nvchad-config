return {
	-- Bundle of more than 30 new text objects
	-- https://github.com/chrisgrieser/nvim-various-textobjs?tab=readme-ov-file#list-of-text-objects
	-- {
	-- 	"chrisgrieser/nvim-various-textobjs",
	-- 	event = "VeryLazy",
	-- 	opts = {
	-- 		keymaps = {
	-- 			useDefaults = true,
	-- 		},
	-- 	},
	-- },

	{
		"lewis6991/gitsigns.nvim",
		config = function()
			require("configs.gitsigns")
		end,
	},
	{
		"folke/snacks.nvim",
		priority = 1000,
		lazy = false,
		---@type snacks.Config
		opts = require("configs.snacks"),
	},

	{
		"stevearc/conform.nvim",
		event = "BufWritePre", -- uncomment for format on save
		opts = require("configs.conform"),
		keys = {
			{
				"<leader>tF",
				function()
					vim.b.disable_autoformat = not vim.b.disable_autoformat
					vim.notify("Autoformat: " .. (vim.b.disable_autoformat and "Disabled" or "Enabled"))
				end,
				desc = "Toggle autoformat for current buffer",
			},
		},
	},

	{
		"neovim/nvim-lspconfig",
		config = function()
			require("configs.lspconfig")
		end,
	},

	{
		"nvim-treesitter/nvim-treesitter",
		dependencies = {
			"nvim-treesitter/nvim-treesitter-textobjects",
		},
		opts = {
			ensure_installed = {
				"vim",
				"lua",
				"vimdoc",
				"html",
				"css",
				"javascript",
				"typescript",
				"vue",
				"json",
				"zig",
				"python",
				"regex",
				"bash",
				"markdown",
				"markdown_inline",
				"make",
			},
			textobjects = require("configs.treesitter-textobjects"),
		},
	},

	{
		"rmagatti/auto-session",
		lazy = false,
		opts = {
			suppressed_dirs = { "~/", "~/Documents/", "~/Downloads", "/" },
		},
	},

	{
		"maatthc/fork-llm.nvim",
		event = "VeryLazy",
		opts = require("configs.llm-ai-completion"),
	},

	{
		"folke/noice.nvim",
		event = "VeryLazy",
		dependencies = {
			"MunifTanjim/nui.nvim",
			"rcarriga/nvim-notify",
		},
		config = function()
			require("noice").setup(require("configs.noice"))
		end,
	},

	{
		"folke/flash.nvim",
		event = "VeryLazy",
		opts = require("configs.flash").opts,
		keys = require("configs.flash").keys,
	},

	{
		"saghen/blink.cmp",
		opts = {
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
		},
	},

	-- Folding
	{
		"kevinhwang91/nvim-ufo",
		event = "VeryLazy",
		dependencies = {
			"kevinhwang91/promise-async",
		},
		opts = {
			provider_selector = function(bufnr, filetype, buftype)
				if filetype == "markdown" then
					return { "treesitter", "indent" }
				end
				return { "lsp", "indent" }
			end,
		},
	},

	{
		"kylechui/nvim-surround",
		version = "^4.0.0",
		event = "VeryLazy",
		-- config = function()
		-- 	require("nvim-surround").setup({})
		-- end,
	},

	{
		"MeanderingProgrammer/render-markdown.nvim",
		event = "VeryLazy",
		dependencies = { "nvim-treesitter/nvim-treesitter", "nvim-tree/nvim-web-devicons" },
		---@module 'render-markdown'
		opts = require("configs.render-markdown"),
	},

	-- :Td
	{
		"vimichael/floatingtodo.nvim",
		event = "VeryLazy",
		opts = {
			target_file = "~/todo.md",
			border = "single", -- single, rounded, etc.
		},
	},

	{
		"folke/which-key.nvim",
		lazy = false,
	},

	{
		"gbprod/cutlass.nvim",
		event = "VeryLazy",
		opts = { cut_key = "m", registers = { change = "c" } },
	},

	-- Terminal splitting and resizing
	{
		"smart-splits-nvim/smart-splits.nvim",
		version = "^3.0.0",
		lazy = false,
		opts = { -- Plugin Configuration
			mux = {
				backend = "smart-splits-backend-kitty",
			},
			move = {
				at_edge = "wrap",
			},
		},
		dependencies = {
			{
				"smart-splits-nvim/backend-kitty",
				build = "./kitten/install_relative_resize.lua",
				module = "smart-splits-backend-kitty",
				opts = { -- Backend Configuration
					-- provide_password_via_stdin = true,
					-- password = "maat",
				},
			},
		},
	},

	-- File Navigation
	{
		"mikavilpas/yazi.nvim",
		event = "VeryLazy",
		dependencies = {
			{ "nvim-lua/plenary.nvim", lazy = true },
		},
		keys = {
			{
				"<leader>.",
				mode = { "n", "v" },
				"<cmd>Yazi<cr>",
				desc = "Open yazi at the current file location",
			},
			{
				"<leader>cw",
				"<cmd>Yazi cwd<cr>",
				desc = "Open the file manager in nvim's working directory",
			},
			{
				"<c-up>",
				"<cmd>Yazi toggle<cr>",
				desc = "Resume the last yazi session",
			},
		},
	},

	{ -- Replace by Yazi: don't delete
		"nvim-tree/nvim-tree.lua",
		enabled = false,
	},

	{
		"pohlrabi404/compile.nvim",
		event = "VeryLazy",
		pin = true,
		opts = {},
		keys = require("configs.compile"),
	},

	{
		"chrisgrieser/nvim-rip-substitute",
		cmd = "RipSubstitute",
		opts = {},
		keys = {
			{
				"<leader>rs",
				function()
					require("rip-substitute").sub()
				end,
				mode = { "n", "x" },
				desc = " rip substitute",
			},
		},
	},

	-- Move code around
	{
		"nvim-mini/mini.move",
		lazy = false,
		config = function()
			require("mini.move").setup({
				mappings = {
					-- Visual Mode
					left = "<A-h>",
					right = "<A-l>",
					down = "<A-j>",
					up = "<A-k>",

					-- Move current line in Normal mode
					line_left = "<A-h>",
					line_right = "<A-l>",
					line_down = "<A-j>",
					line_up = "<A-k>",
				},
			})
		end,
	},
}

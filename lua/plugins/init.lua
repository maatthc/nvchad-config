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
		-- "huggingface/llm.nvim",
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
		"hrsh7th/nvim-cmp",
		lazy = false,
		dependencies = {
			{ "hrsh7th/cmp-cmdline" },
		},
		opts = function(_, opts)
			local cmp = require("cmp")

			opts.mapping["<CR>"] = cmp.config.disable
			-- Map Shift+Enter to accept the suggestion
			opts.mapping["<S-CR>"] = cmp.mapping.confirm({
				behavior = cmp.ConfirmBehavior.Insert,
				select = true,
			})

			cmp.setup.cmdline({ "/", "?" }, {
				completion = { completeopt = "menu,menuone,noselect" },
				mapping = cmp.mapping.preset.cmdline(),
				sources = {
					{ name = "buffer" },
				},
			})
			cmp.setup.cmdline(":", {
				completion = { completeopt = "menu,menuone,noselect" },
				mapping = cmp.mapping.preset.cmdline(),
				sources = cmp.config.sources({
					{ name = "path" },
				}, {
					{
						name = "cmdline",
						option = {
							ignore_cmds = { "Man", "!" },
						},
					},
				}),
			})
			return opts
		end,
	},

	-- Folding
	{
		"kevinhwang91/nvim-ufo",
		event = "VeryLazy",
		dependencies = {
			"kevinhwang91/promise-async",
		},
		opts = {
			provider_selector = function()
				return { "lsp", "indent" }
			end,
		},
	},

	{
		"kylechui/nvim-surround",
		version = "^3.0.0", -- Use for stability; omit to use `main` branch for the latest features
		event = "VeryLazy",
		config = function()
			require("nvim-surround").setup({})
		end,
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
					-- password = 'secret',
				},
			},
		},
	},

	-- File Navigation
	{
		"mikavilpas/yazi.nvim",
		version = "*",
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
		version = "*",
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

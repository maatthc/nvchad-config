local options = {
	formatters_by_ft = {
		python = { "black" },
		lua = { "stylua" },
		css = { "prettier" },
		json = { "prettier" },
		html = { "prettier" },
		zig = { "zigfmt" },
		javascript = { "prettier" },
		typescript = { "prettier" },
		vue = { "prettier" },
		typescriptreact = { "prettier" },
		markdown = { "prettier" },
	},

	formatters = {
		prettier = {
			condition = function(_, ctx)
				local ft = vim.bo[ctx.buf].filetype
				if
					not vim.tbl_contains(
						{ "javascript", "javascriptreact", "typescript", "typescriptreact", "vue" },
						ft
					)
				then
					return true
				end
				-- Do not run prettier if an ESLint config is present in the project
				local eslint_config = vim.fs.root(ctx.buf, {
					"eslint.config.js",
					"eslint.config.mjs",
					"eslint.config.cjs",
					"eslint.config.ts",
					"eslint.config.mts",
					"eslint.config.cts",
					".eslintrc",
					".eslintrc.js",
					".eslintrc.cjs",
					".eslintrc.json",
					".eslintrc.yaml",
					".eslintrc.yml",
				})
				return eslint_config == nil
			end,
		},
	},

	format_on_save = function(buffer)
		if not vim.b[buffer].disable_autoformat then
			return {
				timeout_ms = 500,
				lsp_format = "fallback",
			}
		end
	end,
}

return options

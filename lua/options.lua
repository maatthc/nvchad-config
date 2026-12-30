require("nvchad.options")
local o = vim.o

o.ignorecase = true
o.smartcase = true

vim.diagnostic.config({
	virtual_lines = { current_line = true },
})

o.relativenumber = true
o.cursorlineopt = "both"

-- Background color of the selected text line
vim.api.nvim_set_hl(0, "CursorLine", { bg = "#2e3440" })
-- Text color and background of the active line number
vim.api.nvim_set_hl(0, "CursorLineNr", { fg = "#000000", bg = "#6868fa" })

vim.api.nvim_set_hl(0, "TelescopeSelection", { fg = "#D79921", bg = "#2e3440", bold = true })
vim.api.nvim_set_hl(0, "TelescopeMatching", { fg = "#83a598", bold = true })
-- Force set the background color for nvim-notify
vim.api.nvim_set_hl(0, "NotifyBackground", { bg = "#2e3440" })

-- Fold options (using nvim-ufo)
o.foldcolumn = "1" -- '0' is not bad
o.foldlevel = 99 -- Using ufo provider need a large value, feel free to decrease the value
o.foldlevelstart = 99
o.foldenable = true

-- To force Nvim to use the OSC 52 provider for clipboard
vim.g.clipboard = {
	name = "OSC 52",
	copy = {
		["+"] = require("vim.ui.clipboard.osc52").copy("+"),
		["*"] = require("vim.ui.clipboard.osc52").copy("*"),
	},
	paste = {
		["+"] = require("vim.ui.clipboard.osc52").paste("+"),
		["*"] = require("vim.ui.clipboard.osc52").paste("*"),
	},
}

o.spelllang = "en_au"

o.sessionoptions = "buffers,curdir,folds,tabpages,winsize,winpos,localoptions"

o.scrolloff = 5 -- Keep 5 lines above/below cursor
o.autoindent = true -- Smart auto-indenting // Let the LSP handle it
o.ignorecase = true -- Case insensitive search
o.smartcase = true -- Case sensitive if uppercase in search

require("conform").setup {
	formatters_by_ft = {
		lua = { "stylua" },

		html = { "prettier" },
		htmlangular = { "prettier" },
		typescript = { "prettier" },
		javascript = { "prettier" },
		json = { "prettier" },
		css = { "prettier" },
		scss = { "prettier" },

		tex = { "trim_whitespace", lsp_format = "never" },

		["_"] = { "trim_whitespace", lsp_format = "last" },
	},
	default_format_opts = {
		lsp_format = "fallback",
	},
	format_on_save = function(bufnr)
		-- Disable autoformat on certain filetypes
		local ignore_filetypes = { "mail" }
		if vim.tbl_contains(ignore_filetypes, vim.bo[bufnr].filetype) then return end

		-- Disable with a global or buffer-local variable
		if vim.g.do_not_format or vim.b[bufnr].do_not_format then return end

		return { timeout_ms = 5000 }
	end,
}

_G.conform_formatexpr = function()
	if vim.bo.filetype == "tex" then return 1 end

	local conform = require "conform"
	local formatters, lsp = conform.list_formatters_to_run()

	-- Formatting whitespace alone should not override gq.
	local has_formatter = vim.iter(formatters):any(function(formatter) return formatter.name ~= "trim_whitespace" end)

	if not has_formatter and not lsp then
		return 1 -- Fall back to Neovim's internal formatter.
	end

	return conform.formatexpr()
end

vim.opt.formatexpr = "v:lua.conform_formatexpr()"

-- Keymaps
vim.keymap.set(
	"",
	"<leader>fmt",
	function() require("conform").format { async = true } end,
	{ desc = "[F]or[m]a[t] code" }
)

-- Autoformat Enable/Disable commands
vim.api.nvim_create_user_command("FormatDisable", function(args)
	if args.bang then
		-- FormatDisable! will disable formatting just for this buffer
		vim.b.do_not_format = true
	else
		vim.g.do_not_format = true
	end
end, {
	desc = "Disable autoformat-on-save",
	bang = true,
})

vim.api.nvim_create_user_command("FormatEnable", function()
	vim.b.do_not_format = false
	vim.g.do_not_format = false
end, {
	desc = "Re-enable autoformat-on-save",
})

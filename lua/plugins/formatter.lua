return {
	"stevearc/conform.nvim",
	event = { "BufWritePre" },
	cmd = { "ConformInfo" },
	keys = {
		{
			"mf",
			function()
				-- Formats synchronously in-memory (including cargo fmt) and saves cleanly
				require("conform").format({ async = false, lsp_format = "fallback" })
				vim.cmd("write")
			end,
			mode = "n",
			desc = "Format buffer and save",
		},
	},
	opts = {
		log_level = vim.log.levels.INFO,

		-- Map filetypes to built-in or custom formatters
		formatters_by_ft = {
			python = { "ruff_fix", "ruff_format" },
			cpp = { "clang-format" },
			lua = { "stylua" },
			cs = { "clang-format" },
			terraform = { "tofu_fmt" },
			rust = { "cargo_fmt" },
			yaml = { "yamlfmt" },
			pbtxt = { "txtpbfmt" },
			csv = { "custom_csv" },
			json = { "python_json" },
			sql = { "sqlfmt" },
			-- Runs on all filetypes (replaces formatter.filetypes.any.substitute_trailing_whitespace)
			["*"] = { "trim_whitespace" },
		},

		-- Custom formatter definitions for non-standard tools or specific flags
		formatters = {
			cargo_fmt = {
				command = "cargo",
				-- $FILENAME is automatically replaced by conform with a temporary copy of the buffer
				args = { "fmt", "--", "$FILENAME" },
				stdin = false,
			},
			custom_csv = {
				command = "python",
				args = { vim.fn.stdpath("config") .. "/scripts/format_csv.py", "--arrange-lists" },
				stdin = true,
			},
			python_json = {
				command = "python",
				args = { "-m", "json.tool", "--indent", "2" },
				stdin = true,
			},
		},
	},
}

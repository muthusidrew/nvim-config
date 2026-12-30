return {
	"L3MON4D3/LuaSnip",
	version = "v2.*",
	build = vim.fn.has("win32") == 1
			and "cmake -S. -Bbuild -DCMAKE_BUILD_TYPE=Release && cmake --build build --config Release && cmake --install build --prefix build"
		or "make install_jsregexp",
	config = function()
		local ls = require("luasnip")

		-- 1. Pre-flight system checks (loud warnings instead of silent failures)
		local missing = {}

		-- Check if jsregexp C library is compiled (needed for regex triggers like x2, alpha2)
		if not pcall(require, "luasnip.util.jsregexp") then
			table.insert(missing, "• jsregexp missing (regex snippets disabled) -> Run :Lazy build LuaSnip")
		end

		-- Check if Typst treesitter parser is installed (needed for in_math() detection)
		if #vim.api.nvim_get_runtime_file("parser/typst.*", false) == 0 then
			table.insert(
				missing,
				"• Typst treesitter parser missing (math snippets disabled) -> Run :TSInstall typst"
			)
		end

		-- Check if your custom snippets directory exists
		local snippet_path = vim.fs.joinpath(vim.fn.stdpath("config"), "lua", "snippets")
		if vim.fn.isdirectory(snippet_path) == 0 then
			table.insert(missing, "• Snippets folder missing -> Expected at: " .. snippet_path)
		end

		if #missing > 0 then
			vim.schedule(function()
				vim.notify(
					"LuaSnip setup incomplete on this machine:\n" .. table.concat(missing, "\n"),
					vim.log.levels.WARN,
					{ title = "LuaSnip Check" }
				)
			end)
		end

		-- 2. Normal LuaSnip Setup
		ls.config.setup({
			enable_autosnippets = true,
			update_events = "TextChanged,TextChangedI",
		})

		require("luasnip.loaders.from_lua").load({
			paths = snippet_path,
		})
	end,
}

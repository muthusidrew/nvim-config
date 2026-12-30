local opts = {
	debug = true,
	get_main_file = function(path_of_buffer)
		return (path_of_buffer:gsub("\\", "/"))
	end,
}

if vim.fn.executable("termux-setup-storage") == 1 then
	opts.dependencies_bin = {
		tinymist = "tinymist",
		websocat = "websocat",
	}
end

return {
	"chomosuke/typst-preview.nvim",
	lazy = false,
	version = "1.*",
	opts = opts,
}

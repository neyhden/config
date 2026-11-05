return {
	{
		"nvim-telescope/telescope.nvim",
		dependencies = { "nvim-lua/plenary.nvim" },
		config = function()
			local builtin = require("telescope.builtin")
			vim.keymap.set("n", "T", ":Telescope<CR>", { desc = "Telescope" })
			vim.keymap.set("n", "<C-f>", builtin.find_files, {})
			vim.keymap.set("n", "<C-g>", builtin.live_grep, {})
			vim.keymap.set("n", "tb", ":Telescope buffers<CR>", { desc = "Telescope buffers" })
			vim.keymap.set("n", "tr", ":Telescope resume<CR>", { desc = "Telescope resume" })
			require('telescope').setup{
				defaults = {
					preview = {
						filesize_limit = 0.2,
					},
					mappings = {
						n = {
							["q"] = "close",
						}
					}
				},
				pickers = {
					buffers = {
						mappings = {
							n = {
								["d"] = "delete_buffer"
							}
						}
					}
				}
			}
		end,
	},
	{
		"nvim-telescope/telescope-ui-select.nvim",
		config = function()
			require("telescope").setup({
				extensions = {
					["ui-select"] = {
						require("telescope.themes").get_dropdown({}),
					},
				},
			})
			require("telescope").load_extension("ui-select")
		end,
	},
}

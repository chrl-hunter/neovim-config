local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"

if not vim.loop.fs_stat(lazypath) then
	vim.fn.system({
		"git",
		"clone",
		"--filter=blob:none",
		"https://github.com/folke/lazy.nvim.git",
		"--branch=stable",
		lazypath,
	})
end

vim.opt.rtp:prepend(lazypath)

vim.opt.termguicolors = true
vim.cmd.colorscheme("flat-remix")

require("lazy").setup({
	{
		"github/copilot.vim",
		branch = "release",
		init = function()
			vim.g.copilot_no_tab_map = true
			vim.g.copilot_npx = false -- Use the server bundled with the locked plugin.
			vim.keymap.set("i", "<C-j>", [[copilot#Accept("\<C-J>")]], {
				expr = true,
				replace_keycodes = false,
				silent = true,
				desc = "Accept Copilot suggestion",
			})
		end,
	},

	{
		"nvim-tree/nvim-tree.lua",
		dependencies = {
			"nvim-tree/nvim-web-devicons",
		},
		config = function()
			require("nvim-tree").setup({
				view = {
					width = 35,
				},
				renderer = {
					group_empty = true,
				},
				filters = {
					dotfiles = false,
				},
			})
		end,
	},

	{
		"folke/which-key.nvim",
		event = "VeryLazy",
		opts = {},
	},

	{
		"nvim-treesitter/nvim-treesitter",
		branch = "master",
		build = ":TSUpdate",
		config = function()
			require("nvim-treesitter.configs").setup({
				ensure_installed = {
					"c",
					"python",
					"lua",
					"vim",
					"vimdoc",
					"markdown",
				},
				highlight = {
					enable = true,
				},
				indent = {
					enable = false,
				},
			})
		end,
	},

	{
		"windwp/nvim-autopairs",
		event = "InsertEnter",
		config = function()
			require("nvim-autopairs").setup({
				check_ts = true,
				disable_filetype = { "TelescopePrompt", "vim" },
				fast_wrap = {},
				enable_check_bracket_line = true,
			})
		end,
	},

	{
		"lukas-reineke/indent-blankline.nvim",
		main = "ibl",
		opts = {},
	},

	{
		"42Paris/42header",
	},
		{
		"lewis6991/gitsigns.nvim",
		config = function()
			require("gitsigns").setup()
		end,
	},

	{
		"nvim-lualine/lualine.nvim",
		dependencies = {
			"nvim-tree/nvim-web-devicons",
		},
		config = function()
			require("lualine").setup({
				options = {
					theme = "auto",
					icons_enabled = true,
				},
			})
		end,
	},

	{
		"nvim-telescope/telescope.nvim",
		version = "*",
		dependencies = {
			"nvim-lua/plenary.nvim",
		},
		keys = {
			{ "<leader>sf", "<cmd>Telescope find_files<cr>", desc = "Buscar archivos" },
        	{ "<leader>sg", "<cmd>Telescope live_grep<cr>", desc = "Buscar texto" },
        	{ "<leader>sb", "<cmd>Telescope buffers<cr>", desc = "Buscar buffers" },
        	{ "<leader>sh", "<cmd>Telescope help_tags<cr>", desc = "Buscar ayuda" },
		},
	},
})

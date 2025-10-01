local ensure_packer = function()
	local fn = vim.fn
	local install_path = fn.stdpath("data") .. "/site/pack/packer/start/packer.nvim"
	if fn.empty(fn.glob(install_path)) > 0 then
		fn.system({ "git", "clone", "--depth", "1", "https://github.com/wbthomason/packer.nvim", install_path })
		vim.cmd([[packadd packer.nvim]])
		return true
	end
	return false
end

local packer_bootstrap = ensure_packer()

return require("packer").startup(function(use)
	use("wbthomason/packer.nvim")
	use("nvim-tree/nvim-web-devicons")
	use("neovim/nvim-lspconfig")
	use("rodrigore/coc-tailwind-intellisense")
	use("junegunn/fzf")
	use({"junegunn/fzf.vim", run = "./install --bin"})
	use("habamax/vim-godot")
	use {
    'numToStr/Comment.nvim',
    config = function()
        require('Comment').setup()
    end
	}
	use {
  'nvim-telescope/telescope.nvim', tag = '0.1.8',
  requires = { {'nvim-lua/plenary.nvim'} }
	}
	use("mfussenegger/nvim-dap")
  use { 'codota/tabnine-nvim', run = "./dl_binaries.sh" }
	use("nvim-lualine/lualine.nvim")
	use("williamboman/mason.nvim")
	use('nvim-lua/plenary.nvim')
	use("mrcjkb/rustaceanvim")
	use("nvim-treesitter/nvim-treesitter")
	use("folke/noice.nvim")
	use("folke/flash.nvim")
	use("MunifTanjim/nui.nvim")
	use("rcarriga/nvim-notify")
	use("github/copilot.vim")
	use("ThePrimeagen/harpoon")
	use({ "neoclide/coc.nvim", branch = "release" })
	-- linting and formatting
	use("stevearc/conform.nvim")
	use("stevearc/oil.nvim")

	use 'nvim-lua/plenary.nvim'
  use 'MunifTanjim/nui.nvim'
  use 'MeanderingProgrammer/render-markdown.nvim'

 	use 'hrsh7th/nvim-cmp'
  use 'HakonHarnes/img-clip.nvim'
  use 'stevearc/dressing.nvim' -- for enhanced input UI
  use 'folke/snacks.nvim' -- for modern input UI

	use {
		'm4xshen/hardtime.nvim',
		config = function() 
			require('hardtime').setup()
		end
	}

	use 'Olical/conjure'
	use "folke/tokyonight.nvim"
	-- completion
	use("kabouzeid/nvim-lspinstall")
	use("terrortylor/nvim-comment")
	use({
		"kylechui/nvim-surround",
		tag = "*", -- Use for stability; omit to use `main` branch for the latest features
		config = function()
			require("nvim-surround").setup({
				-- Configuration here, or leave empty to use defaults
			})
		end,
	})
	-- My plugins here
	-- use 'foo1/bar1.nvim'
	-- use 'foo2/bar2.nvim'

	-- Automatically set up your configuration after cloning packer.nvim
	-- Put this at the end after all plugins
	if packer_bootstrap then
		require("packer").sync()
	end
end)

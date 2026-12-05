return {
    { -- This helps with ssh tunneling and copying to clipboard
        'ojroques/vim-oscyank', },
    { --Git plugin
        'tpope/vim-fugitive', },
    { -- Show CSS Colors
        'brenoprata10/nvim-highlight-colors',
        config = function()
            require('nvim-highlight-colors').setup({})
        end
    },
    {
        "vhyrro/luarocks.nvim",
        priority = 10000, -- Very high priority is required, luarocks.nvim should run as the first plugin in your config.
        config = true,
    },
    -- lazy.nvim
    {
        "folke/noice.nvim",
        event = "VeryLazy",
        opts = {
            -- add any options here
        },
        dependencies = {
            -- if you lazy-load any plugin below, make sure to add proper `module="..."` entries
            "MunifTanjim/nui.nvim",
            -- OPTIONAL:
            --   `nvim-notify` is only needed, if you want to use the notification view.
            --   If not available, we use `mini` as the fallback
            "rcarriga/nvim-notify",
        }
    },
    {
        "kylechui/nvim-surround",
        --version = "^3.0.0", -- Use for stability; omit to use `main` branch for the latest features
        event = "VeryLazy",
        --config = function()
        --    require("nvim-surround").setup({
        --        -- Configuration here, or leave empty to use defaults
        --    })
        --end
    },
    {
	'windwp/nvim-autopairs',
	event = "InsertEnter",
	config = true
    },
    { 
	"windwp/nvim-ts-autotag",
	config = function()
	    require('nvim-ts-autotag').setup({
		opts = {
      	    	    enable_close = true,
      	    	    enable_rename = true,
      	    	    enable_clone_on_slash = true
      	    	},
      	    	per_filetype = {
	    	    ["html"] = { enable_close = true }
      	    	}
	    })
	end,
    },
    {
	"Senal-D-A-Gunaratna/matugen.nvim",
	opts = {
	    palette_path = "~/.config/nvim/nvim-colors.json",
	    -- load_theme = false,
    	    -- custom_templates = "~/.config/nvim/matugen-templates",
	},
    },
    { "xiyaowong/transparent.nvim", }
}

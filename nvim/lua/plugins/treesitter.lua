return {

    'nvim-treesitter/nvim-treesitter',
    build = ":TSUpdate",
    config = function()
        local configs = require("nvim-treesitter.configs")
        configs.setup({
            highlight = { enable = true, },
            indent = { enable = true },
            autotage = { enable = true },
            ensure_installed = {
                "lua",
                "python",
                "rust",
		"cpp",
		"html",
		"css",
		"qmljs",
            },
            auto_install = false,
        })
    end
}

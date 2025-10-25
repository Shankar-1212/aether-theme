return {
    {
        "bjarneo/aether.nvim",
        name = "aether",
        priority = 1000,
        opts = {
            disable_italics = false,
            colors = {
                -- Monotone shades (base00-base07)
                base00 = "#050D0E", -- Default background
                base01 = "#939090", -- Lighter background (status bars)
                base02 = "#050D0E", -- Selection background
                base03 = "#939090", -- Comments, invisibles
                base04 = "#d2cfce", -- Dark foreground
                base05 = "#ffffff", -- Default foreground
                base06 = "#ffffff", -- Light foreground
                base07 = "#d2cfce", -- Light background

                -- Accent colors (base08-base0F)
                base08 = "#3B6F8B", -- Variables, errors, red
                base09 = "#6ca3c0", -- Integers, constants, orange
                base0A = "#598BA3", -- Classes, types, yellow
                base0B = "#4C7890", -- Strings, green
                base0C = "#AF9F9C", -- Support, regex, cyan
                base0D = "#558EA9", -- Functions, keywords, blue
                base0E = "#71A9C3", -- Keywords, storage, magenta
                base0F = "#9ab9c8", -- Deprecated, brown/yellow
            },
        },
        config = function(_, opts)
            require("aether").setup(opts)
            vim.cmd.colorscheme("aether")

            -- Enable hot reload
            require("aether.hotreload").setup()
        end,
    },
    {
        "LazyVim/LazyVim",
        opts = {
            colorscheme = "aether",
        },
    },
}

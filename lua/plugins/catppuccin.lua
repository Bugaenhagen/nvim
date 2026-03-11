return {
  {
    "catppuccin/nvim",
    name = "catppuccin",
    lazy = false,
    priority = 1000,
    opts = {
      flavour = "mocha",
      term_colors = true,

      color_overrides = {
        mocha = {
          base    = "#1c1817",
          mantle  = "#2a2321",
          crust   = "#151110",

          surface0 = "#2a2321",
          surface1 = "#3a2f2b",
          surface2 = "#3a2f2b",

          text     = "#f4ded7",
          subtext0 = "#d9b6ab",
          subtext1 = "#d9b6ab",

          peach     = "#f6786a",
          orange    = "#f99965",
          rosewater = "#fbd3d3",
          flamingo  = "#f2b7ac",
          pink      = "#f09678",
        },
      },

      highlight_overrides = {
        mocha = function(C)
          return {
            FloatBorder  = { fg = C.peach },
            WinSeparator = { fg = C.surface2 },
            CursorLineNr = { fg = C.peach, bold = true },
            Search       = { bg = C.orange, fg = C.crust },
            IncSearch    = { bg = C.peach,  fg = C.crust },
            PmenuSel     = { bg = C.peach,  fg = C.crust, bold = true },
            Visual       = { bg = "#FFB3A7", style = { "bold" } },

            Keyword     = { fg = C.peach, bold = true },
            Conditional = { fg = C.peach, bold = true },
            Repeat      = { fg = C.peach, bold = true },
            Function    = { fg = C.rosewater },
            Type        = { fg = C.orange },
          }
        end,
      },

      integrations = {
        treesitter = true,
        native_lsp = { enabled = true },
        cmp = true,
        gitsigns = true,
        telescope = true,
        mason = true,
        which_key = true,
        lualine = true,
      },
    },
    config = function(_, opts)
      require("catppuccin").setup(opts)
      vim.cmd.colorscheme("catppuccin")
    end,
  },
}

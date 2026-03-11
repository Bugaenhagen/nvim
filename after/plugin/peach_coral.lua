-- ~/.config/nvim/after/plugin/peach_coral.lua
-- Peach/Coral overrides (palette based on Color-Hex #79784)
local p = {
  bg         = "#1c1817",
  surface    = "#2a2321",
  overlay    = "#3a2f2b",
  primary    = "#f6786a", -- coral
  secondary  = "#f99965", -- peach
  muted      = "#f2b7ac", -- muted pink
  highlight  = "#FFB3A7",
  text       = "#f4ded7",
  text_muted = "#d9b6ab",
}

local function hi(group, opts)
  vim.api.nvim_set_hl(0, group, opts)
end

-- Core UI
hi("Normal",       { fg = p.text, bg = p.bg })
hi("NormalNC",     { fg = p.text, bg = p.bg })
hi("SignColumn",   { fg = p.text, bg = p.bg })
hi("EndOfBuffer",  { fg = p.bg, bg = p.bg })

-- Splits / floats
hi("WinSeparator", { fg = p.overlay, bg = p.bg })
hi("NormalFloat",  { fg = p.text, bg = p.surface })
hi("FloatBorder",  { fg = p.muted, bg = p.surface })

-- Cursor / selection
hi("CursorLine",   { bg = p.surface })
hi("CursorLineNr", { fg = p.secondary, bg = p.surface, bold = true })
hi("Visual",       { bg = p.highlight, bold = true })

-- Search
hi("Search",       { fg = p.bg, bg = p.secondary })
hi("IncSearch",    { fg = p.bg, bg = p.primary })

-- UI text accents
hi("Title",        { fg = p.primary, bold = true })
hi("Directory",    { fg = p.secondary })
hi("Question",     { fg = p.primary })
hi("MoreMsg",      { fg = p.secondary })
hi("ModeMsg",      { fg = p.primary })

-- Diagnostics
hi("DiagnosticError", { fg = p.primary })
hi("DiagnosticWarn",  { fg = p.secondary })
hi("DiagnosticInfo",  { fg = p.muted })
hi("DiagnosticHint",  { fg = p.text_muted })

-- Git signs (if you use gitsigns)
hi("GitSignsAdd",    { fg = p.secondary })
hi("GitSignsChange", { fg = p.muted })
hi("GitSignsDelete", { fg = p.primary })

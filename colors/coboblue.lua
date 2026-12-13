-- coboblue.nvim | MIT
vim.o.background = "dark"
vim.cmd("highlight clear")
if vim.g.syntax_on then
  vim.cmd("syntax reset")
end
vim.g.colors_name = "coboblue"

-- RGB and xterm-256 colors.
local palette = {
  bg         = { "#222729", 235 },
  fg         = { "#d3d7cf", 188 },
  cursorline = { "#2a3032", 236 },
  selection  = { "#3a4246", 238 },
  white      = { "#eeeeec", 255 },
  gray       = { "#8f8f8f", 245 },
  darkgray   = { "#6c6c6c", 242 },
  cursor_bg  = { "#f2f1f0", 255 },
  blue       = { "#729fcf", 110 },
  darkblue   = { "#3465a4",  25 },
  cyan       = { "#34e2e2",  80 },
  darkcyan   = { "#06989a",  30 },
  magenta    = { "#ad7fa8", 139 },
  red        = { "#ef3939", 203 },
  green      = { "#8ae234", 113 },
  darkgreen  = { "#4e9a06",  64 },
  yellow     = { "#fce94f", 227 },
  brown      = { "#af5f00", 130 },
  ice        = { "#5fd7ff",  81 },
  diag_error = { "#ff6b6b", 203 },
}

local function paint(groups, fg, bg, style, sp)
  local spec = {}
  for key, color in pairs({ fg = fg, bg = bg, sp = sp }) do
    local swatch = palette[color]
    spec[key] = swatch[1]
    if key ~= "sp" and not vim.o.termguicolors then
      spec["cterm" .. key] = swatch[2]
    end
  end
  if style then
    spec[style] = true
  end
  for name in groups:gmatch("%S+") do
    vim.api.nvim_set_hl(0, name, spec)
  end
end

-- Editor
paint("Normal NormalFloat", "fg", "bg")
paint("FloatBorder Conceal", "gray", "bg")
paint("ColorColumn CursorColumn CursorLine", nil, "cursorline")
paint("Cursor", "bg", "cursor_bg")
paint("lCursor CursorIM", "bg", "white")
paint("CursorLineNr", "yellow", "cursorline", "bold")

-- Gutter and folds
paint("LineNr", "darkcyan", "bg")
paint("SignColumn", "fg", "bg")
paint("FoldColumn Folded", "darkgray", "bg", "bold")

-- Windows and tabs
paint("StatusLine", "blue", "gray", "bold")
paint("StatusLineNC", "bg", "gray")
paint("WinSeparator VertSplit", "gray", "bg")
paint("TabLine", "bg", "fg")
paint("TabLineFill", nil, "bg")
paint("TabLineSel", "white", "darkblue", "bold")

-- Completion
paint("Pmenu", "fg", "darkgray")
paint("PmenuSel", "white", "darkblue", "bold")
paint("PmenuSbar", nil, "gray")
paint("PmenuThumb", nil, "white")

-- Selection and search
paint("Visual", nil, "selection")
paint("VisualNOS", nil, "selection", "underline")
paint("Search", "white", "darkblue", "underline")
paint("IncSearch", "darkblue", "gray", "bold")
paint("CurSearch", "darkblue", "yellow", "bold")

-- Navigation
paint("MatchParen", "white", "darkblue", "bold")
paint("NonText", "darkblue", "bg")
paint("SpecialKey", "darkcyan")
paint("Whitespace", "darkgray")

-- Messages and menus
paint("Directory", "cyan")
paint("Title", "magenta", nil, "bold")
paint("ErrorMsg", "white", "darkblue")
paint("WarningMsg", "red", nil, "bold")
paint("MoreMsg", "darkgreen")
paint("ModeMsg", "ice", nil, "bold")
paint("Question", "green")
paint("WildMenu", "yellow", "bg")
paint("Todo", "red", "darkblue", "bold")

-- Syntax
paint("Comment SpecialComment", "darkgreen", "bg", "italic")
paint("Constant Tag", "blue", "bg")
paint("String Character Debug", "red", "bg")
paint("Number Boolean Float", "magenta", "bg")
paint("Identifier", "darkcyan", "bg")
paint("Function", "cyan", "bg")
paint("Statement Conditional Repeat Label Keyword Exception", "darkblue", "bg")
paint("Include Type StorageClass Structure Typedef", "darkblue", "bg")
paint("Operator Delimiter", "fg", "bg")
paint("PreProc Define Macro PreCondit Special SpecialChar", "brown", "bg")
paint("Underlined", nil, nil, "underline")
paint("Bold", nil, nil, "bold")
paint("Italic", nil, nil, "italic")
paint("Ignore", "bg")

-- Errors and changes
paint("Error", "white", "red")
paint("Added", "darkgreen")
paint("Changed", "magenta")
paint("Removed", "red")
paint("DiffAdd", nil, "darkblue")
paint("DiffChange", nil, "magenta")
paint("DiffDelete", "blue", "cyan")
paint("DiffText", nil, "red", "bold")

-- Diagnostics
paint("DiagnosticError", "diag_error")
paint("DiagnosticWarn", "yellow")
paint("DiagnosticInfo", "blue")
paint("DiagnosticHint", "cyan")
paint("DiagnosticOk", "green")
paint("DiagnosticUnderlineError", nil, nil, "undercurl", "diag_error")
paint("DiagnosticUnderlineWarn", nil, nil, "undercurl", "yellow")
paint("DiagnosticUnderlineInfo", nil, nil, "undercurl", "blue")
paint("DiagnosticUnderlineHint", nil, nil, "undercurl", "cyan")
paint("DiagnosticVirtualTextError DiagnosticSignError", "diag_error", "bg")
paint("DiagnosticVirtualTextWarn DiagnosticSignWarn", "yellow", "bg")
paint("DiagnosticVirtualTextInfo DiagnosticSignInfo", "blue", "bg")
paint("DiagnosticVirtualTextHint DiagnosticSignHint", "cyan", "bg")

-- Spelling
paint("SpellBad", nil, nil, "undercurl", "red")
paint("SpellCap", nil, nil, "undercurl", "blue")
paint("SpellLocal", nil, nil, "undercurl", "cyan")
paint("SpellRare", nil, nil, "undercurl", "magenta")

-- GitSigns and Telescope
paint("GitSignsAdd", "darkgreen", "bg")
paint("GitSignsChange", "magenta", "bg")
paint("GitSignsDelete", "red", "bg")
paint("TelescopeNormal", "fg", "bg")
paint("TelescopeBorder", "gray", "bg")
paint("TelescopeTitle", "magenta", "bg", "bold")
paint("TelescopePromptNormal", "fg", "cursorline")
paint("TelescopePromptBorder", "gray", "cursorline")
paint("TelescopeResultsTitle", "blue", "bg", "bold")
paint("TelescopePreviewTitle", "cyan", "bg", "bold")
paint("TelescopeSelection", nil, "cursorline", "bold")
paint("TelescopeMatching", "yellow", nil, "bold")

-- Tree-sitter
paint("@parameter @variable", "fg", "bg")
paint("@property", "darkcyan", "bg")
vim.api.nvim_set_hl(0, "@comment", { link = "Comment" })
vim.api.nvim_set_hl(0, "@constant", { link = "Constant" })
vim.api.nvim_set_hl(0, "@string", { link = "String" })
vim.api.nvim_set_hl(0, "@number", { link = "Number" })
vim.api.nvim_set_hl(0, "@boolean", { link = "Boolean" })
vim.api.nvim_set_hl(0, "@function", { link = "Function" })
vim.api.nvim_set_hl(0, "@method", { link = "Function" })
vim.api.nvim_set_hl(0, "@keyword", { link = "Keyword" })
vim.api.nvim_set_hl(0, "@type", { link = "Type" })

-- LSP references
paint("LspReferenceText LspReferenceRead LspReferenceWrite", nil, "cursorline")

vim.api.nvim_set_hl(0, "cIncluded", { link = "Include" })

-- Cream colorscheme for Neovim
-- A warm, creamy orange light theme

vim.cmd("hi clear")
if vim.fn.exists("syntax_on") then
  vim.cmd("syntax reset")
end

vim.o.background = "light"
vim.g.colors_name = "cream"

local colors = {
  -- Base colors
  bg = "#fff4e6",
  fg = "#3e2723",

  -- UI elements
  cursor_line = "#ffefd5",
  cursor = "#3e2723",
  selection = "#ffd699",
  line_nr = "#b8860b",
  line_nr_bg = "#fff8e7",
  cursor_line_nr = "#ff8c00",

  -- Borders and splits
  border = "#ffd699",
  vert_split = "#ffd699",

  -- Status line
  statusline_bg = "#ffd699",
  statusline_fg = "#3e2723",

  -- Syntax colors
  comment = "#8b6914",
  string = "#558b2f",
  number = "#d84315",
  boolean = "#c2185b",
  keyword = "#6a1b9a",
  function_name = "#0277bd",
  type = "#c2185b",
  constant = "#c2185b",
  operator = "#d84315",
  variable = "#1565c0",

  -- Diagnostics
  error = "#d32f2f",
  warning = "#f57c00",
  info = "#1976d2",
  hint = "#388e3c",

  -- Git
  git_add = "#2e7d32",
  git_change = "#f57c00",
  git_delete = "#c62828",

  -- Special
  special = "#e65100",
  delimiter = "#5d4037",

  -- None (transparent)
  none = "NONE",
}

local function hi(group, opts)
  local cmd = "highlight " .. group
  if opts.fg then cmd = cmd .. " guifg=" .. opts.fg end
  if opts.bg then cmd = cmd .. " guibg=" .. opts.bg end
  if opts.gui then cmd = cmd .. " gui=" .. opts.gui end
  if opts.sp then cmd = cmd .. " guisp=" .. opts.sp end
  vim.cmd(cmd)
end

-- Editor
hi("Normal", { fg = colors.fg, bg = colors.none })
hi("NormalNC", { fg = colors.fg, bg = colors.none })
hi("NormalFloat", { fg = colors.fg, bg = colors.bg })
hi("FloatBorder", { fg = colors.border, bg = colors.bg })
hi("EndOfBuffer", { fg = colors.line_nr, bg = colors.none })
hi("Cursor", { fg = colors.bg, bg = colors.cursor })
hi("CursorLine", { bg = "#fff9f0" })
hi("CursorLineNr", { fg = colors.cursor_line_nr, bg = "#fff9f0", gui = "bold" })
hi("LineNr", { fg = colors.line_nr, bg = colors.none })
hi("SignColumn", { fg = colors.fg, bg = colors.none })
hi("ColorColumn", { bg = colors.cursor_line })

-- Selection and Search
hi("Visual", { bg = colors.selection })
hi("VisualNOS", { bg = colors.selection })
hi("Search", { fg = colors.fg, bg = "#ffcc80" })
hi("IncSearch", { fg = colors.bg, bg = colors.cursor_line_nr })
hi("CurSearch", { fg = colors.bg, bg = colors.cursor_line_nr })

-- Status Line
hi("StatusLine", { fg = colors.statusline_fg, bg = colors.none, gui = "bold" })
hi("StatusLineNC", { fg = colors.line_nr, bg = colors.none })
hi("VertSplit", { fg = colors.vert_split, bg = colors.none })
hi("WinSeparator", { fg = colors.vert_split, bg = colors.none })

-- Tab Line
hi("TabLine", { fg = colors.fg, bg = colors.none })
hi("TabLineFill", { fg = colors.fg, bg = colors.none })
hi("TabLineSel", { fg = colors.fg, bg = colors.selection, gui = "bold" })

-- Popup Menu
hi("Pmenu", { fg = colors.fg, bg = colors.bg })
hi("PmenuSel", { fg = colors.bg, bg = colors.cursor_line_nr, gui = "bold" })
hi("PmenuSbar", { bg = colors.selection })
hi("PmenuThumb", { bg = colors.cursor_line_nr })

-- Messages
hi("ErrorMsg", { fg = colors.error, bg = colors.none, gui = "bold" })
hi("WarningMsg", { fg = colors.warning, bg = colors.none, gui = "bold" })
hi("ModeMsg", { fg = colors.fg, gui = "bold" })
hi("MoreMsg", { fg = colors.hint, gui = "bold" })
hi("Question", { fg = colors.info, gui = "bold" })

-- Diff
hi("DiffAdd", { fg = colors.git_add, bg = "#e8f5e9" })
hi("DiffChange", { fg = colors.git_change, bg = "#fff3e0" })
hi("DiffDelete", { fg = colors.git_delete, bg = "#ffebee" })
hi("DiffText", { fg = colors.git_change, bg = "#ffe0b2", gui = "bold" })

-- Folds
hi("Folded", { fg = colors.comment, bg = colors.none })
hi("FoldColumn", { fg = colors.comment, bg = colors.none })

-- Spell
hi("SpellBad", { fg = colors.error, gui = "undercurl", sp = colors.error })
hi("SpellCap", { fg = colors.info, gui = "undercurl", sp = colors.info })
hi("SpellLocal", { fg = colors.hint, gui = "undercurl", sp = colors.hint })
hi("SpellRare", { fg = colors.warning, gui = "undercurl", sp = colors.warning })

-- Syntax
hi("Comment", { fg = colors.comment, gui = "italic" })
hi("Constant", { fg = colors.constant })
hi("String", { fg = colors.string })
hi("Character", { fg = colors.string })
hi("Number", { fg = colors.number })
hi("Boolean", { fg = colors.boolean })
hi("Float", { fg = colors.number })

hi("Identifier", { fg = colors.variable })
hi("Function", { fg = colors.function_name, gui = "bold" })

hi("Statement", { fg = colors.keyword, gui = "bold" })
hi("Conditional", { fg = colors.keyword, gui = "bold" })
hi("Repeat", { fg = colors.keyword, gui = "bold" })
hi("Label", { fg = colors.keyword })
hi("Operator", { fg = colors.operator })
hi("Keyword", { fg = colors.keyword, gui = "bold" })
hi("Exception", { fg = colors.error, gui = "bold" })

hi("PreProc", { fg = "#00838f" })
hi("Include", { fg = "#00838f" })
hi("Define", { fg = "#00838f" })
hi("Macro", { fg = "#00838f" })
hi("PreCondit", { fg = "#00838f" })

hi("Type", { fg = colors.type, gui = "bold" })
hi("StorageClass", { fg = colors.keyword, gui = "bold" })
hi("Structure", { fg = colors.type })
hi("Typedef", { fg = colors.type })

hi("Special", { fg = colors.special })
hi("SpecialChar", { fg = colors.special })
hi("Tag", { fg = colors.function_name })
hi("Delimiter", { fg = colors.delimiter })
hi("SpecialComment", { fg = colors.comment, gui = "italic" })
hi("Debug", { fg = colors.error })

hi("Underlined", { fg = colors.function_name, gui = "underline" })
hi("Ignore", { fg = colors.comment })
hi("Error", { fg = colors.error, bg = colors.none, gui = "bold" })
hi("Todo", { fg = colors.warning, bg = colors.none, gui = "bold" })

-- Matching
hi("MatchParen", { fg = colors.bg, bg = colors.cursor_line_nr, gui = "bold" })

-- Directory
hi("Directory", { fg = colors.function_name, gui = "bold" })

-- Title
hi("Title", { fg = colors.type, gui = "bold" })

-- Treesitter
hi("@variable", { fg = colors.fg })
hi("@variable.builtin", { fg = colors.variable })
hi("@variable.parameter", { fg = colors.variable })
hi("@variable.member", { fg = colors.variable })

hi("@constant", { fg = colors.constant })
hi("@constant.builtin", { fg = colors.constant })

hi("@string", { fg = colors.string })
hi("@string.escape", { fg = colors.special })
hi("@string.special", { fg = colors.special })

hi("@number", { fg = colors.number })
hi("@boolean", { fg = colors.boolean })

hi("@function", { fg = colors.function_name, gui = "bold" })
hi("@function.builtin", { fg = colors.function_name })
hi("@function.method", { fg = colors.function_name })

hi("@keyword", { fg = colors.keyword, gui = "bold" })
hi("@keyword.function", { fg = colors.keyword, gui = "bold" })
hi("@keyword.return", { fg = colors.keyword, gui = "bold" })
hi("@keyword.operator", { fg = colors.keyword })

hi("@type", { fg = colors.type, gui = "bold" })
hi("@type.builtin", { fg = colors.type })

hi("@operator", { fg = colors.operator })
hi("@punctuation.delimiter", { fg = colors.delimiter })
hi("@punctuation.bracket", { fg = colors.delimiter })

hi("@comment", { fg = colors.comment, gui = "italic" })

-- LSP
hi("DiagnosticError", { fg = colors.error })
hi("DiagnosticWarn", { fg = colors.warning })
hi("DiagnosticInfo", { fg = colors.info })
hi("DiagnosticHint", { fg = colors.hint })

hi("DiagnosticVirtualTextError", { fg = colors.error, bg = colors.none })
hi("DiagnosticVirtualTextWarn", { fg = colors.warning, bg = colors.none })
hi("DiagnosticVirtualTextInfo", { fg = colors.info, bg = colors.none })
hi("DiagnosticVirtualTextHint", { fg = colors.hint, bg = colors.none })

hi("DiagnosticUnderlineError", { gui = "undercurl", sp = colors.error })
hi("DiagnosticUnderlineWarn", { gui = "undercurl", sp = colors.warning })
hi("DiagnosticUnderlineInfo", { gui = "undercurl", sp = colors.info })
hi("DiagnosticUnderlineHint", { gui = "undercurl", sp = colors.hint })

-- Git Signs
hi("GitSignsAdd", { fg = colors.git_add, bg = colors.none })
hi("GitSignsChange", { fg = colors.git_change, bg = colors.none })
hi("GitSignsDelete", { fg = colors.git_delete, bg = colors.none })

-- NvimTree
hi("NvimTreeNormal", { fg = colors.fg, bg = colors.none })
hi("NvimTreeNormalNC", { fg = colors.fg, bg = colors.none })
hi("NvimTreeEndOfBuffer", { fg = colors.line_nr, bg = colors.none })
hi("NvimTreeVertSplit", { fg = colors.vert_split, bg = colors.none })
hi("NvimTreeFolderName", { fg = colors.function_name })
hi("NvimTreeFolderIcon", { fg = colors.function_name })
hi("NvimTreeRootFolder", { fg = colors.type, gui = "bold" })
hi("NvimTreeSpecialFile", { fg = colors.special })
hi("NvimTreeExecFile", { fg = colors.git_add })
hi("NvimTreeImageFile", { fg = colors.warning })

-- Telescope
hi("TelescopeNormal", { fg = colors.fg, bg = colors.bg })
hi("TelescopeBorder", { fg = colors.border, bg = colors.bg })
hi("TelescopeSelection", { fg = colors.fg, bg = colors.selection, gui = "bold" })
hi("TelescopeMatching", { fg = colors.cursor_line_nr, gui = "bold" })

-- Which-key
hi("WhichKey", { fg = colors.function_name })
hi("WhichKeyGroup", { fg = colors.keyword })
hi("WhichKeyDesc", { fg = colors.fg })
hi("WhichKeySeparator", { fg = colors.comment })

-- Flat Remix-inspired palette, adapted from the btop theme.
vim.cmd.highlight('clear')
vim.o.background = 'dark'
vim.g.colors_name = 'flat-remix'

local colors = {
  bg = '#000000', surface = '#161a22', selection = '#303d52',
  fg = '#e6e6e6', muted = '#949da8', blue = '#4aaee6',
  teal = '#23bac2', green = '#54bd8e', orange = '#fea44c',
  red = '#fe7171', purple = '#c58cde', pink = '#f28db0',
}
local highlights = {
  Normal = { fg = colors.fg, bg = colors.bg },
  NormalNC = { fg = colors.fg, bg = colors.bg },
  NormalFloat = { fg = colors.fg, bg = colors.surface },
  FloatBorder = { fg = colors.blue, bg = colors.surface },
  CursorLine = { bg = colors.surface },
  CursorLineNr = { fg = colors.orange, bold = true },
  LineNr = { fg = colors.muted },
  SignColumn = { bg = colors.bg },
  EndOfBuffer = { fg = colors.bg, bg = colors.bg },
  Visual = { bg = colors.selection },
  Search = { fg = colors.bg, bg = colors.orange },
  IncSearch = { fg = colors.bg, bg = colors.teal },
  Pmenu = { fg = colors.fg, bg = colors.surface },
  PmenuSel = { fg = colors.fg, bg = colors.selection },
  StatusLine = { fg = colors.fg, bg = colors.selection },
  StatusLineNC = { fg = colors.muted, bg = colors.surface },
  VertSplit = { fg = colors.selection },
  WinSeparator = { fg = colors.selection },
  Comment = { fg = colors.muted, italic = true },
  Constant = { fg = colors.orange },
  String = { fg = colors.green },
  Character = { fg = colors.green },
  Number = { fg = colors.orange },
  Boolean = { fg = colors.orange },
  Identifier = { fg = colors.fg },
  Function = { fg = colors.blue },
  Statement = { fg = colors.purple },
  Keyword = { fg = colors.purple },
  Operator = { fg = colors.teal },
  PreProc = { fg = colors.pink },
  Type = { fg = colors.teal },
  Special = { fg = colors.orange },
  Underlined = { fg = colors.blue, underline = true },
  Error = { fg = colors.red, bold = true },
  Todo = { fg = colors.bg, bg = colors.orange, bold = true },
  DiagnosticError = { fg = colors.red },
  DiagnosticWarn = { fg = colors.orange },
  DiagnosticInfo = { fg = colors.blue },
  DiagnosticHint = { fg = colors.teal },
}
for group, style in pairs(highlights) do
  vim.api.nvim_set_hl(0, group, style)
end
local links = {
  ['@variable'] = 'Identifier', ['@variable.builtin'] = 'Special',
  ['@function'] = 'Function', ['@function.call'] = 'Function',
  ['@function.builtin'] = 'Function', ['@method'] = 'Function',
  ['@keyword'] = 'Keyword', ['@string'] = 'String',
  ['@number'] = 'Number', ['@boolean'] = 'Boolean',
  ['@type'] = 'Type', ['@constant'] = 'Constant',
  ['@operator'] = 'Operator', ['@comment'] = 'Comment',
  ['@punctuation'] = 'Normal', ['@property'] = 'Identifier',
}
for group, target in pairs(links) do
  vim.api.nvim_set_hl(0, group, { link = target })
end

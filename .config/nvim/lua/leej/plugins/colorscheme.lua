return {
  'morhetz/gruvbox',
  config = function()
  vim.cmd [[colorscheme gruvbox]]
  vim.cmd [[set cursorline]]
  vim.cmd [[set cursorlineopt=number]]
  vim.opt.termguicolors = false -- this option makes gui look better in a certain case
  end,
}

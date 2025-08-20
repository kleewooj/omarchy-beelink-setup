return {
  'numToStr/Comment.nvim', -- "gc" to comment visual regions/lines
  'tpope/vim-sleuth', -- Detect tabstop and shiftwidth automatically
  -- Git related plugins
  'tpope/vim-fugitive',
  'tpope/vim-rhubarb',
  'lewis6991/gitsigns.nvim',
  -- buffer tab : forked from vim-airline
  "kleewooj/vim-airline-rev",
  'jeffkreeftmeijer/vim-numbertoggle',
  'scrooloose/nerdtree',
  'nvim-lua/plenary.nvim',
  'theprimeagen/harpoon',
  'mhinz/vim-startify',
  'mbbill/undotree',
  'voldikss/vim-floaterm',
  -- fzf addition
  { 'junegunn/fzf', build = ":call fzf#install()" },
  { 'junegunn/fzf.vim' },
}

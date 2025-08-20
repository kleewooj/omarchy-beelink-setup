-- my own configuration
-- delete all opened buffer execpt for the buffer I am in
vim.api.nvim_set_keymap( "n", "<leader>bd", ":%bd|e#|bd#<cr>", { noremap = true })
-- Toggle between different line numbering states
function ToggleLineNumbers()
  if vim.wo.number and vim.wo.relativenumber then
    -- Case: nu rnu (both absolute and relative)
    vim.wo.number = true
    vim.wo.relativenumber = false
  elseif vim.wo.number then
    -- Case: nu nornu (only absolute numbers)
    vim.wo.number = false
    vim.wo.relativenumber = false
  else
    -- Case: nonu nornu (no line numbers)
    vim.wo.number = true
    vim.wo.relativenumber = true
  end
end
-- Create a keymap to toggle line numbers (e.g., <Leader>n)
vim.api.nvim_set_keymap('n', '<Leader>nn', ':lua ToggleLineNumbers()<CR>', { noremap = true, silent = true })

-- copy to system clipboard : this should be removed in linux!!!
-- vim.api.nvim_set_option("clipboard","unnamed")
-- read the file again, forcing dos file format
vim.api.nvim_set_keymap( "n", "<leader>m", ":e ++ff=dos<cr>", { desc = 'erase ^M character' })
-- diff two files from two windows
vim.api.nvim_set_keymap( "n", "<leader>df", ":windo diffthis<cr>", { desc = 'diff two files from two windows' })

-- Toggle indent blank line
vim.api.nvim_set_keymap('n', '<Leader>bb', ':IBLToggle<CR>', { noremap = true, silent = true })

-- from keymap.lua
vim.api.nvim_set_keymap( "n", "<leader>ev", ":edit $HOME/.config/nvim/lua/leej/mine.lua<cr>", { noremap = true })
vim.api.nvim_set_keymap( "n", "<leader>et", ":edit $HOME/.tmux.conf<cr>", { noremap = true })
vim.api.nvim_set_keymap( "n", "<leader>eb", ":edit $HOME/.bashrc<cr>", { noremap = true })
vim.api.nvim_set_keymap( "n", "<leader>el", ":edit $HOME/.config/nvim/lua/leej/lazy.lua<cr>", { noremap = true })
vim.api.nvim_set_keymap( "n", "<leader><cr>", ":noh<cr>", { noremap = true })
vim.api.nvim_set_keymap( "n", "<leader>N", ":bn<cr>", { noremap = true })
vim.api.nvim_set_keymap( "n", "<leader>P", ":bp<cr>", { noremap = true })
vim.api.nvim_set_keymap( "n", "<leader>cd", ":cd %:p:h<cr>:pwd<cr>", { noremap = true })

-- Keymaps for better default experience
vim.keymap.set({ 'n', 'v' }, '<Space>', '<Nop>', { silent = true })

-- Remap for dealing with word wrap
vim.keymap.set('n', 'k', "v:count == 0 ? 'gk' : 'k'", { expr = true, silent = true })
vim.keymap.set('n', 'j', "v:count == 0 ? 'gj' : 'j'", { expr = true, silent = true })

-- useful remap from Primeagen
vim.keymap.set("n", "J", "mzJ`z")
vim.keymap.set("n", "<C-d>", "<C-d>zz")
vim.keymap.set("n", "<C-u>", "<C-u>zz")
vim.keymap.set("n", "n", "nzzzv")
vim.keymap.set("n", "N", "Nzzzv")

-- Keep the original copy in yank
-- Discard the original delete from vim register in delete 
-- Eventually the next paste will run as intended(as supposed to behave) 
vim.keymap.set("x", "<leader>p", [["_dP]])
vim.keymap.set({"n", "v"}, "<leader>y", [["+y]])
vim.keymap.set("n", "<leader>Y", [["+Y]])
vim.keymap.set({"n", "v"}, "<leader>d", [["_d]])

-- Moving cursor through multiple windows
vim.keymap.set("n", "<C-h>", "<C-W>h")
vim.keymap.set("n", "<C-j>", "<C-W>j")
vim.keymap.set("n", "<C-k>", "<C-W>k")
vim.keymap.set("n", "<C-l>", "<C-W>l")

-- Display the current file with the full path
vim.api.nvim_set_keymap( "n", "<leader>F", "1<C-g>", { desc = 'display current buffer [F]ull path' })

-- Opening Oil file explorer
vim.keymap.set("n", "-", "<CMD>Oil --float<CR>", { desc = "Open parent directory" })

-- LSP default config : LspStart and vim.diagnostic.show()
local lsp_config = 0
function ToggleLSP()
  if lsp_config == 0 then
    -- Case: LspStart and vim.diagnostic.hide()
    vim.cmd("LspStart")
    vim.diagnostic.show()
    lsp_config = 1
    print(":LspStart & Show")
  elseif lsp_config == 1 then
    -- Case: LspStart and vim.diagnostic.show()
    -- vim.cmd("LspStart")
    vim.diagnostic.hide()
    lsp_config = 2
    print(":LspStart & Hide")
  else
    -- Case: LspStop
    vim.cmd("LspStop")
    lsp_config = 0
    print(":LspStop")
  end
end

vim.api.nvim_set_keymap('n', '<leader>ls', ":lua ToggleLSP() <CR>", { noremap = true, silent = true })

-- Run mason.nvim : language server install management
vim.api.nvim_set_keymap( "n", "<leader>ms", ":Mason<cr>", { noremap = true })

-- Run lazy.nvim
vim.api.nvim_set_keymap( "n", "<leader>L", ":Lazy<cr>", { noremap = true })
-- Trim trailing whitespce
vim.keymap.set("n", "<leader>tw", [[:%s/\s\+$//e<CR>]], { desc = "Trim trailing whitespace" })

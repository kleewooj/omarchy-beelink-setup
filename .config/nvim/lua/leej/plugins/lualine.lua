return {
  'nvim-lualine/lualine.nvim', -- Fancier statusline
  dependencies = { 'nvim-tree/nvim-web-devicons' },
  config = function()
    require('lualine').setup {
      options = {
        icons_enabled = false,
        theme = 'gruvbox_dark',
        -- theme = 'everforest',
        component_separators = '|',
        section_separators = '',
      },
      -- sections = { lualine_a = {{'mode', fmt = function(str) return str:sub(1,1) end}},
      --              lualine_b = {'branch'},
      --              lualine_c = {
      --               {'diagnostics',
      --                 sources = {'nvim_lsp'},
      --                 sections = {'error', 'warn'},
      --                 symbols = {error = 'E: ', warn = 'W: '},
      --                 colored = true,
      --                 update_in_insert = false,
      --                 diagnostics_color = {
      --                   error = { fg = '#e06c75' },
      --                   warn = { fg = '#e5c07b' },
      --                 },
      --               }
      --             },
      -- }
    }
    -- require('lualine').setup {
    --   options = {
    --     icons_enabled = true,
    --     theme = 'auto',
    --     component_separators = { left = '', right = ''},
    --     section_separators = { left = '', right = ''},
    --     disabled_filetypes = {
    --       statusline = {},
    --       winbar = {},
    --     },
    --     ignore_focus = {},
    --     always_divide_middle = true,
    --     always_show_tabline = true,
    --     globalstatus = false,
    --     refresh = {
    --       statusline = 100,
    --       tabline = 100,
    --       winbar = 100,
    --     }
    --   },
    --   sections = {
    --     lualine_a = {'mode'},
    --     lualine_b = {'branch', 'diff', 'diagnostics'},
    --     lualine_c = {'filename'},
    --     lualine_x = {'encoding', 'fileformat', 'filetype'},
    --     lualine_y = {'progress'},
    --     lualine_z = {'location'}
    --   },
    --   inactive_sections = {
    --     lualine_a = {},
    --     lualine_b = {},
    --     lualine_c = {'filename'},
    --     lualine_x = {'location'},
    --     lualine_y = {},
    --     lualine_z = {}
    --   },
    --   tabline = {},
    --   winbar = {},
    --   inactive_winbar = {},
    --   extensions = {}
    -- }
  end,
}

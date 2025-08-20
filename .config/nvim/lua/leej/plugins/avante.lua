return {
  "yetone/avante.nvim",
  event = "VeryLazy",
  lazy = false,
  version = false, -- Set this to "*" to always pull the latest release version, or set it to false to update to the latest code changes.
  -- opts = {
  --   -- add any opts here
  --   -- for example
  --   provider = "openai",
  --   openai = {
  --     -- endpoint = "https://api.openai.com/v1",
  --     model = "gpt-4o-mini", -- your desired model (or use gpt-4o, etc.)
  --     -- timeout = 30000, -- timeout in milliseconds
  --     -- temperature = 0, -- adjust if needed
  --     -- max_tokens = 4096,
  --     -- reasoning_effort = "high" -- only supported for reasoning models (o1, etc.)
  --   },
  -- },
  opts = {
      --- other configuration items ...
      provider = "openai",
      -- 1) Hard-block file-writing/rewriting tools
      disabled_tools = { "write_to_file", "replace_in_file", "run", "python" },

      behaviour = {
      -- 2) Keep edits manual
        auto_apply_diff_after_generation = false,   -- don’t auto-apply patches
        auto_approve_tool_permissions = false,      -- always ask; never auto-run tools
        -- auto_apply = false, -- disables direct editing
        auto_apply_edits = false, -- disables direct editing
        suggest_mode = true, -- always propose solution instead
      },

      providers = {
        openai = {
          endpoint = "https://api.openai.com/v1",
          model = "gpt-4o-mini", -- your desired model (or use gpt-4o, etc.)
          timeout = 30000, -- Timeout in milliseconds, increase this for reasoning models
          extra_request_body = {
            temperature = 0,
            max_completion_tokens = 8192, -- Increase this to include reasoning tokens (for reasoning models)
            reasoning_effort = "medium", -- low|medium|high, only used for reasoning models
          },
        },
    },
  },

  -- if you want to build from source then do `make BUILD_FROM_SOURCE=true`
  build = "make",
  -- build = "powershell -ExecutionPolicy Bypass -File Build.ps1 -BuildFromSource false" -- for windows
  dependencies = {
    "nvim-treesitter/nvim-treesitter",
    "stevearc/dressing.nvim",
    "MunifTanjim/nui.nvim",
    --- The below dependencies are optional,
    "echasnovski/mini.pick", -- for file_selector provider mini.pick
    "nvim-telescope/telescope.nvim", -- for file_selector provider telescope
    "hrsh7th/nvim-cmp", -- autocompletion for avante commands and mentions
    "ibhagwan/fzf-lua", -- for file_selector provider fzf
    "zbirenbaum/copilot.lua", -- for providers='copilot'
    {
      -- support for image pasting
      "HakonHarnes/img-clip.nvim",
      event = "VeryLazy",
      opts = {
        -- recommended settings
        default = {
          embed_image_as_base64 = false,
          prompt_for_file_name = false,
          drag_and_drop = {
            insert_mode = true,
          },
          -- required for Windows users
          use_absolute_path = true,
        },
      },
    },
    -- {
    --   -- Make sure to set this up properly if you have lazy=true
    --   'MeanderingProgrammer/render-markdown.nvim',
    --   opts = {
    --     file_types = { "markdown", "Avante" },
    --   },
    --   ft = { "markdown", "Avante" },
    -- },
  },
}

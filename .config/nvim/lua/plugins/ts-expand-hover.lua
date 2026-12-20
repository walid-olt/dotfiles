return {
  -- 1. Enable hoverVerbosityLevel on your tsc / tsgo LSP server
  {
    "neovim/nvim-lspconfig",
    opts = {
      servers = {
        tsc = { -- Note: rename this key to `tsgo` if your Mason/lspconfig uses that name
          capabilities = {
            experimental = { hoverVerbosityLevel = true },
          },
          settings = {
            -- Optional: increase character limit before TypeScript truncates huge types
            ["js/ts"] = { maximumHoverLength = 5000 },
          },
        },
      },
    },
  },

  -- 2. Install and configure the progressive hover expansion plugin
  {
    "nemanjamalesija/ts-expand-hover.nvim",
    ft = { "typescript", "typescriptreact" },
    opts = {
      keymaps = {
        hover = "K",
        expand = { "m" },
        collapse = "-",
        close = { "q", "<Esc>" },
      },
    },
  },
}

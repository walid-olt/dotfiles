return {
  "neovim/nvim-lspconfig",
  opts = {
    servers = {
      tailwindcss = {
        filetypes = {
          "html",
          "javascript",
          "typescript",
          "react",
          "vue",
          "svelte",
          "rust",
          "heex",
          "elixir",
        },
      },
      tsc = {
        settings = {
          ["js/ts"] = {
            referencesCodeLens = { enabled = false },
            implementationsCodeLens = { enabled = false },
          },
        },
      },
      biome = { enabled = false },
      eslint = { enabled = false },
    },
  },
}

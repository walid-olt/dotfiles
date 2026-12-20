-- Options are automatically loaded before lazy.nvim startup
-- Default options that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/options.lua
-- Add any additional options here
vim.opt.guicursor = "n-v-c:block,i-ci-ve:ver25,r-cr:hor20,o:hor50"
-- Opt-out of watching massive generated folders
vim.opt.wildignore:append({ "*/node_modules/*", "*/.next/*", "*/dist/*" })
-- don't climb dir tree
vim.g.root_spec = { "cwd" }
-- LazyVim's tsc server uses TypeScript 7's native LSP, including tsgo binaries.
vim.g.lazyvim_ts_lsp = "tsc"

require("mason").setup()
require("mason-lspconfig").setup()
-- vim.lsp.enable('clangd')
-- vim.lsp.config('clangd', {
--   cmd = {
--     "clangd",
--     "--experimental-modules-support",
--     "--background-index",
--     "--clang-tidy", -- Optional: enables clang-tidy diagnostics
--     "--skip-preamble-build",
--     -- "--log=verbose",
--     "-j=1",
--     -- "--pch-storage=memory"
--   },
--   filetypes = { "cppm", "c", "cpp", "objc", "objcpp", "cuda" }
-- })
vim.lsp.enable('clice')  -- Better C++
vim.lsp.enable('ruff')
vim.lsp.enable('ty')
-- vim.lsp.enable('terraformls')
vim.lsp.config('tofu_ls', {
  cmd = {'tofu-ls', 'serve' },
  filetypes = {'terraform', 'terraform-vars' },
  root_marks = {'.terraform', '.git' },
})
vim.lsp.enable('tflint')
vim.lsp.enable('yamlls')
vim.lsp.enable('jsonls')
vim.lsp.enable('protols')
vim.lsp.enable('jdtls')
-- For C#, using omnisharp-extended plugin instead
-- vim.lsp.enable('csharp_ls')
vim.lsp.enable('roslyn')
vim.lsp.enable('slangd')
vim.lsp.enable('rust_analyzer')

vim.keymap.set({"n"}, "gh", ":LspClangdSwitchSourceHeader<CR>")
vim.keymap.set({"i"}, "<c-k>", "<c-x><c-o>")
vim.keymap.set({"n"}, "<s-k>", vim.lsp.semantic_tokens.force_refresh)
vim.keymap.set({"n"}, "ml", vim.diagnostic.open_float)
vim.keymap.set({"n"}, "ql", vim.lsp.buf.signature_help)
vim.keymap.set({"n"}, "qh", vim.lsp.buf.hover)
vim.keymap.set("n", "<F2>", vim.lsp.buf.rename)

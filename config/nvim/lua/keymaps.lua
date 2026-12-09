local ls = require("luasnip")

-- Tab to expand/jump forward in snippets
-- vim.keymap.set({"i", "s"}, "<Tab>", function()
--    if ls.expand_or_jumpable() then
--        ls.expand_or_jump()
--    else
--        local keys = vim.api.nvim_replace_termcodes("<Tab>", true, false, true)
--        vim.api.nvim_feedkeys(keys, "n", false)
--    end
--end, { silent = true })

-- Shift-Tab to go backwards in snippets
vim.keymap.set({"i", "s"}, "<S-Tab>", function()
    if ls.jumpable(-1) then
        ls.jump(-1)
    end
end, { silent = true })
-- LSP Navigation
vim.keymap.set("n", "<leader>gd", vim.lsp.buf.definition,
    { desc = "Go to Definition" })

vim.keymap.set("n", "<leader>gr", vim.lsp.buf.references,
    { desc = "Find References" })

vim.keymap.set("n", "<leader>gi", vim.lsp.buf.implementation,
    { desc = "Go to Implementation" })

vim.keymap.set("n", "<leader>rn", vim.lsp.buf.rename,
    { desc = "Rename Symbol" })

vim.keymap.set("n", "K", vim.lsp.buf.hover,
    { desc = "Show Documentation" })

vim.keymap.set("n", "<leader>ca", vim.lsp.buf.code_action,
    { desc = "Code Actions" })

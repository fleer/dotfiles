vim.pack.add({ "https://github.com/stevearc/conform.nvim" }, { confirm = false })

require("conform").setup({
  formatters_by_ft = {
    lua = { "stylua" },
    json = { "jq" },
    -- go = { "gofmt" },
    bash = { "shfmt" },
    typescript = { "eslint_d", "prettierd" },
    -- typescriptreact = { "eslint_d", "prettier" },
    -- vue = { "eslint_d", "prettier" },
    html = { "prettierd" },
    sql = { "sqlfmt" },
    yaml = { "yamlfmt" },
    -- python = { "black" },
    -- javascript = { "prettierd", "prettier", stop_after_first = true },
  },

  format_on_save = function(bufnr)
    if vim.g.disable_autoformat or vim.b[bufnr].disable_autoformat then
      return
    end
    return { timeout_ms = 500, lsp_format = "fallback" }
  end,
})

vim.api.nvim_create_user_command("FormatDisable", function(args)
  if args.bang then
    -- FormatDisable! will disable formatting just for this buffer
    vim.b.disable_autoformat = true
  else
    vim.g.disable_autoformat = true
  end
end, {
  desc = "Disable autoformat-on-save",
  bang = true,
})
vim.api.nvim_create_user_command("FormatEnable", function()
  vim.b.disable_autoformat = false
  vim.g.disable_autoformat = false
end, {
  desc = "Re-enable autoformat-on-save",
})

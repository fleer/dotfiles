vim.pack.add(
  { "https://github.com/neovim/nvim-lspconfig", "https://github.com/b0o/schemastore.nvim" },
  { confirm = false }
)

-- stylua: ignore start
local lsps = vim
  .iter(require("config.languages"))
  :map(function(lang) return lang.lsp end)
  :filter(function(lsp) return lsp end)
  :flatten()
  :totable()
-- stylua: ignore end
vim.lsp.enable(lsps)

vim.api.nvim_create_autocmd("LspAttach", {
  group = vim.api.nvim_create_augroup("f133r_lsp_attach", {}),
  callback = function(event)
    local client = vim.lsp.get_client_by_id(event.data.client_id)

    if client and client:supports_method(vim.lsp.protocol.Methods.textDocument_documentHighlight, event.buf) then
      local highlight_augroup = vim.api.nvim_create_augroup("f133r_lsp_highlight", { clear = true })
      vim.api.nvim_create_autocmd("LspDetach", {
        group = highlight_augroup,
        callback = function(event2)
          vim.lsp.buf.clear_references()
          vim.api.nvim_clear_autocmds({ group = highlight_augroup, buffer = event2.buf })
        end,
      })
    end

    -- Use lsp folding if available
    if client and client:supports_method(vim.lsp.protocol.Methods.textDocument_foldingRange, event.buf) then
      local win = vim.api.nvim_get_current_win()
      vim.wo[win][0].foldexpr = "v:lua.vim.lsp.foldexpr()"
      vim.wo[win][0].foldmethod = "expr"
    end

    -- enable document color if supported (requires nvim >= 0.12)
    if client and client:supports_method(vim.lsp.protocol.Methods.textDocument_documentColor, event.buf) then
      vim.lsp.document_color.enable(true, { bufnr = event.buf }, { style = "virtual" })
    end

    -- allows the LSP to provide formatting/edits as characters are typed in the buffer.
    -- For example, basedpyright uses this to automatically convert python strings to f-strings
    -- when you type { inside them. Lua_ls and rust-analyzer also support this method
    -- for other helpful stuff.
    if client and client:supports_method(vim.lsp.protocol.Methods.textDocument_onTypeFormatting, event.buf) then
      vim.lsp.on_type_formatting.enable(true, { event.data.client_id })
    end

    -- Build in completions if supported
    -- if client and client:supports_method(vim.lsp.protocol.Methods.textDocument_completion, event.buf) then
    --   if
    --     client.server_capabilities.completionProvider
    --     and client.server_capabilities.completionProvider.triggerCharacters
    --   then
    --     local triggers = vim.tbl_filter(function(char)
    --       return char ~= " "
    --     end, client.server_capabilities.completionProvider.triggerCharacters)
    --     client.server_capabilities.completionProvider.triggerCharacters = triggers
    --   end
    --   vim.lsp.completion.enable(true, client.id, event.buf, {
    --     autotrigger = true,
    --     convert = function(item)
    --       return { abbr = item.label:gsub("%b()", "") }
    --     end,
    --   })
    -- end

    if client and client.name == "julials" then
      -- disable virtual text (recommended for julia)
      vim.lsp.handlers["textDocument/publishDiagnostics"] = vim.lsp.with(vim.lsp.diagnostic.on_publish_diagnostics, {
        virtual_text = true,
        underline = false,
        signs = true,
        update_in_insert = false,
      })
    end

    -- disable diagnostics for .env files when using bashls, since they often contain syntax that looks like errors to the LSP but is actually correct
    if client and client.name == "bashls" then
      local bufname = vim.api.nvim_buf_get_name(event.buf)
      if string.match(bufname, "%.env") then
        vim.diagnostic.enable(false, { bufnr = event.buf })
      end
    end

    -- semantic highlighting
    if
      client
      and client.server_capabilities.semanticTokensProvider
      and client.server_capabilities.semanticTokensProvider.full
      and vim.lsp.buf.semantic_tokens_full ~= nil
    then
      local augroup = vim.api.nvim_create_augroup("SemanticTokens", {})
      vim.api.nvim_create_autocmd("TextChanged", {
        group = augroup,
        buffer = event.buf,
        callback = function()
          vim.lsp.buf.semantic_tokens_full()
        end,
      })
      -- fire it first time on load as well
      vim.lsp.buf.semantic_tokens_full()
    end

    -- stylua: ignore start
    vim.keymap.set("n", "<leader>ca", vim.lsp.buf.code_action, { desc = "Code Actions" })
    -- stylua: ignore end

    -- Configure keymaps
    require("plugins.lsp.keymaps").on_attach(client, event.buf)
  end,
})

vim.diagnostic.config({
  severity_sort = true,
  virtual_text = true,
  virtual_lines = {
    current_line = true,
  },
  float = {
    border = "rounded",
  },
  signs = {
    text = {
      [vim.diagnostic.severity.ERROR] = "",
      [vim.diagnostic.severity.WARN] = "",
      [vim.diagnostic.severity.INFO] = "",
      [vim.diagnostic.severity.HINT] = "",
    },
    numhl = {
      [vim.diagnostic.severity.ERROR] = "ErrorMsg",
      [vim.diagnostic.severity.WARN] = "WarningMsg",
      [vim.diagnostic.severity.HINT] = "DiagnosticInfo",
      [vim.diagnostic.severity.INFO] = "DiagnosticHint",
    },
  },
})

vim.lsp.inlay_hint.enable()

-- Enable inline completions for copilot and other LSPs that support it.
vim.lsp.inline_completion.enable()
vim.keymap.set("i", "<C-.>", function()
  if vim.lsp.inline_completion.get() then
    return "<C-.>"
  end
end, { desc = "Accept the current inline completion" })

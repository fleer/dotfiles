local M = {}

local servers = {
  -- gopls = {
  --   hints = {
  --     assignVariableTypes = true,
  --     compositeLiteralFields = true,
  --     compositeLiteralTypes = true,
  --     constantValues = true,
  --     functionTypeParameters = true,
  --     parameterNames = true,
  --     rangeVariableTypes = true,
  --   },
  -- },
  html = {},
  -- arduino_language_server = {},
  r_language_server = {},
  jsonls = {
    settings = {
      json = {
        schemas = require("schemastore").json.schemas(),
      },
    },
  },
  yamlls = {
    settings = {
      yaml = {
        schemaStore = {
          url = "https://www.schemastore.org/api/json/catalog.json",
          enable = true,
        },
        schemas = {
          ["https://raw.githubusercontent.com/instrumenta/kubernetes-json-schema/master/master-standalone-strict/all.json"] = "*-k8s.yaml",
          ["https://json.schemastore.org/github-workflow.json"] = "/.github/workflows/*",
          ["https://raw.githubusercontent.com/argoproj/argo-workflows/master/api/jsonschema/schema.json"] = "/Workflow/*",
          ["https://azuremlschemas.azureedge.net/latest/MLTable.schema.json"] = "MLTable",
        },
        schemaDownload = { enable = true },
        validate = true,
      },
    },
  },
  pyright = {
    settings = {
            python = {
              analysis = {
                typeCheckingMode = "off",
                autoSearchPaths = true,
                useLibraryCodeForTypes = true,
                diagnosticMode = "workspace",
              },
            },
          },
  },
  ruff_lsp = {
    settings = {},
  },
  dockerls = {},
  rust_analyzer = {
    settings = {
      ["rust-analyzer"] = {
        cargo = { allFeatures = true },
        checkOnSave = {
          command = "clippy",
          extraArgs = { "--no-deps" },
        },
      },
    },
  },
  sumneko_lua = {
    settings = {
      Lua = {
        runtime = {
          -- Tell the language server which version of Lua you're using (most likely LuaJIT in the case of Neovim)
          version = "LuaJIT",
          -- Setup your lua path
          path = vim.split(package.path, ";"),
        },
        diagnostics = {
          -- Get the language server to recognize the `vim` global
          globals = { "vim" },
        },
        workspace = {
          -- Make the server aware of Neovim runtime files
          library = {
            [vim.fn.expand("$VIMRUNTIME/lua")] = true,
            [vim.fn.expand("$VIMRUNTIME/lua/vim/lsp")] = true,
          },
        },
        hint = {
          enable = true,
        },
      },
    },
  },
  tsserver = {
    disable_formatting = true,
    settings = {
      javascript = {
        inlayHints = {
          includeInlayEnumMemberValueHints = true,
          includeInlayFunctionLikeReturnTypeHints = true,
          includeInlayFunctionParameterTypeHints = true,
          includeInlayParameterNameHints = "all", -- 'none' | 'literals' | 'all';
          includeInlayParameterNameHintsWhenArgumentMatchesName = true,
          includeInlayPropertyDeclarationTypeHints = true,
          includeInlayVariableTypeHints = true,
        },
      },
      typescript = {
        inlayHints = {
          includeInlayEnumMemberValueHints = true,
          includeInlayFunctionLikeReturnTypeHints = true,
          includeInlayFunctionParameterTypeHints = true,
          includeInlayParameterNameHints = "all", -- 'none' | 'literals' | 'all';
          includeInlayParameterNameHintsWhenArgumentMatchesName = true,
          includeInlayPropertyDeclarationTypeHints = true,
          includeInlayVariableTypeHints = true,
        },
      },
    },
  },
  angularls = {},
  vimls = {},
  julials = {},
}

local function on_attach(client, bufnr)
  local caps = client.server_capabilities

  -- Enable completion triggered by <C-X><C-O>
  -- See `:help omnifunc` and `:help ins-completion` for more information.
  vim.api.nvim_buf_set_option(bufnr, "omnifunc", "v:lua.vim.lsp.omnifunc")

  -- Use LSP as the handler for formatexpr.
  -- See `:help formatexpr` for more information.
  vim.api.nvim_buf_set_option(0, "formatexpr", "v:lua.vim.lsp.formatexpr()")


  -- Configure for Typescript
  if client.name == "tsserver" then
    require("plugins.lsp.ts-utils").setup(client)
  end

  -- nvim-navic for window bar
  if client.server_capabilities.documentSymbolProvider then
    local navic = require("nvim-navic")
    navic.attach(client, bufnr)
  end

  if client.name == "julials" then
    -- disable virtual text (recommended for julia)
    vim.lsp.handlers["textDocument/publishDiagnostics"] = vim.lsp.with(vim.lsp.diagnostic.on_publish_diagnostics, {
      virtual_text = false,
      underline = false,
      signs = true,
      update_in_insert = false,
    })
  end

  if client.name ~= "null-ls" then
    -- inlay-hints
    local ih = require("inlay-hints")
    ih.on_attach(client, bufnr)
    -- semantic highlighting
    if caps.semanticTokensProvider and caps.semanticTokensProvider.full then
      local augroup = vim.api.nvim_create_augroup("SemanticTokens", {})
      vim.api.nvim_create_autocmd("TextChanged", {
        group = augroup,
        buffer = bufnr,
        callback = function()
          vim.lsp.buf.semantic_tokens_full()
        end,
      })
      -- fire it first time on load as well
      vim.lsp.buf.semantic_tokens_full()
    end
  end
end

local function lsp_attach(on_attach)
  vim.api.nvim_create_autocmd("LspAttach", {
    callback = function(args)
      local bufnr = args.buf
      local client = vim.lsp.get_client_by_id(args.data.client_id)
      on_attach(client, bufnr)
    end,
  })
end

local function lsp_capabilities()
  local capabilities = vim.lsp.protocol.make_client_capabilities()
  capabilities.textDocument.completion.completionItem.snippetSupport = true
  capabilities.textDocument.foldingRange = {
    dynamicRegistration = false,
    lineFoldingOnly = true,
  }
  return require("cmp_nvim_lsp").default_capabilities(capabilities)
end

local options = {
  on_attach = on_attach,
  capabilities = lsp_capabilities,
  flags = {
    debounce_text_changes = 150,
  },
}
-- -- Setup LSP handlers
require("plugins.lsp.handlers").setup()

function M.setup()


  lsp_attach(function(client, bufnr)
    -- Configure key mappings
    require("plugins.lsp.keymaps").on_attach(client, bufnr)

    -- Configure formatting
    require("plugins.lsp.format").on_attach(client, bufnr)
  end)

  require("plugins.lsp.null-ls").setup(options)

  -- require("mason-lspconfig").setup({ ensure_installed = vim.tbl_keys(servers) })
  require("mason-lspconfig").setup()
  require("mason-lspconfig").setup_handlers({
    function(server)
      local opts = servers[server] or {}
      opts.capabilities = lsp_capabilities()
      require("lspconfig")[server].setup(opts)
    end,
    ["sumneko_lua"] = function()
    	local opts = vim.tbl_deep_extend("force", options, servers["sumneko_lua"] or {})
    	require("neodev").setup({})
    	lspconfig.sumneko_lua.setup({ opts })
    end,
    ["rust_analyzer"] = function(server)
      local rt = require("rust-tools")
      local opts = servers[server] or {}
      opts.capabilities = lsp_capabilities()
      rt.setup({ server = opts })
    end,
    -- ["tsserver"] = function()
    -- 	local opts = vim.tbl_deep_extend("force", options, servers["tsserver"] or {})
    -- 	require("typescript").setup({
    -- 		disable_commands = false,
    -- 		debug = false,
    -- 		server = opts,
    -- 	})
    -- end,
  })
end

return M

return {
  -- stylua: ignore start
  { mason = { "copilot-language-server" }, lsp = { "copilot" } },
  { treesitter = { "lua" }, mason = { "stylua", "lua-language-server" }, lsp = { "lua_ls" }, },
  -- { treesitter = { "go" }, mason = { "gopls" }, lsp = { "gopls" }, },
  { treesitter = { "json" }, mason = { "jq", "jsonlint" }, },
  { treesitter = { "toml" }, mason = { "taplo"}, lsp = { "taplo" }, },
  { treesitter = { "yaml" }, mason = { "yamlfmt", "yamllint", "yaml-language-server" }, lsp = { "yamlls" }, },
  { treesitter = { "javascript", "typescript", "tsx", "html", "css" }, mason = { "vtsls", "eslint_d", "prettier", "prettierd", "angular-language-server"}, lsp = { "vtsls", "angularls" }, },
  { treesitter = { "bash" }, mason = { "shellcheck", "shfmt", "bash-language-server" }, lsp = { "bashls" }, },
  -- { treesitter = { "rust" }, mason = { "rust-analyzer" }, lsp = { "rust_analyzer" }, },
  -- { treesitter = { "vue" }, mason = { "vue-language-server" }, lsp = { "vue_ls" }, },
  { treesitter = { "python" }, mason = { "ruff", "pyrefly" }, lsp = { "ruff", "pyrefly" }, },
  { treesitter = { "sql" }, mason = { "sqlfluff" }},
  -- { treesitter = { "sql" }, mason = { "sqlfluff", "sqlls" }, lsp = { "sqlls" }, },
  { mason = { "tailwindcss-language-server" }, lsp = { "tailwindcss" }, },
  { mason = { "markdownlint", "markdown-oxide" }, lsp = { "markdown_oxide" }, },
  -- { mason = { "helm-ls" }, lsp = { "helm_ls" }, },
  { mason = { "docker-language-server" }, lsp = { "docker_language_server" }, },
  { mason = { "docker-compose-language-service" }, lsp = { "docker_compose_language_service" }, },
  { mason = { "gh-actions-language-server" }, lsp = { "gh_actions_ls" }, },
  {treesitter = { "julia" }, mason = { "julia-lsp" }, lsp = { "julials" }, },
  -- stylua: ignore end
}

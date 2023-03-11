return {
  {
    "nvim-neorg/neorg",
    dependencies = { { "nvim-lua/plenary.nvim" }, { "nvim-neorg/neorg-telescope" }},
    -- ft = { "norg" },
    cmd = { "Neorg" },
    build = ":Neorg sync-parsers",
    opts = {
      load = {
        ["core.defaults"] = {}, -- Loads default behaviour
        ["core.norg.concealer"] = {}, -- Adds pretty icons to your documents
        ["core.norg.completion"] = {engine = "nvim-cmp", name = "Neorg", }, -- Completion support
        ["core.norg.dirman"] = { -- Manages Neorg workspaces
          config = {
            workspaces = {
              notes = vim.env.HOME .. "/norg-notes/",
            },
            default_workspace = "notes",
          },
        },
        ["core.presenter"] = {
          config = {
            zen_mode = "zen-mode",
          },
        },
        ["core.integrations.telescope"] = {},
      },
    },
  },
}

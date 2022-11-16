local M = {}

function M.setup()
  require("neogen").setup {
    snippet_engine = "luasnip",
    input_after_comment = true, -- (default: true) automatic jump (with insert mode) on inserted annotation
    languages = {
      python = {
        template = {
          annotation_convention = "google_docstrings",
        },
      },
      typescript = {
        template = {
          annotation_convention = "tsdoc",
        },
      },
    },
  }
end

return M

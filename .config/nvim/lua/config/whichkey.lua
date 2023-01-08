local M = {}

local whichkey = require "which-key"

local conf = {
  window = {
    border = "single", -- none, single, double, shadow
    position = "bottom", -- bottom, top
  },
}
whichkey.setup(conf)

local opts = {
  mode = "n", -- Normal mode
  prefix = "<leader>",
  buffer = nil, -- Global mappings. Specify a buffer number for buffer local mappings
  silent = true, -- use `silent` when creating keymaps
  noremap = true, -- use `noremap` when creating keymaps
  nowait = false, -- use `nowait` when creating keymaps
}

local v_opts = {
  mode = "v", -- Visual mode
  prefix = "<leader>",
  buffer = nil, -- Global mappings. Specify a buffer number for buffer local mappings
  silent = true, -- use `silent` when creating keymaps
  noremap = true, -- use `noremap` when creating keymaps
  nowait = false, -- use `nowait` when creating keymaps
}

whichkey.register({
    g = {
      name = "LSP",
      h = { "<cmd>lua vim.lsp.buf.hover()<cr>", "Hover" },
  }}, {
  mode = "n", -- Normal mode
  prefix = nil,
  buffer = nil, -- Global mappings. Specify a buffer number for buffer local mappings
  silent = true, -- use `silent` when creating keymaps
  noremap = true, -- use `noremap` when creating keymaps
  nowait = false, -- use `nowait` when creating keymaps
}
)

local function normal_keymap()
  local keymap_f = nil -- File search
  local keymap_p = nil -- Project search

  keymap_f = {
    name = "Find",
    -- f = { "<cmd>lua require('utils.finder').find_files()<cr>", "Files" },
    f = { "<cmd>lua require('telescope.builtin').find_files()<cr>", "Files" },
    -- TODO: Fix Dotfile path in utils.finder
    d = { "<cmd>lua require('utils.finder').find_dotfiles()<cr>", "Dotfiles" },
    b = { "<cmd>lua require('telescope.builtin').buffers()<cr>", "Buffers" },
    h = { "<cmd>lua require('telescope.builtin').help_tags()<cr>", "Help" },
    m = { "<cmd>lua require('telescope.builtin').marks()<cr>", "Marks" },
    o = { "<cmd>lua require('telescope.builtin').oldfiles()<cr>", "Old Files" },
    g = { "<cmd>lua require('telescope.builtin').live_grep()<cr>", "Live Grep" },
    s = { "<cmd>lua require('telescope.builtin').lsp_document_symbols()<cr>", "Functions" },
    S = { "<cmd>lua require('telescope.builtin').lsp_dynamic_workspace_symbols()<cr>", "Workspace Functions" },
    t = { "<cmd>TodoTelescope<cr>", "TODO" },
    r = { "<cmd>lua require'telescope'.extensions.file_browser.file_browser()<cr>", "File Browser"},
    w = { "<cmd>lua require('utils.finder').current_buffer_fuzzy_find()<cr>", "Current Buffer" },
  }

  keymap_p = {
    name = "Project",
    p = { "<cmd>lua require'telescope'.extensions.project.project{}<cr>", "List" },
    -- s = { "<cmd>Telescope repo list<cr>", "Search" },
  }

  local keymap = {
    ["w"] = { "<cmd>update!<CR>", "Save" },
    ["q"] = { "<cmd>q!<CR>", "Quit" },
    -- ["t"] = { "<cmd>ToggleTerm<CR>", "Terminal" },

    b = {
      name = "Buffer",
      c = { "<Cmd>BDelete this<Cr>", "Close Buffer" },
      f = { "<Cmd>BDelete! this<Cr>", "Force Close Buffer" },
      D = { "<Cmd>BWipeout other<Cr>", "Delete All Buffers" },
    },

    c = {
      name = "Code",
      --[[ d = { "<cmd>DogeGenerate<Cr>", "Generate Doc" }, ]]
      d = { "<cmd>Neogen<Cr>", "Generate Doc" },
      --[[ r = { "<cmd>Lspsaga rename<cr>", "Rename" }, ]]
      l = { "<cmd>lua require('telescope.builtin').lsp_references()<cr>", "Find References" },
      o = { "<cmd>Telescope aerial<Cr>", "Outline" },
      x = "Swap Next Parameter",
      X = "Swap Prev Parameter",
      f = "Select Outer Function",
      F = "Select Outer Class",
    },

    d = {
      name = "Debug",
      s = { "<cmd>lua require('telescope.builtin').spell_suggest()<cr>", "List Spelle Corrections" },
    },

    t = {
      name = "Test",
      a = { "<cmd>lua require('neotest').run.attach()<cr>", "Attach" },
      f = { "<cmd>lua require('neotest').run.run(vim.fn.expand('%'))<cr>", "Run File" },
      F = { "<cmd>lua require('neotest').run.run({vim.fn.expand('%'), strategy = 'dap'})<cr>", "Debug File" },
      l = { "<cmd>lua require('neotest').run.run_last()<cr>", "Run Last" },
      L = { "<cmd>lua require('neotest').run.run_last({ strategy = 'dap' })<cr>", "Debug Last" },
      n = { "<cmd>lua require('neotest').run.run()<cr>", "Run Nearest" },
      N = { "<cmd>lua require('neotest').run.run({strategy = 'dap'})<cr>", "Debug Nearest" },
      o = { "<cmd>lua require('neotest').output.open({ enter = true })<cr>", "Output" },
      S = { "<cmd>lua require('neotest').run.stop()<cr>", "Stop" },
      s = { "<cmd>lua require('neotest').summary.toggle()<cr>", "Summary" },
      p = { "<Plug>PlenaryTestFile", "PlenaryTestFile" },
      v = { "<cmd>TestVisit<cr>", "Visit" },
      x = { "<cmd>TestSuite<cr>", "Suite" },
    },

    o = {
      name = "Overseer",
      C = { "<cmd>OverseerClose<cr>", "OverseerClose" },
      a = { "<cmd>OverseerTaskAction<cr>", "OverseerTaskAction" },
      b = { "<cmd>OverseerBuild<cr>", "OverseerBuild" },
      c = { "<cmd>OverseerRunCmd<cr>", "OverseerRunCmd" },
      d = { "<cmd>OverseerDeleteBundle<cr>", "OverseerDeleteBundle" },
      l = { "<cmd>OverseerLoadBundle<cr>", "OverseerLoadBundle" },
      o = { "<cmd>OverseerOpen!<cr>", "OverseerOpen" },
      q = { "<cmd>OverseerQuickAction<cr>", "OverseerQuickAction" },
      r = { "<cmd>OverseerRun<cr>", "OverseerRun" },
      s = { "<cmd>OverseerSaveBundle<cr>", "OverseerSaveBundle" },
      t = { "<cmd>OverseerToggle!<cr>", "OverseerToggle" },
    },

    l = {
      name = "LSP",
      R = { "<cmd>Trouble lsp_references<cr>", "Trouble References" },
      a = { "<cmd>Telescope lsp_code_actions<CR>", "Code Action" },
      d = { "<cmd>Telescope diagnostics<CR>", "Diagnostics" },
      i = { "<cmd>LspInfo<CR>", "Lsp Info" },
      n = { "<cmd>lua vim.lsp.buf.rename()<CR>", "Rename" },
      r = { "<cmd>Telescope lsp_references<CR>", "Diagnostics" },
      s = { "<cmd>Telescope lsp_document_symbols<CR>", "Diagnostics" },
      t = { "<cmd>TroubleToggle<CR>", "Trouble" },
      L = { "<cmd>lua vim.lsp.codelens.refresh()<CR>", "Refresh CodeLens" },
      l = { "<cmd>lua vim.lsp.codelens.run()<CR>", "Run CodeLens" },
      F = { "<cmd>lua vim.lsp.buf.formatting()<CR>", "Format Document" }
    },

    g = {
      name = "Git",
      c = { "<cmd>lua require('utils.term').git_commit_toggle()<CR>", "Conventional Commits" },
      s = { "<cmd>Git<CR>", "Status" },
      p = { "<cmd>Git push<CR>", "Push" },
      b = { "<cmd>Git blame<CR>", "Blame" },
      h = { "<cmd>0Gclog<cr>", "File History" },
      d = { "<cmd>DiffviewOpen<cr>", "Diffview" },
      l = { "<cmd>lua require('utils.term').git_client_toggle()<CR>", "Lazy Git" },
    },

    r = {
      name = "REPL",
    },

    f = keymap_f,
    p = keymap_p,

    --  o = { [[ <Esc><Cmd>lua require('spectre').open()<CR>]], "Open" },
    s = {
      name = "Search",
      c = { [[ <Esc><Cmd>lua require('utils.cht').cht_input()<CR>]], "cht.sh" },
      s = { [[ <Esc><Cmd>lua require('utils.term').so()<CR>]], "Stack Overflow" },
      w = { [[ <Esc><Cmd>lua require("telescope").extensions.arecibo.websearch()<CR>]], "Web" },
    },

    z = {
      name = "System",
      c = { "<cmd>PackerCompile<cr>", "Compile" },
      i = { "<cmd>PackerInstall<cr>", "Install" },
      p = { "<cmd>PackerProfile<cr>", "Profile" },
      s = { "<cmd>PackerSync<cr>", "Sync" },
      S = { "<cmd>PackerStatus<cr>", "Status" },
      u = { "<cmd>PackerUpdate<cr>", "Update" },
      x = { "<cmd>cd %:p:h<cr>", "Change Directory" },
      l = { "<cmd>lua require('telescope.builtin').colorscheme()<cr>", "Switch Colorscheme" },
      d = { "<cmd>lua require('utils.term').docker_client_toggle()<CR>", "Lazy Docker" },

    },

  }
  whichkey.register(keymap, opts)
end

-- local function visual_keymap()
--   local keymap = {
--     g = {
--       name = "Git",
--       y = {
--         "<cmd>lua require'gitlinker'.get_buf_range_url('v', {action_callback = require'gitlinker.actions'.open_in_browser})<cr>",
--         "Link",
--       },
--     },
--   }

--   whichkey.register(keymap, v_opts)
-- end

local function code_keymap()
  vim.cmd "autocmd FileType * lua CodeRunner()"

  function CodeRunner()
    local bufnr = vim.api.nvim_get_current_buf()
    local ft = vim.api.nvim_buf_get_option(bufnr, "filetype")
    local keymap = nil
    if ft == "python" then
      keymap = {
        name = "Code",
        r = { "<cmd>update<CR><cmd>exec '!python3' shellescape(@%, 1)<cr>", "Run" },
        m = { "<cmd>TermExec cmd='nodemon -e py %'<cr>", "Monitor" },
        i = { "<cmd>cexpr system('refurb --quiet ' . shellescape(expand('%'))) | copen<cr>", "Inspect" },
      }
    elseif ft == "lua" then
      keymap = {
        name = "Code",
        r = { "<cmd>luafile %<cr>", "Run" },
      }
    elseif ft == "rust" then
      keymap = {
        name = "Code",
        r = { "<cmd>Cargo run<cr>", "Run" },
        D = { "<cmd>RustDebuggables<cr>", "Debuggables" },
        h = { "<cmd>RustHoverActions<cr>", "Hover Actions" },
        R = { "<cmd>RustRunnables<cr>", "Runnables" },
      }
    elseif ft == "go" then
      keymap = {
        name = "Code",
        r = { "<cmd>GoRun<cr>", "Run" },
      }
    elseif ft == "typescript" or ft == "typescriptreact" then
      keymap = {
        name = "Code",
        o = { "<cmd>TSLspOrganize<cr>", "Organize" },
        r = { "<cmd>TSLspRenameFile<cr>", "Rename File" },
        i = { "<cmd>TSLspImportAll<cr>", "Import All" },
      }
    end

    if keymap ~= nil then
      whichkey.register(
        { c = keymap },
        { mode = "n", silent = true, noremap = true, buffer = bufnr, prefix = "<leader>" }
      )
    end
  end
end

function M.setup()
  normal_keymap()
  -- visual_keymap()
  code_keymap()
end

return M

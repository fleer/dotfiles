vim.pack.add({ "https://github.com/folke/which-key.nvim" }, { confirm = false })

local wk = require("which-key")
wk.setup({
  show_help = false,
  show_keys = false,
  plugins = { spelling = true },
  preset = "helix",
  triggers = {
    { "<auto>", mode = "nixsotc" },
    { "a", mode = { "n", "v" } },
  },
})

wk.add({
  { "<leader>h", ":%s###<left><left>", desc = "Find and replace" },
  {
    "<leader>ai",
    function()
      require("plugins.utils.term").opencode_client_toggle()
    end,
    desc = "OpenCode",
  },
  { "<leader>/", ":nohlsearch<CR>", desc = "Clear highlighted terms" },
  { "<leader>q", "<cmd>call setqflist([])<cr>", desc = "Clear Quickfix list" },
  { "<leader>d", group = "+Database" },
  { "<leader>f", group = "+File" },
  { "<leader>ff", "<cmd>Telescope find_files<cr>", desc = "Find Files" },
  { "<leader>fr", "<cmd>Telescope oldfiles<cr>", desc = "Recent" },
  { "<leader>fb", "<cmd>Telescope buffers<cr>", desc = "Buffers" },
  { "<leader>fg", "<cmd>Telescope live_grep<cr>", desc = "Grep" },
  { "<leader>ft", "<cmd>TodoTelescope<cr>", desc = "Todo Telescope" },
  { "<leader>g", group = "+Git" },
  {
    "<leader>gc",
    function()
      require("plugins.utils.term").git_commit_toggle()
    end,
    desc = "Conventional Commits",
  },
  { "<leader>gcc", "<cmd>ConventionalCommit<CR>", desc = "Conventional Commit (OpenCode)" },
  { "<leader>gs", "<cmd>Git<CR>", desc = "Status" },
  { "<leader>gP", "<cmd>Git push<CR>", desc = "Push" },
  { "<leader>gp", "<cmd>Git pull<CR>", desc = "Pull" },
  { "<leader>gb", "<cmd>Git blame<CR>", desc = "Blame" },
  { "<leader>gh", "<cmd>0Gclog<cr>", desc = "File History" },
  { "<leader>gd", "<cmd>Gvdiffsplit<cr>", desc = "Diffview" },
  { "<leader>l", group = "+LSP" },
  { "<leader>r", group = "+REPL" },
  { "<leader>c", group = "+Code" },
  { "<leader>t", group = "+Test", icon = "" },
  {
    "<leader>tr",
    function()
      require("neotest").run.run()
    end,
    desc = "Run the nearest test",
  },
  {
    "<leader>tt",
    function()
      -- require("neotest").run.run(vim.fn.getcwd())
      require("neotest").run.run({ suite = true })
    end,
    desc = "Run all tests",
  },
  {
    "<leader>tf",
    function()
      require("neotest").run.run(vim.fn.expand("%"))
    end,
    desc = "Run the current file",
  },
  {
    "<leader>tw",
    function()
      require("neotest").watch.watch()
    end,
    desc = "Watch file",
  },
  { "<leader>ta", "<cmd>w|lua require('neotest').run.attach()<cr>", desc = "Attach" },
  { "<leader>tl", "<cmd>w|lua require('neotest').run.run_last()<cr>", desc = "Last" },
  { "<leader>tn", "<cmd>w|lua require('neotest').run.run()<cr>", desc = "Nearest" },
  { "<leader>to", "<cmd>w|lua require('neotest').output.open({ enter = true })<cr>", desc = "Output" },
  { "<leader>ts", "<cmd>w|lua require('neotest').run.stop()<cr>", desc = "Stop" },
  { "<leader>tS", "<cmd>w|lua require('neotest').summary.toggle()<cr>", desc = "Summary" },
})

---- ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━ --
---- ━━━━━━━━━━━━━━━━━❰ julia ❱━━━━━━━━━━━━━━━━━━━━━━ --
return {
  -- {
  --   "JuliaEditorSupport/julia-vim",
  --   event="BufReadPre"
  -- },
  -- Plugin for formatting Julia code
  {
    "kdheepak/JuliaFormatter.vim",
    cmd = "JuliaFormatterFormat",
    config = function()
      vim.g.JuliaFormatter_always_launch_server = 1
    end,
  },
}

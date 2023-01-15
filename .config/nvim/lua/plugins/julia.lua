 ---- ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━ --
---- ━━━━━━━━━━━━━━━━━❰ julia ❱━━━━━━━━━━━━━━━━━━━━━━ --
return {
    {
      "JuliaEditorSupport/julia-vim",
      event="BufReadPre"
    },
    -- Plugin for formatting Julia code
    {
      "kdheepak/JuliaFormatter.vim",
      cmd="JuliaFormatterFormat"
    },
}

--[[
admonitions.lua - pandoc custom reader: Markdown + MkDocs Material admonitions.

Use in place of `--from markdown`:

    pandoc doc.md --from admonitions.lua --template eisvogel -o doc.pdf

Understands the MkDocs Material admonition syntax
(https://squidfunk.github.io/mkdocs-material/reference/admonitions/):

    !!! note "Optional title"       -> box with title
    !!! warning                     -> default title: type in titlecase ("Warning")
    !!! info ""                     -> box without title bar
    ??? question "Title"            -> collapsible block (rendered expanded in print)
    ???+ tip "Title"                -> collapsible, initially expanded
    !!! note inline end "Title"     -> inline modifiers are accepted, rendered full width

Content is the following block indented by four spaces; admonitions nest.
Each admonition becomes a Div with class "admonition" (plus the type) that
wraps the LaTeX environment `admonition{<type>}{<title>}` (or `admonition*`
without a title), defined by the eisvogel template when the `admonitions`
metadata flag is set. Non-LaTeX output drops the raw LaTeX and keeps the Div.
]]

-- Supported types and their aliases, mapped to the base type.
local TYPES = {
  note = "note",
  abstract = "abstract", summary = "abstract", tldr = "abstract",
  info = "info", todo = "info",
  tip = "tip", hint = "tip", important = "tip",
  success = "success", check = "success", done = "success",
  question = "question", help = "question", faq = "question",
  warning = "warning", caution = "warning", attention = "warning",
  failure = "failure", fail = "failure", missing = "failure",
  danger = "danger", error = "danger",
  bug = "bug",
  example = "example",
  quote = "quote", cite = "quote",
}

local HEADER = "^(%s*)([!?][!?][!?]%+?)%s+([%w_-]+)(.*)$"

local function indent_width(line)
  local ws = line:match("^(%s*)")
  return #ws:gsub("\t", "    ")
end

local function is_blank(line)
  return line:match("^%s*$") ~= nil
end

local function dedent(line, n)
  local expanded = line:gsub("^(%s*)", function(ws) return ws:gsub("\t", "    ") end)
  return expanded:sub(n + 1)
end

--- Splits the text after the type into modifiers and the optional title.
local function parse_rest(rest)
  rest = rest:gsub("^%s+", ""):gsub("%s+$", "")
  local title
  local before, quoted = rest:match('^(.-)%s*"(.*)"$')
  if quoted then
    title, rest = quoted, before
  end
  return title, rest
end

--- Rewrites admonitions into fenced divs, recursively (for nesting).
local function preprocess(lines, depth)
  local out = {}
  local i, fence = 1, nil
  while i <= #lines do
    local line = lines[i]
    local fence_mark = line:match("^%s*(```+)") or line:match("^%s*(~~~+)")
    if fence then
      if fence_mark and fence_mark:sub(1, 1) == fence:sub(1, 1)
          and #fence_mark >= #fence then
        fence = nil
      end
      out[#out + 1] = line
      i = i + 1
    elseif fence_mark then
      fence = fence_mark
      out[#out + 1] = line
      i = i + 1
    else
      local ws, marker, kind, rest = line:match(HEADER)
      if ws then
        local base = indent_width(line)
        local body, j = {}, i + 1
        while j <= #lines
            and (is_blank(lines[j]) or indent_width(lines[j]) >= base + 4) do
          body[#body + 1] = dedent(lines[j], base + 4)
          j = j + 1
        end
        while #body > 0 and is_blank(body[#body]) do
          body[#body] = nil
          j = j - 1
        end
        local title, modifiers = parse_rest(rest)
        local attrs = string.format('.admonition type="%s" marker="%s"',
          kind:lower(), marker)
        if modifiers ~= "" then
          attrs = attrs .. string.format(' modifiers="%s"', modifiers)
        end
        if title then
          attrs = attrs .. string.format(' title="%s"',
            title:gsub("\\", "\\\\"):gsub('"', '\\"'))
        end
        local colons = string.rep(":", 3 + depth + 1)
        out[#out + 1] = ws .. colons .. " {" .. attrs .. "}"
        out[#out + 1] = ""
        for _, l in ipairs(preprocess(body, depth + 1)) do
          out[#out + 1] = is_blank(l) and "" or (ws .. l)
        end
        out[#out + 1] = ""
        out[#out + 1] = ws .. colons
        i = j
      else
        out[#out + 1] = line
        i = i + 1
      end
    end
  end
  return out
end

local function titlecase(s)
  return (s:gsub("^%l", string.upper))
end

local function admonition_div(div, opts)
  local kind = div.attributes.type
  local base = TYPES[kind] or "note"
  local title = div.attributes.title
  div.classes:insert(base)

  local blocks = pandoc.Blocks {}
  if title == "" then
    blocks:insert(pandoc.RawBlock("latex",
      string.format("\\begin{admonition*}{%s}", base)))
  else
    local inlines = title
        and pandoc.utils.blocks_to_inlines(pandoc.read(title, "markdown", opts).blocks)
        or pandoc.Inlines { pandoc.Str(titlecase(kind)) }
    local head = pandoc.Inlines {
      pandoc.RawInline("latex", string.format("\\begin{admonition}{%s}{", base)),
    }
    head:extend(inlines)
    head:insert(pandoc.RawInline("latex", "}"))
    blocks:insert(pandoc.Plain(head))
  end
  blocks:extend(div.content)
  blocks:insert(pandoc.RawBlock("latex",
    title == "" and "\\end{admonition*}" or "\\end{admonition}"))
  div.content = blocks
  return div
end

function Reader(input, opts)
  local text = tostring(input)
  local lines = {}
  for line in (text .. "\n"):gmatch("(.-)\r?\n") do
    lines[#lines + 1] = line
  end
  local doc = pandoc.read(table.concat(preprocess(lines, 0), "\n"), "markdown", opts)

  local found = false
  doc = doc:walk {
    Div = function(div)
      if div.classes:includes("admonition") and div.attributes.type then
        found = true
        return admonition_div(div, opts)
      end
    end,
  }
  if found then
    doc.meta.admonitions = true
  end
  return doc
end

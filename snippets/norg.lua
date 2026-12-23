-- Generated from Obsidian Latex Suite snippets by convert_luasnip.js.
-- Re-run the converter instead of editing by hand.

local ls = require("luasnip")
local s, t, i, f = ls.snippet, ls.text_node, ls.insert_node, ls.function_node
local rep = require("luasnip.extras").rep

-- Context detection for Norg math: $| ... |$ inline, @math ... @end blocks.
local function in_inline_math(line_to_cursor)
  local pos = 1
  while true do
    local open = line_to_cursor:find("$|", pos, true)
    if not open then
      return false
    end
    local close = line_to_cursor:find("|$", open + 2, true)
    if not close then
      return true
    end
    pos = close + 2
  end
end

local function in_math_block()
  local row = vim.api.nvim_win_get_cursor(0)[1]
  local lines = vim.api.nvim_buf_get_lines(0, math.max(0, row - 300), row - 1, false)
  for k = #lines, 1, -1 do
    if lines[k]:match("^%s*@end") then
      return false
    end
    if lines[k]:match("^%s*@math") then
      return true
    end
  end
  return false
end

local function cond_inline(ltc)
  return in_inline_math(ltc or "")
end
local function cond_block()
  return in_math_block()
end
local function cond_math(ltc)
  return in_inline_math(ltc or "") or in_math_block()
end
local function cond_text(ltc)
  return not cond_math(ltc)
end

local snippets, autosnippets = {}, {}
local function add(auto, trig, nodes, opts)
  table.insert(auto and autosnippets or snippets, s(trig, nodes, opts))
end

add(
  true,
  { trig = "mk", wordTrig = false },
  { t({ "$|" }), i(1), t({ "|$" }) },
  { condition = cond_text, show_condition = cond_text }
)
add(
  true,
  { trig = "dm", wordTrig = true },
  { t({ "@math", "" }), i(1), t({ "", "@end" }) },
  { condition = cond_text, show_condition = cond_text }
)
add(
  true,
  { trig = "beg", wordTrig = false },
  { t({ "\\begin{" }), i(1), t({ "}", "" }), i(2), t({ "", "\\end{" }), rep(1), t({ "}" }) },
  { condition = cond_math, show_condition = cond_math }
)
add(
  true,
  { trig = "@a", wordTrig = false },
  { t({ "\\alpha" }) },
  { condition = cond_math, show_condition = cond_math }
)
add(true, { trig = "@b", wordTrig = false }, { t({ "\\beta" }) }, { condition = cond_math, show_condition = cond_math })
add(
  true,
  { trig = "@g", wordTrig = false },
  { t({ "\\gamma" }) },
  { condition = cond_math, show_condition = cond_math }
)
add(
  true,
  { trig = "@G", wordTrig = false },
  { t({ "\\Gamma" }) },
  { condition = cond_math, show_condition = cond_math }
)
add(
  true,
  { trig = "@d", wordTrig = false },
  { t({ "\\delta" }) },
  { condition = cond_math, show_condition = cond_math }
)
add(
  true,
  { trig = "@D", wordTrig = false },
  { t({ "\\Delta" }) },
  { condition = cond_math, show_condition = cond_math }
)
add(
  true,
  { trig = "@e", wordTrig = false },
  { t({ "\\varepsilon" }) },
  { condition = cond_math, show_condition = cond_math }
)
add(
  true,
  { trig = "eps", wordTrig = false },
  { t({ "\\varepsilon" }) },
  { condition = cond_math, show_condition = cond_math }
)
add(
  true,
  { trig = ":e", wordTrig = false },
  { t({ "\\varepsilon" }) },
  { condition = cond_math, show_condition = cond_math }
)
add(true, { trig = "@z", wordTrig = false }, { t({ "\\zeta" }) }, { condition = cond_math, show_condition = cond_math })
add(
  true,
  { trig = "@t", wordTrig = false },
  { t({ "\\theta" }) },
  { condition = cond_math, show_condition = cond_math }
)
add(
  true,
  { trig = "@T", wordTrig = false },
  { t({ "\\Theta" }) },
  { condition = cond_math, show_condition = cond_math }
)
add(
  true,
  { trig = ":t", wordTrig = false },
  { t({ "\\vartheta" }) },
  { condition = cond_math, show_condition = cond_math }
)
add(true, { trig = "@i", wordTrig = false }, { t({ "\\iota" }) }, { condition = cond_math, show_condition = cond_math })
add(
  true,
  { trig = "@k", wordTrig = false },
  { t({ "\\kappa" }) },
  { condition = cond_math, show_condition = cond_math }
)
add(
  true,
  { trig = "@l", wordTrig = false },
  { t({ "\\lambda" }) },
  { condition = cond_math, show_condition = cond_math }
)
add(
  true,
  { trig = "@L", wordTrig = false },
  { t({ "\\Lambda" }) },
  { condition = cond_math, show_condition = cond_math }
)
add(
  true,
  { trig = "@s", wordTrig = false },
  { t({ "\\sigma" }) },
  { condition = cond_math, show_condition = cond_math }
)
add(
  true,
  { trig = "@S", wordTrig = false },
  { t({ "\\Sigma" }) },
  { condition = cond_math, show_condition = cond_math }
)
add(
  true,
  { trig = "@u", wordTrig = false },
  { t({ "\\upsilon" }) },
  { condition = cond_math, show_condition = cond_math }
)
add(
  true,
  { trig = "@U", wordTrig = false },
  { t({ "\\Upsilon" }) },
  { condition = cond_math, show_condition = cond_math }
)
add(
  true,
  { trig = "@o", wordTrig = false },
  { t({ "\\omega" }) },
  { condition = cond_math, show_condition = cond_math }
)
add(
  true,
  { trig = "@O", wordTrig = false },
  { t({ "\\Omega" }) },
  { condition = cond_math, show_condition = cond_math }
)
add(
  true,
  { trig = "ome", wordTrig = false },
  { t({ "\\omega" }) },
  { condition = cond_math, show_condition = cond_math }
)
add(
  true,
  { trig = "Ome", wordTrig = false },
  { t({ "\\Omega" }) },
  { condition = cond_math, show_condition = cond_math }
)
add(
  true,
  { trig = "text", wordTrig = false },
  { t({ "\\text{" }), i(1), t({ "}" }), i(2) },
  { condition = cond_math, show_condition = cond_math }
)
add(
  true,
  { trig = '"', wordTrig = false },
  { t({ "\\text{" }), i(1), t({ "}" }), i(2) },
  { condition = cond_math, show_condition = cond_math }
)
add(true, { trig = "sr", wordTrig = false }, { t({ "^{2}" }) }, { condition = cond_math, show_condition = cond_math })
add(true, { trig = "cb", wordTrig = false }, { t({ "^{3}" }) }, { condition = cond_math, show_condition = cond_math })
add(
  true,
  { trig = "rd", wordTrig = false },
  { t({ "^{" }), i(1), t({ "}" }), i(2) },
  { condition = cond_math, show_condition = cond_math }
)
add(
  true,
  { trig = "_", wordTrig = false },
  { t({ "_{" }), i(1), t({ "}" }), i(2) },
  { condition = cond_math, show_condition = cond_math }
)
add(
  true,
  { trig = "sts", wordTrig = false },
  { t({ "_\\text{" }), i(1), t({ "}" }) },
  { condition = cond_math, show_condition = cond_math }
)
add(
  true,
  { trig = "sq", wordTrig = false },
  { t({ "\\sqrt{ " }), i(1), t({ " }" }), i(2) },
  { condition = cond_math, show_condition = cond_math }
)
add(
  true,
  { trig = "//", wordTrig = false },
  { t({ "\\frac{" }), i(1), t({ "}{" }), i(2), t({ "}" }), i(3) },
  { condition = cond_math, show_condition = cond_math }
)
add(
  true,
  { trig = "ee", wordTrig = false },
  { t({ "e^{ " }), i(1), t({ " }" }), i(2) },
  { condition = cond_math, show_condition = cond_math }
)
add(
  true,
  { trig = "invs", wordTrig = false },
  { t({ "^{-1}" }) },
  { condition = cond_math, show_condition = cond_math }
)
add(
  true,
  { trig = "([A-Za-z])(\\d)", trigEngine = "ecma", wordTrig = false, desc = "Auto letter subscript", priority = 999 },
  {
    f(function(_, snip)
      return snip.captures[1] or ""
    end),
    t({ "_{" }),
    f(function(_, snip)
      return snip.captures[2] or ""
    end),
    t({ "}" }),
  },
  { condition = cond_math, show_condition = cond_math }
)
add(true, { trig = "([^\\\\])(exp|log|ln)", trigEngine = "ecma", wordTrig = false }, {
  f(function(_, snip)
    return snip.captures[1] or ""
  end),
  t({ "\\" }),
  f(function(_, snip)
    return snip.captures[2] or ""
  end),
}, { condition = cond_math, show_condition = cond_math })
add(true, { trig = "conj", wordTrig = false }, { t({ "^{*}" }) }, { condition = cond_math, show_condition = cond_math })
add(
  true,
  { trig = "Re", wordTrig = false },
  { t({ "\\mathrm{Re}" }) },
  { condition = cond_math, show_condition = cond_math }
)
add(
  true,
  { trig = "Im", wordTrig = false },
  { t({ "\\mathrm{Im}" }) },
  { condition = cond_math, show_condition = cond_math }
)
add(
  true,
  { trig = "bf", wordTrig = false },
  { t({ "\\mathbf{" }), i(1), t({ "}" }) },
  { condition = cond_math, show_condition = cond_math }
)
add(
  true,
  { trig = "rm", wordTrig = false },
  { t({ "\\mathrm{" }), i(1), t({ "}" }), i(2) },
  { condition = cond_math, show_condition = cond_math }
)
add(
  true,
  { trig = "cal", wordTrig = false },
  { t({ "\\mathcal{" }), i(1), t({ "}" }), i(2) },
  { condition = cond_math, show_condition = cond_math }
)
add(true, { trig = "([^\\\\])(det)", trigEngine = "ecma", wordTrig = false }, {
  f(function(_, snip)
    return snip.captures[1] or ""
  end),
  t({ "\\" }),
  f(function(_, snip)
    return snip.captures[2] or ""
  end),
}, { condition = cond_math, show_condition = cond_math })
add(
  true,
  { trig = "trace", wordTrig = false },
  { t({ "\\mathrm{Tr}" }) },
  { condition = cond_math, show_condition = cond_math }
)
add(
  true,
  { trig = "argmax", wordTrig = false },
  { t({ "\\mathrm{argmax}" }) },
  { condition = cond_math, show_condition = cond_math }
)
add(
  true,
  { trig = "trans", wordTrig = false },
  { t({ "^{\\top}" }) },
  { condition = cond_math, show_condition = cond_math }
)
add(
  true,
  { trig = "([a-zA-Z])hat", trigEngine = "ecma", wordTrig = false },
  { t({ "\\hat{" }), f(function(_, snip)
    return snip.captures[1] or ""
  end), t({ "}" }) },
  { condition = cond_math, show_condition = cond_math }
)
add(
  true,
  { trig = "([a-zA-Z])bar", trigEngine = "ecma", wordTrig = false },
  { t({ "\\bar{" }), f(function(_, snip)
    return snip.captures[1] or ""
  end), t({ "}" }) },
  { condition = cond_math, show_condition = cond_math }
)
add(
  true,
  { trig = "([a-zA-Z])dot", trigEngine = "ecma", wordTrig = false, priority = 999 },
  { t({ "\\dot{" }), f(function(_, snip)
    return snip.captures[1] or ""
  end), t({ "}" }) },
  { condition = cond_math, show_condition = cond_math }
)
add(
  true,
  { trig = "([a-zA-Z])ddot", trigEngine = "ecma", wordTrig = false, priority = 1001 },
  { t({ "\\ddot{" }), f(function(_, snip)
    return snip.captures[1] or ""
  end), t({ "}" }) },
  { condition = cond_math, show_condition = cond_math }
)
add(
  true,
  { trig = "([a-zA-Z])tilde", trigEngine = "ecma", wordTrig = false },
  { t({ "\\tilde{" }), f(function(_, snip)
    return snip.captures[1] or ""
  end), t({ "}" }) },
  { condition = cond_math, show_condition = cond_math }
)
add(
  true,
  { trig = "([a-zA-Z])und", trigEngine = "ecma", wordTrig = false },
  { t({ "\\underline{" }), f(function(_, snip)
    return snip.captures[1] or ""
  end), t({ "}" }) },
  { condition = cond_math, show_condition = cond_math }
)
add(
  true,
  { trig = "([a-zA-Z])vec", trigEngine = "ecma", wordTrig = false },
  { t({ "\\vec{" }), f(function(_, snip)
    return snip.captures[1] or ""
  end), t({ "}" }) },
  { condition = cond_math, show_condition = cond_math }
)
add(
  true,
  { trig = "([a-zA-Z]),\\.", trigEngine = "ecma", wordTrig = false },
  { t({ "\\mathbf{" }), f(function(_, snip)
    return snip.captures[1] or ""
  end), t({ "}" }) },
  { condition = cond_math, show_condition = cond_math }
)
add(
  true,
  { trig = "([a-zA-Z])\\.,", trigEngine = "ecma", wordTrig = false },
  { t({ "\\mathbf{" }), f(function(_, snip)
    return snip.captures[1] or ""
  end), t({ "}" }) },
  { condition = cond_math, show_condition = cond_math }
)
add(
  true,
  {
    trig = "\\\\(alpha|beta|gamma|Gamma|delta|Delta|epsilon|varepsilon|zeta|eta|theta|vartheta|Theta|iota|kappa|lambda|Lambda|mu|nu|xi|omicron|pi|rho|varrho|sigma|Sigma|tau|upsilon|Upsilon|phi|varphi|Phi|chi|psi|omega|Omega),\\.",
    trigEngine = "ecma",
    wordTrig = false,
  },
  { t({ "\\boldsymbol{\\" }), f(function(_, snip)
    return snip.captures[1] or ""
  end), t({ "}" }) },
  { condition = cond_math, show_condition = cond_math }
)
add(
  true,
  {
    trig = "\\\\(alpha|beta|gamma|Gamma|delta|Delta|epsilon|varepsilon|zeta|eta|theta|vartheta|Theta|iota|kappa|lambda|Lambda|mu|nu|xi|omicron|pi|rho|varrho|sigma|Sigma|tau|upsilon|Upsilon|phi|varphi|Phi|chi|psi|omega|Omega)\\.,",
    trigEngine = "ecma",
    wordTrig = false,
  },
  { t({ "\\boldsymbol{\\" }), f(function(_, snip)
    return snip.captures[1] or ""
  end), t({ "}" }) },
  { condition = cond_math, show_condition = cond_math }
)
add(
  true,
  { trig = "hat", wordTrig = false },
  { t({ "\\hat{" }), i(1), t({ "}" }), i(2) },
  { condition = cond_math, show_condition = cond_math }
)
add(
  true,
  { trig = "bar", wordTrig = false },
  { t({ "\\bar{" }), i(1), t({ "}" }), i(2) },
  { condition = cond_math, show_condition = cond_math }
)
add(
  true,
  { trig = "dot", wordTrig = false, priority = 999 },
  { t({ "\\dot{" }), i(1), t({ "}" }), i(2) },
  { condition = cond_math, show_condition = cond_math }
)
add(
  true,
  { trig = "ddot", wordTrig = false },
  { t({ "\\ddot{" }), i(1), t({ "}" }), i(2) },
  { condition = cond_math, show_condition = cond_math }
)
add(
  true,
  { trig = "cdot", wordTrig = false },
  { t({ "\\cdot" }) },
  { condition = cond_math, show_condition = cond_math }
)
add(
  true,
  { trig = "tilde", wordTrig = false },
  { t({ "\\tilde{" }), i(1), t({ "}" }), i(2) },
  { condition = cond_math, show_condition = cond_math }
)
add(
  true,
  { trig = "und", wordTrig = false },
  { t({ "\\underline{" }), i(1), t({ "}" }), i(2) },
  { condition = cond_math, show_condition = cond_math }
)
add(
  true,
  { trig = "vec", wordTrig = false },
  { t({ "\\vec{" }), i(1), t({ "}" }), i(2) },
  { condition = cond_math, show_condition = cond_math }
)
add(true, { trig = "([A-Za-z])_(\\d\\d)", trigEngine = "ecma", wordTrig = false }, {
  f(function(_, snip)
    return snip.captures[1] or ""
  end),
  t({ "_{" }),
  f(function(_, snip)
    return snip.captures[2] or ""
  end),
  t({ "}" }),
}, { condition = cond_math, show_condition = cond_math })
add(true, { trig = "\\\\hat{([A-Za-z])}(\\d)", trigEngine = "ecma", wordTrig = false }, {
  t({ "\\hat{" }),
  f(function(_, snip)
    return snip.captures[1] or ""
  end),
  t({ "}_{" }),
  f(function(_, snip)
    return snip.captures[2] or ""
  end),
  t({ "}" }),
}, { condition = cond_math, show_condition = cond_math })
add(true, { trig = "\\\\vec{([A-Za-z])}(\\d)", trigEngine = "ecma", wordTrig = false }, {
  t({ "\\vec{" }),
  f(function(_, snip)
    return snip.captures[1] or ""
  end),
  t({ "}_{" }),
  f(function(_, snip)
    return snip.captures[2] or ""
  end),
  t({ "}" }),
}, { condition = cond_math, show_condition = cond_math })
add(true, { trig = "\\\\mathbf{([A-Za-z])}(\\d)", trigEngine = "ecma", wordTrig = false }, {
  t({ "\\mathbf{" }),
  f(function(_, snip)
    return snip.captures[1] or ""
  end),
  t({ "}_{" }),
  f(function(_, snip)
    return snip.captures[2] or ""
  end),
  t({ "}" }),
}, { condition = cond_math, show_condition = cond_math })
add(true, { trig = "xnn", wordTrig = false }, { t({ "x_{n}" }) }, { condition = cond_math, show_condition = cond_math })
add(
  true,
  { trig = "\\xii", wordTrig = false, priority = 1001 },
  { t({ "x_{i}" }) },
  { condition = cond_math, show_condition = cond_math }
)
add(true, { trig = "xjj", wordTrig = false }, { t({ "x_{j}" }) }, { condition = cond_math, show_condition = cond_math })
add(
  true,
  { trig = "xp1", wordTrig = false },
  { t({ "x_{n+1}" }) },
  { condition = cond_math, show_condition = cond_math }
)
add(true, { trig = "ynn", wordTrig = false }, { t({ "y_{n}" }) }, { condition = cond_math, show_condition = cond_math })
add(true, { trig = "yii", wordTrig = false }, { t({ "y_{i}" }) }, { condition = cond_math, show_condition = cond_math })
add(true, { trig = "yjj", wordTrig = false }, { t({ "y_{j}" }) }, { condition = cond_math, show_condition = cond_math })
add(
  true,
  { trig = "ooo", wordTrig = false },
  { t({ "\\infty" }) },
  { condition = cond_math, show_condition = cond_math }
)
add(true, { trig = "sum", wordTrig = false }, { t({ "\\sum" }) }, { condition = cond_math, show_condition = cond_math })
add(
  true,
  { trig = "prod", wordTrig = false },
  { t({ "\\prod" }) },
  { condition = cond_math, show_condition = cond_math }
)
add(
  false,
  { trig = "\\sum", wordTrig = false },
  { t({ "\\sum_{" }), i(1, "i"), t({ "=" }), i(2, "1"), t({ "}^{" }), i(3, "N"), t({ "} " }), i(4) },
  { condition = cond_math, show_condition = cond_math }
)
add(
  false,
  { trig = "\\prod", wordTrig = false },
  { t({ "\\prod_{" }), i(1, "i"), t({ "=" }), i(2, "1"), t({ "}^{" }), i(3, "N"), t({ "} " }), i(4) },
  { condition = cond_math, show_condition = cond_math }
)
add(
  true,
  { trig = "lim", wordTrig = false },
  { t({ "\\lim_{ " }), i(1, "n"), t({ " \\to " }), i(2, "\\infty"), t({ " } " }), i(3) },
  { condition = cond_math, show_condition = cond_math }
)
add(true, { trig = "+-", wordTrig = false }, { t({ "\\pm" }) }, { condition = cond_math, show_condition = cond_math })
add(true, { trig = "-+", wordTrig = false }, { t({ "\\mp" }) }, { condition = cond_math, show_condition = cond_math })
add(
  true,
  { trig = "...", wordTrig = false },
  { t({ "\\dots" }) },
  { condition = cond_math, show_condition = cond_math }
)
add(
  true,
  { trig = "nabl", wordTrig = false },
  { t({ "\\nabla" }) },
  { condition = cond_math, show_condition = cond_math }
)
add(
  true,
  { trig = "del", wordTrig = false },
  { t({ "\\delta" }) },
  { condition = cond_math, show_condition = cond_math }
)
add(
  true,
  { trig = "xx", wordTrig = false },
  { t({ "\\times" }) },
  { condition = cond_math, show_condition = cond_math }
)
add(true, { trig = "**", wordTrig = false }, { t({ "\\cdot" }) }, { condition = cond_math, show_condition = cond_math })
add(
  true,
  { trig = "para", wordTrig = false },
  { t({ "\\parallel" }) },
  { condition = cond_math, show_condition = cond_math }
)
add(
  true,
  { trig = "===", wordTrig = false },
  { t({ "\\equiv" }) },
  { condition = cond_math, show_condition = cond_math }
)
add(true, { trig = "!=", wordTrig = false }, { t({ "\\neq" }) }, { condition = cond_math, show_condition = cond_math })
add(true, { trig = ">=", wordTrig = false }, { t({ "\\geq" }) }, { condition = cond_math, show_condition = cond_math })
add(true, { trig = "<=", wordTrig = false }, { t({ "\\leq" }) }, { condition = cond_math, show_condition = cond_math })
add(true, { trig = ">>", wordTrig = false }, { t({ "\\gg" }) }, { condition = cond_math, show_condition = cond_math })
add(true, { trig = "<<", wordTrig = false }, { t({ "\\ll" }) }, { condition = cond_math, show_condition = cond_math })
add(
  true,
  { trig = "simm", wordTrig = false },
  { t({ "\\sim" }) },
  { condition = cond_math, show_condition = cond_math }
)
add(
  true,
  { trig = "sim=", wordTrig = false },
  { t({ "\\simeq" }) },
  { condition = cond_math, show_condition = cond_math }
)
add(
  true,
  { trig = "prop", wordTrig = false },
  { t({ "\\propto" }) },
  { condition = cond_math, show_condition = cond_math }
)
add(true, { trig = "top", wordTrig = false }, { t({ "\\top" }) }, { condition = cond_math, show_condition = cond_math })
add(
  true,
  { trig = "<->", wordTrig = false },
  { t({ "\\leftrightarrow " }) },
  { condition = cond_math, show_condition = cond_math }
)
add(true, { trig = "->", wordTrig = false }, { t({ "\\to" }) }, { condition = cond_math, show_condition = cond_math })
add(
  true,
  { trig = "larr", wordTrig = false },
  { t({ "\\leftarrow" }) },
  { condition = cond_math, show_condition = cond_math }
)
add(
  true,
  { trig = "rarr", wordTrig = false },
  { t({ "\\rightarrow" }) },
  { condition = cond_math, show_condition = cond_math }
)
add(
  true,
  { trig = "!>", wordTrig = false },
  { t({ "\\mapsto" }) },
  { condition = cond_math, show_condition = cond_math }
)
add(
  true,
  { trig = "=>", wordTrig = false },
  { t({ "\\implies" }) },
  { condition = cond_math, show_condition = cond_math }
)
add(
  true,
  { trig = "=<", wordTrig = false },
  { t({ "\\impliedby" }) },
  { condition = cond_math, show_condition = cond_math }
)
add(true, { trig = "and", wordTrig = false }, { t({ "\\cap" }) }, { condition = cond_math, show_condition = cond_math })
add(true, { trig = "orr", wordTrig = false }, { t({ "\\cup" }) }, { condition = cond_math, show_condition = cond_math })
add(true, { trig = "inn", wordTrig = false }, { t({ "\\in" }) }, { condition = cond_math, show_condition = cond_math })
add(
  true,
  { trig = "notin", wordTrig = false },
  { t({ "\\not\\in" }) },
  { condition = cond_math, show_condition = cond_math }
)
add(
  true,
  { trig = "\\\\\\", wordTrig = false },
  { t({ "\\setminus" }) },
  { condition = cond_math, show_condition = cond_math }
)
add(
  true,
  { trig = "sub=", wordTrig = false },
  { t({ "\\subseteq" }) },
  { condition = cond_math, show_condition = cond_math }
)
add(
  true,
  { trig = "sup=", wordTrig = false },
  { t({ "\\supseteq" }) },
  { condition = cond_math, show_condition = cond_math }
)
add(
  true,
  { trig = "eset", wordTrig = false },
  { t({ "\\emptyset" }) },
  { condition = cond_math, show_condition = cond_math }
)
add(
  true,
  { trig = "set", wordTrig = false },
  { t({ "\\{ " }), i(1), t({ " \\}" }), i(2) },
  { condition = cond_math, show_condition = cond_math }
)
add(
  true,
  { trig = "e\\xi sts", wordTrig = false, priority = 1001 },
  { t({ "\\exists" }) },
  { condition = cond_math, show_condition = cond_math }
)
add(
  true,
  { trig = "LL", wordTrig = false },
  { t({ "\\mathcal{L}" }) },
  { condition = cond_math, show_condition = cond_math }
)
add(
  true,
  { trig = "HH", wordTrig = false },
  { t({ "\\mathcal{H}" }) },
  { condition = cond_math, show_condition = cond_math }
)
add(
  true,
  { trig = "CC", wordTrig = false },
  { t({ "\\mathbb{C}" }) },
  { condition = cond_math, show_condition = cond_math }
)
add(
  true,
  { trig = "RR", wordTrig = false },
  { t({ "\\mathbb{R}" }) },
  { condition = cond_math, show_condition = cond_math }
)
add(
  true,
  { trig = "ZZ", wordTrig = false },
  { t({ "\\mathbb{Z}" }) },
  { condition = cond_math, show_condition = cond_math }
)
add(
  true,
  { trig = "NN", wordTrig = false },
  { t({ "\\mathbb{N}" }) },
  { condition = cond_math, show_condition = cond_math }
)
add(
  true,
  { trig = "PP", wordTrig = false },
  { t({ "\\mathbb{P}" }) },
  { condition = cond_math, show_condition = cond_math }
)
add(
  true,
  { trig = "EE", wordTrig = false },
  { t({ "\\mathbb{E}" }) },
  { condition = cond_math, show_condition = cond_math }
)
add(
  true,
  { trig = "check", wordTrig = false },
  { t({ "\\checkmark" }) },
  { condition = cond_math, show_condition = cond_math }
)
add(
  true,
  { trig = "hl", wordTrig = false },
  { t({ "\\hline" }) },
  { condition = cond_math, show_condition = cond_math }
)
add(
  true,
  { trig = "given", wordTrig = false },
  { t({ "\\mid" }) },
  { condition = cond_math, show_condition = cond_math }
)
add(true, {
  trig = "([^\\\\])(alpha|beta|gamma|Gamma|delta|Delta|epsilon|varepsilon|zeta|eta|theta|vartheta|Theta|iota|kappa|lambda|Lambda|mu|nu|xi|omicron|pi|rho|varrho|sigma|Sigma|tau|upsilon|Upsilon|phi|varphi|Phi|chi|psi|omega|Omega)",
  trigEngine = "ecma",
  wordTrig = false,
  desc = "Add backslash before Greek letters",
}, {
  f(function(_, snip)
    return snip.captures[1] or ""
  end),
  t({ "\\" }),
  f(function(_, snip)
    return snip.captures[2] or ""
  end),
}, { condition = cond_math, show_condition = cond_math })
add(true, {
  trig = "([^\\\\])(parallel|perp|partial|nabla|hbar|ell|infty|oplus|ominus|otimes|oslash|square|star|dagger|vee|wedge|subseteq|subset|supseteq|supset|emptyset|exists|nexists|forall|implies|impliedby|iff|setminus|neg|lor|land|bigcup|bigcap|cdot|times|simeq|approx)",
  trigEngine = "ecma",
  wordTrig = false,
  desc = "Add backslash before symbols",
}, {
  f(function(_, snip)
    return snip.captures[1] or ""
  end),
  t({ "\\" }),
  f(function(_, snip)
    return snip.captures[2] or ""
  end),
}, { condition = cond_math, show_condition = cond_math })
add(true, {
  trig = "\\\\(alpha|beta|gamma|Gamma|delta|Delta|epsilon|varepsilon|zeta|eta|theta|vartheta|Theta|iota|kappa|lambda|Lambda|mu|nu|xi|omicron|pi|rho|varrho|sigma|Sigma|tau|upsilon|Upsilon|phi|varphi|Phi|chi|psi|omega|Omega|parallel|perp|partial|nabla|hbar|ell|infty|oplus|ominus|otimes|oslash|square|star|dagger|vee|wedge|subseteq|subset|supseteq|supset|emptyset|exists|nexists|forall|implies|impliedby|iff|setminus|neg|lor|land|bigcup|bigcap|cdot|bmod|times|simeq|approx|leq|geq|neq|gg|ll|equiv|sim|propto|rightarrow|leftarrow|Rightarrow|Leftarrow|leftrightarrow|to|mapsto|cap|cup|in|sum|prod|exp|ln|log|det|dots|vdots|ddots|pm|mp|int|iint|iiint|oint)([A-Za-z])",
  trigEngine = "ecma",
  wordTrig = false,
}, {
  t({ "\\" }),
  f(function(_, snip)
    return snip.captures[1] or ""
  end),
  t({ " " }),
  f(function(_, snip)
    return snip.captures[2] or ""
  end),
}, { condition = cond_math, show_condition = cond_math })
add(
  true,
  {
    trig = "\\\\(alpha|beta|gamma|Gamma|delta|Delta|epsilon|varepsilon|zeta|eta|theta|vartheta|Theta|iota|kappa|lambda|Lambda|mu|nu|xi|omicron|pi|rho|varrho|sigma|Sigma|tau|upsilon|Upsilon|phi|varphi|Phi|chi|psi|omega|Omega|parallel|perp|partial|nabla|hbar|ell|infty|oplus|ominus|otimes|oslash|square|star|dagger|vee|wedge|subseteq|subset|supseteq|supset|emptyset|exists|nexists|forall|implies|impliedby|iff|setminus|neg|lor|land|bigcup|bigcap|cdot|times|simeq|approx) sr",
    trigEngine = "ecma",
    wordTrig = false,
  },
  { t({ "\\" }), f(function(_, snip)
    return snip.captures[1] or ""
  end), t({ "^{2}" }) },
  { condition = cond_math, show_condition = cond_math }
)
add(
  true,
  {
    trig = "\\\\(alpha|beta|gamma|Gamma|delta|Delta|epsilon|varepsilon|zeta|eta|theta|vartheta|Theta|iota|kappa|lambda|Lambda|mu|nu|xi|omicron|pi|rho|varrho|sigma|Sigma|tau|upsilon|Upsilon|phi|varphi|Phi|chi|psi|omega|Omega|parallel|perp|partial|nabla|hbar|ell|infty|oplus|ominus|otimes|oslash|square|star|dagger|vee|wedge|subseteq|subset|supseteq|supset|emptyset|exists|nexists|forall|implies|impliedby|iff|setminus|neg|lor|land|bigcup|bigcap|cdot|times|simeq|approx) cb",
    trigEngine = "ecma",
    wordTrig = false,
  },
  { t({ "\\" }), f(function(_, snip)
    return snip.captures[1] or ""
  end), t({ "^{3}" }) },
  { condition = cond_math, show_condition = cond_math }
)
add(
  true,
  {
    trig = "\\\\(alpha|beta|gamma|Gamma|delta|Delta|epsilon|varepsilon|zeta|eta|theta|vartheta|Theta|iota|kappa|lambda|Lambda|mu|nu|xi|omicron|pi|rho|varrho|sigma|Sigma|tau|upsilon|Upsilon|phi|varphi|Phi|chi|psi|omega|Omega|parallel|perp|partial|nabla|hbar|ell|infty|oplus|ominus|otimes|oslash|square|star|dagger|vee|wedge|subseteq|subset|supseteq|supset|emptyset|exists|nexists|forall|implies|impliedby|iff|setminus|neg|lor|land|bigcup|bigcap|cdot|times|simeq|approx) rd",
    trigEngine = "ecma",
    wordTrig = false,
  },
  { t({ "\\" }), f(function(_, snip)
    return snip.captures[1] or ""
  end), t({ "^{" }), i(1), t({ "}" }), i(2) },
  { condition = cond_math, show_condition = cond_math }
)
add(
  true,
  {
    trig = "\\\\(alpha|beta|gamma|Gamma|delta|Delta|epsilon|varepsilon|zeta|eta|theta|vartheta|Theta|iota|kappa|lambda|Lambda|mu|nu|xi|omicron|pi|rho|varrho|sigma|Sigma|tau|upsilon|Upsilon|phi|varphi|Phi|chi|psi|omega|Omega|parallel|perp|partial|nabla|hbar|ell|infty|oplus|ominus|otimes|oslash|square|star|dagger|vee|wedge|subseteq|subset|supseteq|supset|emptyset|exists|nexists|forall|implies|impliedby|iff|setminus|neg|lor|land|bigcup|bigcap|cdot|times|simeq|approx) hat",
    trigEngine = "ecma",
    wordTrig = false,
  },
  { t({ "\\hat{\\" }), f(function(_, snip)
    return snip.captures[1] or ""
  end), t({ "}" }) },
  { condition = cond_math, show_condition = cond_math }
)
add(
  true,
  {
    trig = "\\\\(alpha|beta|gamma|Gamma|delta|Delta|epsilon|varepsilon|zeta|eta|theta|vartheta|Theta|iota|kappa|lambda|Lambda|mu|nu|xi|omicron|pi|rho|varrho|sigma|Sigma|tau|upsilon|Upsilon|phi|varphi|Phi|chi|psi|omega|Omega|parallel|perp|partial|nabla|hbar|ell|infty|oplus|ominus|otimes|oslash|square|star|dagger|vee|wedge|subseteq|subset|supseteq|supset|emptyset|exists|nexists|forall|implies|impliedby|iff|setminus|neg|lor|land|bigcup|bigcap|cdot|times|simeq|approx) dot",
    trigEngine = "ecma",
    wordTrig = false,
  },
  { t({ "\\dot{\\" }), f(function(_, snip)
    return snip.captures[1] or ""
  end), t({ "}" }) },
  { condition = cond_math, show_condition = cond_math }
)
add(
  true,
  {
    trig = "\\\\(alpha|beta|gamma|Gamma|delta|Delta|epsilon|varepsilon|zeta|eta|theta|vartheta|Theta|iota|kappa|lambda|Lambda|mu|nu|xi|omicron|pi|rho|varrho|sigma|Sigma|tau|upsilon|Upsilon|phi|varphi|Phi|chi|psi|omega|Omega|parallel|perp|partial|nabla|hbar|ell|infty|oplus|ominus|otimes|oslash|square|star|dagger|vee|wedge|subseteq|subset|supseteq|supset|emptyset|exists|nexists|forall|implies|impliedby|iff|setminus|neg|lor|land|bigcup|bigcap|cdot|times|simeq|approx) bar",
    trigEngine = "ecma",
    wordTrig = false,
  },
  { t({ "\\bar{\\" }), f(function(_, snip)
    return snip.captures[1] or ""
  end), t({ "}" }) },
  { condition = cond_math, show_condition = cond_math }
)
add(
  true,
  {
    trig = "\\\\(alpha|beta|gamma|Gamma|delta|Delta|epsilon|varepsilon|zeta|eta|theta|vartheta|Theta|iota|kappa|lambda|Lambda|mu|nu|xi|omicron|pi|rho|varrho|sigma|Sigma|tau|upsilon|Upsilon|phi|varphi|Phi|chi|psi|omega|Omega|parallel|perp|partial|nabla|hbar|ell|infty|oplus|ominus|otimes|oslash|square|star|dagger|vee|wedge|subseteq|subset|supseteq|supset|emptyset|exists|nexists|forall|implies|impliedby|iff|setminus|neg|lor|land|bigcup|bigcap|cdot|times|simeq|approx) vec",
    trigEngine = "ecma",
    wordTrig = false,
  },
  { t({ "\\vec{\\" }), f(function(_, snip)
    return snip.captures[1] or ""
  end), t({ "}" }) },
  { condition = cond_math, show_condition = cond_math }
)
add(
  true,
  {
    trig = "\\\\(alpha|beta|gamma|Gamma|delta|Delta|epsilon|varepsilon|zeta|eta|theta|vartheta|Theta|iota|kappa|lambda|Lambda|mu|nu|xi|omicron|pi|rho|varrho|sigma|Sigma|tau|upsilon|Upsilon|phi|varphi|Phi|chi|psi|omega|Omega|parallel|perp|partial|nabla|hbar|ell|infty|oplus|ominus|otimes|oslash|square|star|dagger|vee|wedge|subseteq|subset|supseteq|supset|emptyset|exists|nexists|forall|implies|impliedby|iff|setminus|neg|lor|land|bigcup|bigcap|cdot|times|simeq|approx) tilde",
    trigEngine = "ecma",
    wordTrig = false,
  },
  { t({ "\\tilde{\\" }), f(function(_, snip)
    return snip.captures[1] or ""
  end), t({ "}" }) },
  { condition = cond_math, show_condition = cond_math }
)
add(
  true,
  {
    trig = "\\\\(alpha|beta|gamma|Gamma|delta|Delta|epsilon|varepsilon|zeta|eta|theta|vartheta|Theta|iota|kappa|lambda|Lambda|mu|nu|xi|omicron|pi|rho|varrho|sigma|Sigma|tau|upsilon|Upsilon|phi|varphi|Phi|chi|psi|omega|Omega|parallel|perp|partial|nabla|hbar|ell|infty|oplus|ominus|otimes|oslash|square|star|dagger|vee|wedge|subseteq|subset|supseteq|supset|emptyset|exists|nexists|forall|implies|impliedby|iff|setminus|neg|lor|land|bigcup|bigcap|cdot|times|simeq|approx) und",
    trigEngine = "ecma",
    wordTrig = false,
  },
  { t({ "\\underline{\\" }), f(function(_, snip)
    return snip.captures[1] or ""
  end), t({ "}" }) },
  { condition = cond_math, show_condition = cond_math }
)
add(
  false,
  { trig = "par", wordTrig = false },
  { t({ "\\frac{ \\partial " }), i(1, "y"), t({ " }{ \\partial " }), i(2, "x"), t({ " } " }), i(3) },
  { condition = cond_math, show_condition = cond_math }
)
add(false, { trig = "pa([A-Za-z])([A-Za-z])", trigEngine = "ecma", wordTrig = false }, {
  t({ "\\frac{ \\partial " }),
  f(function(_, snip)
    return snip.captures[1] or ""
  end),
  t({ " }{ \\partial " }),
  f(function(_, snip)
    return snip.captures[2] or ""
  end),
  t({ " } " }),
}, { condition = cond_math, show_condition = cond_math })
add(
  true,
  { trig = "ddt", wordTrig = false },
  { t({ "\\frac{d}{dt} " }) },
  { condition = cond_math, show_condition = cond_math }
)
add(
  true,
  { trig = "([^\\\\])int", trigEngine = "ecma", wordTrig = false, priority = 999 },
  { f(function(_, snip)
    return snip.captures[1] or ""
  end), t({ "\\int" }) },
  { condition = cond_math, show_condition = cond_math }
)
add(
  false,
  { trig = "\\int", wordTrig = false },
  { t({ "\\int " }), i(1), t({ " \\, d" }), i(2, "x"), t({ " " }), i(3) },
  { condition = cond_math, show_condition = cond_math }
)
add(true, { trig = "dint", wordTrig = false }, {
  t({ "\\int_{" }),
  i(1, "0"),
  t({ "}^{" }),
  i(2, "1"),
  t({ "} " }),
  i(3),
  t({ " \\, d" }),
  i(4, "x"),
  t({ " " }),
  i(5),
}, { condition = cond_math, show_condition = cond_math })
add(
  true,
  { trig = "oint", wordTrig = false },
  { t({ "\\oint" }) },
  { condition = cond_math, show_condition = cond_math }
)
add(
  true,
  { trig = "iint", wordTrig = false },
  { t({ "\\iint" }) },
  { condition = cond_math, show_condition = cond_math }
)
add(
  true,
  { trig = "iiint", wordTrig = false },
  { t({ "\\iiint" }) },
  { condition = cond_math, show_condition = cond_math }
)
add(
  true,
  { trig = "oinf", wordTrig = false },
  { t({ "\\int_{0}^{\\infty} " }), i(1), t({ " \\, d" }), i(2, "x"), t({ " " }), i(3) },
  { condition = cond_math, show_condition = cond_math }
)
add(
  true,
  { trig = "infi", wordTrig = false },
  { t({ "\\int_{-\\infty}^{\\infty} " }), i(1), t({ " \\, d" }), i(2, "x"), t({ " " }), i(3) },
  { condition = cond_math, show_condition = cond_math }
)
add(true, {
  trig = "([^\\\\])(arcsin|sin|arccos|cos|arctan|tan|csc|sec|cot)",
  trigEngine = "ecma",
  wordTrig = false,
  desc = "Add backslash before trig funcs",
}, {
  f(function(_, snip)
    return snip.captures[1] or ""
  end),
  t({ "\\" }),
  f(function(_, snip)
    return snip.captures[2] or ""
  end),
}, { condition = cond_math, show_condition = cond_math })
add(true, {
  trig = "\\\\(arcsin|sin|arccos|cos|arctan|tan|csc|sec|cot)([A-Za-gi-z])",
  trigEngine = "ecma",
  wordTrig = false,
  desc = "Add space after trig funcs. Skips letter h to allow sinh, cosh, etc.",
}, {
  t({ "\\" }),
  f(function(_, snip)
    return snip.captures[1] or ""
  end),
  t({ " " }),
  f(function(_, snip)
    return snip.captures[2] or ""
  end),
}, { condition = cond_math, show_condition = cond_math })
add(true, {
  trig = "\\\\(sinh|cosh|tanh|coth)([A-Za-z])",
  trigEngine = "ecma",
  wordTrig = false,
  desc = "Add space after hyperbolic trig funcs",
}, {
  t({ "\\" }),
  f(function(_, snip)
    return snip.captures[1] or ""
  end),
  t({ " " }),
  f(function(_, snip)
    return snip.captures[2] or ""
  end),
}, { condition = cond_math, show_condition = cond_math })
add(
  true,
  { trig = "kbt", wordTrig = false },
  { t({ "k_{B}T" }) },
  { condition = cond_math, show_condition = cond_math }
)
add(
  true,
  { trig = "msun", wordTrig = false },
  { t({ "M_{\\odot}" }) },
  { condition = cond_math, show_condition = cond_math }
)
add(
  true,
  { trig = "dag", wordTrig = false },
  { t({ "^{\\dagger}" }) },
  { condition = cond_math, show_condition = cond_math }
)
add(
  true,
  { trig = "o+", wordTrig = false },
  { t({ "\\oplus " }) },
  { condition = cond_math, show_condition = cond_math }
)
add(
  true,
  { trig = "ox", wordTrig = false },
  { t({ "\\otimes " }) },
  { condition = cond_math, show_condition = cond_math }
)
add(
  true,
  { trig = "bra", wordTrig = false },
  { t({ "\\bra{" }), i(1), t({ "} " }), i(2) },
  { condition = cond_math, show_condition = cond_math }
)
add(
  true,
  { trig = "ket", wordTrig = false },
  { t({ "\\ket{" }), i(1), t({ "} " }), i(2) },
  { condition = cond_math, show_condition = cond_math }
)
add(
  true,
  { trig = "brk", wordTrig = false },
  { t({ "\\braket{ " }), i(1), t({ " | " }), i(2), t({ " } " }), i(3) },
  { condition = cond_math, show_condition = cond_math }
)
add(
  true,
  { trig = "outer", wordTrig = false },
  { t({ "\\ket{" }), i(1, "\\psi"), t({ "} \\bra{" }), rep(1), t({ "} " }), i(2) },
  { condition = cond_math, show_condition = cond_math }
)
add(
  true,
  { trig = "pu", wordTrig = false },
  { t({ "\\pu{ " }), i(1), t({ " }" }) },
  { condition = cond_math, show_condition = cond_math }
)
add(
  true,
  { trig = "cee", wordTrig = false },
  { t({ "\\ce{ " }), i(1), t({ " }" }) },
  { condition = cond_math, show_condition = cond_math }
)
add(
  true,
  { trig = "he4", wordTrig = false },
  { t({ "{}^{4}_{2}He " }) },
  { condition = cond_math, show_condition = cond_math }
)
add(
  true,
  { trig = "he3", wordTrig = false },
  { t({ "{}^{3}_{2}He " }) },
  { condition = cond_math, show_condition = cond_math }
)
add(
  true,
  { trig = "iso", wordTrig = false },
  { t({ "{}^{" }), i(1, "4"), t({ "}_{" }), i(2, "2"), t({ "}" }), i(3, "He") },
  { condition = cond_math, show_condition = cond_math }
)
add(
  true,
  { trig = "pmat", wordTrig = false },
  { t({ "\\begin{pmatrix}", "" }), i(1), t({ "", "\\end{pmatrix}" }) },
  { condition = cond_block, show_condition = cond_block }
)
add(
  true,
  { trig = "bmat", wordTrig = false },
  { t({ "\\begin{bmatrix}", "" }), i(1), t({ "", "\\end{bmatrix}" }) },
  { condition = cond_block, show_condition = cond_block }
)
add(
  true,
  { trig = "Bmat", wordTrig = false },
  { t({ "\\begin{Bmatrix}", "" }), i(1), t({ "", "\\end{Bmatrix}" }) },
  { condition = cond_block, show_condition = cond_block }
)
add(
  true,
  { trig = "vmat", wordTrig = false },
  { t({ "\\begin{vmatrix}", "" }), i(1), t({ "", "\\end{vmatrix}" }) },
  { condition = cond_block, show_condition = cond_block }
)
add(
  true,
  { trig = "Vmat", wordTrig = false },
  { t({ "\\begin{Vmatrix}", "" }), i(1), t({ "", "\\end{Vmatrix}" }) },
  { condition = cond_block, show_condition = cond_block }
)
add(
  true,
  { trig = "matrix", wordTrig = false },
  { t({ "\\begin{matrix}", "" }), i(1), t({ "", "\\end{matrix}" }) },
  { condition = cond_block, show_condition = cond_block }
)
add(
  true,
  { trig = "pmat", wordTrig = false },
  { t({ "\\begin{pmatrix}" }), i(1), t({ "\\end{pmatrix}" }) },
  { condition = cond_inline, show_condition = cond_inline }
)
add(
  true,
  { trig = "bmat", wordTrig = false },
  { t({ "\\begin{bmatrix}" }), i(1), t({ "\\end{bmatrix}" }) },
  { condition = cond_inline, show_condition = cond_inline }
)
add(
  true,
  { trig = "Bmat", wordTrig = false },
  { t({ "\\begin{Bmatrix}" }), i(1), t({ "\\end{Bmatrix}" }) },
  { condition = cond_inline, show_condition = cond_inline }
)
add(
  true,
  { trig = "vmat", wordTrig = false },
  { t({ "\\begin{vmatrix}" }), i(1), t({ "\\end{vmatrix}" }) },
  { condition = cond_inline, show_condition = cond_inline }
)
add(
  true,
  { trig = "Vmat", wordTrig = false },
  { t({ "\\begin{Vmatrix}" }), i(1), t({ "\\end{Vmatrix}" }) },
  { condition = cond_inline, show_condition = cond_inline }
)
add(
  true,
  { trig = "matrix", wordTrig = false },
  { t({ "\\begin{matrix}" }), i(1), t({ "\\end{matrix}" }) },
  { condition = cond_inline, show_condition = cond_inline }
)
add(
  true,
  { trig = "cases", wordTrig = false },
  { t({ "\\begin{cases}", "" }), i(1), t({ "", "\\end{cases}" }) },
  { condition = cond_math, show_condition = cond_math }
)
add(
  true,
  { trig = "align", wordTrig = false },
  { t({ "\\begin{aligned}", "" }), i(1), t({ "", "\\end{aligned}" }) },
  { condition = cond_math, show_condition = cond_math }
)
add(
  true,
  { trig = "array", wordTrig = false },
  { t({ "\\begin{array}", "" }), i(1), t({ "", "\\end{array}" }) },
  { condition = cond_math, show_condition = cond_math }
)
add(
  true,
  { trig = "avg", wordTrig = false },
  { t({ "\\langle " }), i(1), t({ " \\rangle " }), i(2) },
  { condition = cond_math, show_condition = cond_math }
)
add(
  true,
  { trig = "norm", wordTrig = false, priority = 1001 },
  { t({ "\\lvert " }), i(1), t({ " \\rvert " }), i(2) },
  { condition = cond_math, show_condition = cond_math }
)
add(
  true,
  { trig = "Norm", wordTrig = false, priority = 1001 },
  { t({ "\\lVert " }), i(1), t({ " \\rVert " }), i(2) },
  { condition = cond_math, show_condition = cond_math }
)
add(
  true,
  { trig = "ceil", wordTrig = false },
  { t({ "\\lceil " }), i(1), t({ " \\rceil " }), i(2) },
  { condition = cond_math, show_condition = cond_math }
)
add(
  true,
  { trig = "floor", wordTrig = false },
  { t({ "\\lfloor " }), i(1), t({ " \\rfloor " }), i(2) },
  { condition = cond_math, show_condition = cond_math }
)
add(
  true,
  { trig = "(", wordTrig = false },
  { t({ "(" }), i(1), t({ ")" }), i(2) },
  { condition = cond_math, show_condition = cond_math }
)
add(
  true,
  { trig = "{", wordTrig = false },
  { t({ "{" }), i(1), t({ "}" }), i(2) },
  { condition = cond_math, show_condition = cond_math }
)
add(
  true,
  { trig = "[", wordTrig = false },
  { t({ "[" }), i(1), t({ "]" }), i(2) },
  { condition = cond_math, show_condition = cond_math }
)
add(
  true,
  { trig = "lr(", wordTrig = false, priority = 1001 },
  { t({ "\\left( " }), i(1), t({ " \\right) " }), i(2) },
  { condition = cond_math, show_condition = cond_math }
)
add(
  true,
  { trig = "lr{", wordTrig = false, priority = 1001 },
  { t({ "\\left\\{ " }), i(1), t({ " \\right\\} " }), i(2) },
  { condition = cond_math, show_condition = cond_math }
)
add(
  true,
  { trig = "lr[", wordTrig = false, priority = 1001 },
  { t({ "\\left[ " }), i(1), t({ " \\right] " }), i(2) },
  { condition = cond_math, show_condition = cond_math }
)
add(
  true,
  { trig = "lr|", wordTrig = false, priority = 1001 },
  { t({ "\\left| " }), i(1), t({ " \\right| " }), i(2) },
  { condition = cond_math, show_condition = cond_math }
)
add(
  true,
  { trig = "lra", wordTrig = false },
  { t({ "\\left< " }), i(1), t({ " \\right> " }), i(2) },
  { condition = cond_math, show_condition = cond_math }
)
add(true, { trig = "tayl", wordTrig = false, desc = "Taylor expansion" }, {
  i(1, "f"),
  t({ "(" }),
  i(2, "x"),
  t({ " + " }),
  i(3, "h"),
  t({ ") = " }),
  rep(1),
  t({ "(" }),
  rep(2),
  t({ ") + " }),
  rep(1),
  t({ "'(" }),
  rep(2),
  t({ ")" }),
  rep(3),
  t({ " + " }),
  rep(1),
  t({ "''(" }),
  rep(2),
  t({ ") \\frac{" }),
  rep(3),
  t({ "^{2}}{2!} + \\dots" }),
  i(4),
}, { condition = cond_math, show_condition = cond_math })
add(true, "too", { t("\\to") }, { condition = cond_math, show_condition = cond_math })
add(true, "vdash", { t("\\vdash") }, { condition = cond_math, show_condition = cond_math })
add(
  true,
  "dfrac",
  { t("\\dfrac{"), i(1), t("}{"), i(2), t("}"), i(3) },
  { condition = cond_math, show_condition = cond_math }
)

return snippets, autosnippets

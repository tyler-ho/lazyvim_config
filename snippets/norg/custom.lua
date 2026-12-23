-- ~/.config/nvim/snippets/norg/custom.lua
-- Hand-written Norg snippets. Not touched by the converter.
local ls = require("luasnip")
local s, t, i, f = ls.snippet, ls.text_node, ls.insert_node, ls.function_node
local d, sn = ls.dynamic_node, ls.snippet_node
local rep = require("luasnip.extras").rep
local nm = require("util.norg_math")

local PRIO = 1100 -- beats the converted snippets (1000) and auto-subscript (999)
local snippets, autosnippets = {}, {}

local function add(auto, trig, nodes, cond, show)
  if type(trig) == "string" then
    trig = { trig = trig }
  end
  if trig.wordTrig == nil then
    trig.wordTrig = false
  end
  trig.priority = trig.priority or PRIO
  table.insert(auto and autosnippets or snippets, s(trig, nodes, { condition = cond, show_condition = show }))
end

-- Conditions -----------------------------------------------------------------
local function M_(ltc)
  return nm.cond_math(ltc)
end
local function MW(ltc, trig)
  return nm.cond_math(ltc) and nm.word_start(ltc, trig)
end
local function NOT_OPENER(ltc, trig) -- keep "$|-" / "$|=" from eating the $| opener
  return nm.cond_math(ltc) and ltc:sub(-#trig - 1, -#trig - 1) ~= "$"
end
local function T_LINE(ltc, trig)
  return nm.cond_text(ltc) and nm.line_start(ltc, trig)
end
local function T_WORD(ltc, trig)
  return nm.cond_text(ltc) and nm.word_start(ltc, trig)
end
local function T_(ltc)
  return nm.cond_text(ltc)
end

local function cap(n)
  return function(_, snip)
    return snip.captures[n] or ""
  end
end

-- 1. Structure blocks (outside math, line start, auto) -------------------------
-- $$ Kind (Name)      <- parens appear only if a name is typed (on jump)
-- body
-- $$
local function paren(open)
  return f(function(args)
    if (args[1][1] or "") == "" then
      return ""
    end
    return open and " (" or ")"
  end, { 1 })
end

local STRUCT = {
  { "def;", "Definition" },
  { "thm;", "Theorem" },
  { "lem;", "Lemma" },
  { "prop;", "Proposition" },
  { "cor;", "Corollary" },
  { "pf;", "Proof", qed = true },
  { "ex;", "Example" },
  { "rem;", "Remark" },
}
for _, e in ipairs(STRUCT) do
  local nodes = { t("$$ " .. e[2]), paren(true), i(1), paren(false), t({ "", "" }), i(2) }
  if e.qed then
    table.insert(nodes, t({ "", "∎" }))
  end
  table.insert(nodes, t({ "", "$$", "", "" })) -- blank line: keeps the next block ungrouped
  table.insert(nodes, i(0))
  add(true, e[1], nodes, T_LINE, T_)
end

-- Link to a theorem/definition by its title: {$ Theorem (Cauchy)}
add(true, "ref;", { t("{$ "), i(1), t("}"), i(0) }, T_WORD, T_)

-- 2. Quantum computing (amsmath only) ------------------------------------------
add(true, { trig = "kk([01+-])", trigEngine = "ecma" }, { t("\\lvert "), f(cap(1)), t(" \\rangle") }, M_, M_)
add(true, { trig = "bb([01+-])", trigEngine = "ecma" }, { t("\\langle "), f(cap(1)), t(" \\rvert") }, M_, M_)
add(true, "mel", { t("\\langle "), i(1), t(" \\rvert "), i(2), t(" \\lvert "), i(3), t(" \\rangle "), i(4) }, MW, M_)
add(true, "otn", { t("^{\\otimes "), i(1, "n"), t("}"), i(2) }, M_, M_)

-- 3. Programming languages / type theory ----------------------------------------
add(true, "|-", { t("\\vdash ") }, NOT_OPENER, M_)
add(true, "|=", { t("\\models ") }, NOT_OPENER, M_)
add(true, "jdg", { t("\\Gamma \\vdash "), i(1, "e"), t(" : "), i(2, "\\tau"), i(3) }, MW, M_)
add(true, "lam.", { t("\\lambda "), i(1, "x"), t(".\\, "), i(2) }, MW, M_)
add(true, "sem", { t("[\\![ "), i(1), t(" ]\\!]"), i(2) }, MW, M_)
add(true, "sf", { t("\\mathsf{"), i(1), t("}"), i(2) }, MW, M_)
add(true, "~>", { t("\\leadsto ") }, M_, M_)
add(true, "\\to*", { t("\\to^{*} ") }, M_, M_)
-- ruleN: inference rule with N premises (rule0 = axiom). Use inside @math.
add(true, { trig = "rule([0-4])", trigEngine = "ecma" }, {
  d(1, function(_, parent)
    local n = tonumber((parent.snippet or parent).captures[1])
    local nodes = { t("\\dfrac{ ") }
    for k = 1, n do
      if k > 1 then
        table.insert(nodes, t(" \\quad "))
      end
      table.insert(nodes, i(k, "P_{" .. k .. "}"))
    end
    table.insert(nodes, t(" }{ "))
    table.insert(nodes, i(n + 1, "\\Gamma \\vdash e : \\tau"))
    table.insert(nodes, t(" } \\; \\textsc{"))
    table.insert(nodes, i(n + 2, "Name"))
    table.insert(nodes, t("}"))
    return sn(nil, nodes)
  end),
}, MW, M_)

-- 4. Complex analysis ----------------------------------------------------------
add(true, "res", { t("\\operatorname*{Res}_{z = "), i(1, "z_0"), t("} "), i(2) }, MW, M_)
add(true, "Arg", { t("\\operatorname{Arg}") }, MW, M_)
add(true, "Log", { t("\\operatorname{Log}") }, MW, M_)
add(true, "cint", { t("\\oint_{"), i(1, "\\gamma"), t("} "), i(2), t(" \\, d"), i(3, "z"), t(" "), i(4) }, MW, M_)
add(true, "lsup", { t("\\limsup_{"), i(1, "n \\to \\infty"), t("} "), i(2) }, MW, M_)
add(true, "linf", { t("\\liminf_{"), i(1, "n \\to \\infty"), t("} "), i(2) }, MW, M_)
add(true, "pser", { t("\\sum_{n=0}^{\\infty} a_n (z - "), i(1, "z_0"), t(")^n"), i(2) }, MW, M_)
add(true, "cif", {
  t("f("),
  i(1, "a"),
  t(") = \\frac{1}{2\\pi i} \\oint_{"),
  i(2, "\\gamma"),
  t("} \\frac{f(z)}{z - "),
  rep(1),
  t("} \\, dz"),
  i(3),
}, MW, M_)

-- 5. Lattice cryptography ------------------------------------------------------
add(true, "QQ", { t("\\mathbb{Q}") }, M_, M_)
add(true, "FF", { t("\\mathbb{F}") }, M_, M_)
add(
  true,
  { trig = "\\\\mathbb\\{([ZF])\\}q", trigEngine = "ecma" }, -- ZZq -> \mathbb{Z}_q
  { t("\\mathbb{"), f(cap(1)), t("}_q") },
  M_,
  M_
)
add(true, "rnd", { t("\\lfloor "), i(1), t(" \\rceil "), i(2) }, MW, M_)
add(true, "pmod", { t("\\pmod{"), i(1, "q"), t("} "), i(2) }, MW, M_)
add(true, "bmod", { t("\\bmod") }, MW, M_)
add(true, { trig = "mod", priority = PRIO - 50 }, { t("\\bmod") }, MW, M_) -- below pmod/bmod
add(true, "samp", { t("\\xleftarrow{\\$} ") }, MW, M_)
add(true, "QFT", { t("\\mathrm{QFT}") }, M_, M_)
add(true, "qftq", { t("\\mathrm{QFT}_{q}") }, M_, M_)

return snippets, autosnippets

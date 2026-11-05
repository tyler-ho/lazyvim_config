-- ~/.config/nvim/lua/norg_math.lua
-- Shared context detection for Norg math snippets (used by custom.lua, and by
-- norg.lua once the converter's header requires this module).
local M = {}

-- Commands whose braced argument is text, not math: math snippets stay quiet inside.
local TEXT_CMDS = {
  text = true,
  textrm = true,
  textsf = true,
  texttt = true,
  textit = true,
  textbf = true,
  textsc = true,
  textup = true,
  emph = true,
  mbox = true,
  mathrm = true,
  mathsf = true,
  mathtt = true,
  mathit = true,
  operatorname = true,
}

-- Byte index just after the last unclosed "$|" on the line, or nil.
function M.inline_math_start(ltc)
  local pos = 1
  while true do
    local open = ltc:find("$|", pos, true)
    if not open then
      return nil
    end
    local close = ltc:find("|$", open + 2, true)
    if not close then
      return open + 2
    end
    pos = close + 2
  end
end

-- Name of the innermost open @tag above the cursor ("math", "code", ...) or nil.
function M.open_tag()
  local row = vim.api.nvim_win_get_cursor(0)[1]
  local lines = vim.api.nvim_buf_get_lines(0, math.max(0, row - 301), row - 1, false)
  for k = #lines, 1, -1 do
    local tag = lines[k]:match("^%s*@([%w%._-]+)")
    if tag == "end" then
      return nil
    end
    if tag then
      return tag
    end
  end
  return nil
end

-- True if the cursor sits inside the argument of a TEXT_CMDS command.
function M.in_text_arg(seg)
  local stack, k, n = {}, 1, #seg
  while k <= n do
    local c = seg:sub(k, k)
    if c == "\\" then
      local name = seg:match("^%a+%*?", k + 1)
      if name then
        local j = k + 1 + #name
        j = j + #seg:match("^%s*", j)
        if seg:sub(j, j) == "{" then
          local base = name:gsub("%*$", "")
          table.insert(stack, TEXT_CMDS[base] or false)
          k = j + 1
        else
          k = k + 1 + #name
        end
      else
        k = k + 2 -- escaped char such as \{ or \}
      end
    elseif c == "{" then
      table.insert(stack, false)
      k = k + 1
    elseif c == "}" then
      table.remove(stack)
      k = k + 1
    else
      k = k + 1
    end
  end
  for _, is_text in ipairs(stack) do
    if is_text then
      return true
    end
  end
  return false
end

-- "inline" | "block" | nil, plus the math part of the line.
function M.math_context(ltc)
  ltc = ltc or ""
  local start = M.inline_math_start(ltc)
  if start then
    return "inline", ltc:sub(start)
  end
  -- A line that is just "@..." is a tag being typed (e.g. @end), not math.
  if M.open_tag() == "math" and not ltc:match("^%s*@%a*$") then
    return "block", ltc
  end
  return nil, nil
end

function M.cond_math(ltc)
  local kind, seg = M.math_context(ltc)
  return kind ~= nil and not M.in_text_arg(seg)
end

function M.cond_inline(ltc)
  local kind, seg = M.math_context(ltc)
  return kind == "inline" and not M.in_text_arg(seg)
end

function M.cond_block(ltc)
  local kind, seg = M.math_context(ltc)
  return kind == "block" and not M.in_text_arg(seg)
end

-- Outside math, outside @code/@document.meta/other verbatim tags, outside `inline code`.
function M.cond_text(ltc)
  ltc = ltc or ""
  if M.math_context(ltc) then
    return false
  end
  local tag = M.open_tag()
  if tag and tag ~= "math" then
    return false
  end
  local _, ticks = ltc:gsub("`", "")
  return ticks % 2 == 0
end

-- The character before the matched trigger is not a letter or backslash.
function M.word_start(ltc, trig)
  local before = ltc:sub(1, #ltc - #(trig or "")):sub(-1)
  return before:match("[%a\\]") == nil
end

-- Only whitespace before the matched trigger.
function M.line_start(ltc, trig)
  return ltc:sub(1, #ltc - #(trig or "")):match("^%s*$") ~= nil
end

return M

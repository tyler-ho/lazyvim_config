-- LazyVim's mini.pairs only guards the *opening* side against unbalanced
-- brackets. Closing and backspace still assume every adjacent pair belongs
-- together:
--   * typing a closer always jumps over an adjacent one, so after deleting a
--     `)` (or `"`) you can never type it back;
--   * backspace inside `(|)` always deletes both, even when that `)` actually
--     closes an outer bracket.
-- Both now fall back to plain behavior when the line is unbalanced: more
-- openers than closers for brackets, an odd count for quotes.
local pair_of = { ["("] = ")", ["["] = "]", ["{"] = "}", ['"'] = '"', ["'"] = "'", ["`"] = "`" }

local function is_unbalanced(line, o, c)
  line = line:gsub("\\.", "") -- ignore escaped characters like \" or \)
  local _, count_open = line:gsub(vim.pesc(o), "")
  if o == c then
    return count_open % 2 == 1
  end
  local _, count_close = line:gsub(vim.pesc(c), "")
  return count_open > count_close
end

local function context()
  local line = vim.api.nvim_get_current_line()
  local col = vim.api.nvim_win_get_cursor(0)[2]
  return line, line:sub(col, col), line:sub(col + 1, col + 1)
end

return {
  "nvim-mini/mini.pairs",
  config = function(_, opts)
    LazyVim.mini.pairs(opts)

    local pairs = require("mini.pairs")

    -- `close` handles brackets, `closeopen` handles quotes
    for _, name in ipairs({ "close", "closeopen" }) do
      local orig = pairs[name]
      pairs[name] = function(pair, neigh_pattern)
        if vim.fn.mode() ~= "i" then
          return orig(pair, neigh_pattern)
        end
        local o, c = pair:sub(1, 1), pair:sub(2, 2)
        local line, _, next = context()
        -- an odd quote count means this quote closes the open one, wherever
        -- the cursor is, so never insert a new pair
        if (next == c or o == c) and is_unbalanced(line, o, c) then
          return c
        end
        return orig(pair, neigh_pattern)
      end
    end

    local bs = pairs.bs
    pairs.bs = function(key)
      if vim.fn.mode() ~= "i" then
        return bs(key)
      end
      local line, prev, next = context()
      if pair_of[prev] == next and is_unbalanced(line, prev, next) then
        return key or vim.keycode("<BS>")
      end
      return bs(key)
    end
  end,
}

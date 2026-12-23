-- ~/.config/nvim/lua/util/image_ts_conceal.lua
-- Load-time patch for image.nvim's renderer (the plugin checkout stays clean,
-- so lazy.nvim keeps updating it).
--
-- image.nvim anchors inline images with screenpos(), which ignores conceal, and
-- corrects for it in `resolve_concealed_screen_x` -- but only for persistent
-- extmark conceal. Treesitter conceal (Neorg's `/italic/`, `*bold*`, link
-- markers, ...) is invisible to it, so every inline formula after concealed
-- markup on the same line was drawn that many cells too far right.
-- This adds treesitter-concealed ranges to the ones it already subtracts.
local M = {}

-- Treesitter-concealed byte ranges on `row`, as { start, finish, conceal }.
-- Prepended to the renderer chunk, so it must not reference upvalues here.
local HELPER = [[
local __ts_conceal_ranges = function(buf, row, line_len)
  local ranges = {}
  local highlighter = vim.treesitter.highlighter.active[buf]
  if not highlighter then return ranges end
  highlighter.tree:for_each_tree(function(tstree, ltree)
    if not tstree then return end
    local hl_query = highlighter:get_query(ltree:lang())
    local query = hl_query and hl_query:query()
    if not query then return end
    for id, node, metadata in query:iter_captures(tstree:root(), buf, row, row + 1) do
      local conceal = metadata.conceal or metadata[id] and metadata[id].conceal
      if conceal ~= nil then
        local start_row, start_col, end_row, end_col = node:range()
        local start = start_row < row and 0 or start_col
        local finish = end_row > row and line_len or end_col
        if start_row <= row and end_row >= row and finish > start then
          ranges[#ranges + 1] = { start = start, finish = finish, conceal = conceal }
        end
      end
    end
  end)
  return ranges
end
]]

-- { anchor, replacement } pairs; each anchor must occur exactly once.
local EDITS = {
  {
    "  if not has_conceal_extmark then return nil end\n",
    "  local ts_ranges = __ts_conceal_ranges(image.buffer, row, #line)\n"
      .. "  if not has_conceal_extmark and #ts_ranges == 0 then return nil end\n",
  },
  {
    "  if #concealed_ranges == 0 then return nil end\n",
    "  for _, range in ipairs(ts_ranges) do\n"
      .. "    local range_start = math.max(range.start, segment_start)\n"
      .. "    local range_end = math.min(range.finish, col)\n"
      .. "    if range_end > range_start then\n"
      .. "      -- Same limitation as extmarks: a visible replacement char can't be reconstructed.\n"
      .. "      if conceallevel == 2 and range.conceal ~= \"\" then return nil end\n"
      .. "      concealed_ranges[#concealed_ranges + 1] = { start = range_start, finish = range_end }\n"
      .. "    end\n"
      .. "  end\n"
      .. "  if #concealed_ranges == 0 then return nil end\n",
  },
}

local function warn(msg)
  vim.schedule(function()
    vim.notify("image_ts_conceal: " .. msg .. "; using unpatched image.nvim renderer", vim.log.levels.WARN)
  end)
end

local function patched_source(path)
  local fd = io.open(path, "r")
  if not fd then
    return nil, "cannot read " .. path
  end
  local src = fd:read("*a")
  fd:close()
  for _, edit in ipairs(EDITS) do
    local anchor, replacement = edit[1], edit[2]
    local first = src:find(anchor, 1, true)
    if not first or src:find(anchor, first + 1, true) then
      return nil, "upstream renderer changed (anchor not found exactly once)"
    end
    src = src:sub(1, first - 1) .. replacement .. src:sub(first + #anchor)
  end
  -- Keep the helper on the first line so error line numbers stay accurate.
  return HELPER:gsub("\n", " ") .. src
end

function M.install()
  package.preload["image/renderer"] = function(name)
    package.preload[name] = nil
    local plugin = require("lazy.core.config").plugins["image.nvim"]
    if not plugin then
      warn("image.nvim not found")
      return nil
    end
    local path = plugin.dir .. "/lua/image/renderer.lua"
    local src, err = patched_source(path)
    if src then
      local chunk, load_err = load(src, "@" .. path)
      if chunk then
        return chunk(name)
      end
      err = load_err
    end
    warn(err)
    return dofile(path)
  end
end

return M

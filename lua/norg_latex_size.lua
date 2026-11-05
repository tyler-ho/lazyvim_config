local M = {}

-- Height of one 12pt LaTeX line at Neorg's DPI
function M.line_px()
  local ok, neorg = pcall(require, "neorg.core")
  local cfg = ok and neorg.modules.get_module_config("core.latex.renderer") or nil
  local dpi = (cfg and cfg.dpi) or 350
  return math.floor(12 / 72.27 * dpi + 0.5)
end

-- Read width/height straight from the PNG header
function M.png_size(p)
  local f = io.open(p, "rb")
  if not f then
    return
  end
  local header = f:read(24)
  f:close()
  if not header or #header < 24 or header:sub(13, 16) ~= "IHDR" then
    return
  end
  local function u32(i)
    local a, b, c, d = header:byte(i, i + 3)
    return ((a * 256 + b) * 256 + c) * 256 + d
  end
  return u32(17), u32(21)
end

-- About one terminal row per LaTeX line; capped at 3 rows
function M.rows_for(h)
  return math.min(3, math.max(1, math.floor(h / M.line_px() + 0.5)))
end

-- Pad short formulas to one LaTeX line so they aren't blown up
function M.pad_to_line(p)
  local line_px = M.line_px()
  local w, h = M.png_size(p)
  if not w or h >= line_px then
    return p
  end
  local out = (p:gsub("%.png$", "")) .. ".line.png"
  if vim.uv.fs_stat(out) then
    return out
  end
  local bin = vim.fn.executable("magick") == 1 and "magick" or "convert"
  local res =
    vim.system({ bin, p, "-background", "none", "-gravity", "center", "-extent", w .. "x" .. line_px, out }):wait()
  return res.code == 0 and out or p
end

-- Foreground color of the text around a formula (heading title, normal text, ...)
function M.context_color(buf, row, col)
  local function fg_of(group)
    local hl = vim.api.nvim_get_hl(0, { name = group, link = false })
    return hl and hl.fg
  end
  local ok, captures = pcall(vim.treesitter.get_captures_at_pos, buf, row, col)
  if ok then
    -- Most specific capture last; skip the math node itself
    for k = #captures, 1, -1 do
      local name = captures[k].capture
      if not name:find("inline_math", 1, true) then
        local fg = fg_of("@" .. name .. ".norg") or fg_of("@" .. name)
        if fg then
          return string.format("#%06x", fg)
        end
      end
    end
  end
  local fg = fg_of("Normal")
  return fg and string.format("#%06x", fg) or nil
end

-- Recolor a single-color transparent PNG, keeping its alpha
function M.recolor(p, hex)
  if not hex then
    return p
  end
  local out = (p:gsub("%.png$", "")) .. "." .. hex:sub(2) .. ".png"
  if vim.uv.fs_stat(out) then
    return out
  end
  local bin = vim.fn.executable("magick") == 1 and "magick" or "convert"
  local res = vim.system({ bin, p, "-fill", hex, "-colorize", "100", out }):wait()
  return res.code == 0 and out or p
end

return M

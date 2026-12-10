------------------------------------------------------------
--- util.lua
------------------------------------------------------------
local M = {}

-- Get appearance mode
---@return string
M.appearance = function()
  if vim.fn.has("mac") then
    local color = vim.fn.system("defaults read -g AppleInterfaceStyle")
    if string.match(color, ".*Dark.*") then
      return "dark"
    else
      return "light"
    end
  else
    return "dark"
  end
end

-- Determine if the directory exists
--- @param name string
--- @return boolean
M.exists = function(name)
  local f = io.open(name, "r")
  if f ~= nil then
    io.close(f)
    return true
  else
    return false
  end
end

--- @param list any[]
--- @param value any
M.contains = function(list, value)
  for _, v in ipairs(list) do
    if v == value then
      return true
    end
  end
  return false
end

-- Set submode mapping
---@param mode string | string[]
---@param lhs string
---@param repeat_key string
---@param rhs string | function
---@param opts? vim.keymap.set.Opts
M.map_submode = function(mode, lhs, repeat_key, rhs, opts)
  local plug_name = ""
  if type(mode) == "string" then
    plug_name = "<Plug>(" .. lhs .. mode .. ")"
  else
    plug_name = "<Plug>(" .. lhs .. ")"
  end
  vim.keymap.set(mode, lhs, rhs .. plug_name, opts)
  vim.keymap.set(mode, plug_name .. repeat_key, rhs .. plug_name)
end

-- Toggle option
---@param option string
---@param silent boolean?
---@param values? {[1]:any, [2]:any}
M.toggle = function(option, silent, values)
  if values then
    if vim.opt_local[option]:get() == values[1] then
      vim.opt_local[option] = values[2]
    else
      vim.opt_local[option] = values[1]
    end
    Snacks.notify("Set " .. option .. " to " .. vim.opt_local[option]:get())
    return
  end
  vim.opt_local[option] = not vim.opt_local[option]:get()
  if not silent then
    if vim.opt_local[option]:get() then
      Snacks.notify("Enabled " .. option)
    else
      Snacks.notify("Disabled " .. option)
    end
  end
end

-- Check file type
---@param filepath string
---@return boolean
M.is_binary_file = function(filepath)
  local handle = io.popen("file --mime " .. filepath)
  if handle then
    local result = handle:read("*a")
    handle:close()
    return string.match(result, "charset=binary") ~= nil
  end
  return false
end

-- Get table keys
---@param t table
---@return table
M.get_table_keys = function(t)
  local keys = {}
  for key, _ in pairs(t) do
    table.insert(keys, key)
  end
  return keys
end

---@param text string
---@return string, integer
M.escape = function(text)
  return text:gsub("([%^$()%.%[%]*+%-?])", "%%%1")
end

---@param msg string
M.error = function(msg)
  vim.notify(msg, vim.log.levels.ERROR)
end

return M

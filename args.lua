---@class Args
---@field options table
---@field positional table
---@field get_option fun(key: string|table, default: any): string|boolean

local is_option = function(v)
  return string.sub(v, 1, 2) == "--" or (#v == 2 and string.sub(v, 1, 1) == "-")
end

local trim_option = function(v)
  if string.sub(v, 1, 2) == "--" then
    return string.sub(v, 3)
  elseif #v == 2 and string.sub(v, 1, 1) == "-" then
    return string.sub(v, 2)
  end
  return v
end

local get_args = function()
  local options = {}
  local positional = {}

  local skip_next = false

  for i = 2, #arg do
    local v = arg[i]
    if skip_next then
      skip_next = false
      goto continue
    end

    if not is_option(v) then
      table.insert(positional, v)
      goto continue
    end


    -- Last argument, treat as flag if no value follows
    if i == #arg then
      v = trim_option(v)
      options[v] = true
      goto continue
    end

    local next = i + 1
    v = trim_option(v)
    if next > #arg then
      options[v] = true
    elseif is_option(arg[next]) then
      options[v] = true
      goto continue
    elseif arg[next] == "true" then
      options[v] = true
    elseif arg[next] == "false" then
      options[v] = false
    else
      options[v] = arg[next]
    end
    skip_next = true

    ::continue::
  end

  local get_option = function(key, default)
    if type(key) == "string" then
      local v = options[key]
      if v ~= nil then
        return v
      end
    end

    if type(key) == "table" then
      for _, k in ipairs(key) do
        local v = options[k]
        if v ~= nil then
          return v
        end
      end
    end

    return default
  end

  ---@type Args
  local args = {
    options = options,
    positional = positional,
    get_option = get_option
  }
  return args
end

return get_args

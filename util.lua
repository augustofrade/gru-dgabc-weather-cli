local get_tomorrow = function()
  local now = gru.time.now()
  local tomorrow = now.day() + 1

  local month = now.month()
  local months_31 = {
    1, 3, 5, 7, 8, 10, 12
  }
  for _, m in ipairs(months_31) do
    if month == m and tomorrow > 31 then
      tomorrow = 1
    end
  end
  return tomorrow
end

local log = function(s)
  print(gru.colors.light_black(s))
end

local logger = function(should_log)
  if should_log then
    return log
  else
    return function() end
  end
end

return {
  get_tomorrow = get_tomorrow,
  get_today = gru.time.now().day,
  logger = logger
}

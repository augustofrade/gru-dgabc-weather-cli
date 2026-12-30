local icons = function(key)
  key = key:lower()
  if key == "céu limpo" then
    return "🔵"
  elseif string.find(key, "névoa") then
    return "🌫️"
  elseif string.find(key, "sol") then
    return "☀️"
  elseif string.find(key, "chuva fraca") or string.find(key, "garoa") then
    return "🌦️"
  elseif string.find(key, "chuva") then
    return "🌧️"
  elseif string.find(key, "nublado") then
    return "☁️"
  elseif string.find(key, "trovoada") or string.find(key, "tempestade") then
    return "⛈️"
  end

  return "  "
end


local format_temperature = function(temp)
  local t = tonumber(temp)
  local icon = ""

  temp = tostring(temp)
  if #temp == 2 then
    temp = temp .. ".0"
  end
  temp = temp .. "°C"

  if t <= 18 then
    icon = "❄️ "
  elseif t <= 25 then
    icon = "🌤️ "
    temp = gru.colors.yellow(temp)
  elseif t <= 29 then
    icon = "🔥 "
    temp = gru.colors.light_red(temp)
  else
    icon = "💀 "
    temp = gru.colors.red(temp)
  end

  return icon .. temp
end
return {
  icons = icons,
  temperature = format_temperature
}

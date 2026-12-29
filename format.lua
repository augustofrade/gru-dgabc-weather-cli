local icons = function(key)
  if key == "Névoa" then
    return "🌫️"
  elseif key == "Sol" then
    return "☀️"
  elseif string.find(key, "Chuva") then
    return "🌧️"
  elseif key == "Nublado" then
    return "☁️"
  elseif string.find(key, "Trovoada") or string.find(key, "Tempestade") then
    return "⛈️"
  end
  return ""
end

local temperature_icon = function(temp)
  temp = tonumber(temp)
  if temp <= 18 then
    return "❄️ "
  elseif temp <= 25 then
    return "🌤️"
  elseif temp <= 29 then
    return "🔥"
  end
  return "💀"
end

local format_temperature = function(temp)
  return temperature_icon(temp) .. " " .. temp .. "°C"
end
return {
  icons = icons,
  temperature = format_temperature
}

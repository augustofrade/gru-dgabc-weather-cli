local format = require("format")

local print_todays_city_header = function(city)
  print("Cidade: " .. city.cidade)
  print("Data: " .. city.data)
  print("Condição: " .. format.icons(city.descricao) .. "  " .. city.descricao)
  print("Probabilidade de Chuva: " .. city.probabilidade_chuva .. "%")
  print("Temperatura: ")
  print("  Atual:  " .. format.temperature(city.temperatura))
  print("  Máxima: " .. format.temperature(city.maxima))
  print("  Mínima: " .. format.temperature(city.minima))
  print("  Sensação Térmica: " .. format.temperature(city.sensacao_termica))
end


local print_daily_weather_data = function(daily, skip_weather)
  print("Data: " .. daily.data)
  -- if skip_weather then
  --   return
  -- end
  print("  Condição: " .. format.icons(daily.condicao.descricao) .. "  " .. daily.condicao.descricao)
  print("  Temperatura: ")
  print("    Máxima: " .. format.temperature(daily.maxima))
  print("    Mínima: " .. format.temperature(daily.minima))
end

local print_hourly_weather_data = function(hourly, hour)
  local temperature = format.temperature(hourly.temperatura)
  local condition = format.icons(hourly.condicao.descricao) .. "  " .. hourly.condicao.descricao
  print("  " .. hour .. "    " .. temperature .. "    " .. condition)
end

local print_oneline_weather_data = function(city)
  local temp = format.temperature(city.temperatura)
  local condition = format.icons(city.descricao) .. "  " .. city.descricao
  print(city.cidade .. "  " .. temp .. "  " .. condition)
end

return {
  todays_city_header = print_todays_city_header,
  daily_weather_data = print_daily_weather_data,
  hourly_weather_data = print_hourly_weather_data,
  oneline_weather_data = print_oneline_weather_data
}

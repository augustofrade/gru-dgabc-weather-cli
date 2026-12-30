local format = require("format")
local args = require("args")()
local util = require("util")
local weather = require("weather")
local icons = format.icons

-- CLI options
local options = {
  hour = args.get_option({ "h", "hour" }),
  day = args.get_option({ "d", "day" }),
  filter_tomorrow = args.get_option({ "tomorrow" }),
  city = args.get_option({ "c", "city" }),
  skip_cache = args.get_option({ "skip-cache" })
}

if options.filter_tomorrow then
  options.day = tostring(util.get_tomorrow())
end

local city = weather.get(options.city, options.skip_cache)

local date = string.sub(city.data, 1, 10)
local hour = string.sub(city.data, 12, 16)
city.data = date .. " " .. hour

if options.day == nil then
  print("Cidade: " .. city.cidade)
  print("Data: " .. city.data)
  print("Condição: " .. icons(city.descricao) .. "  " .. city.descricao)
  print("Probabilidade de Chuva: " .. city.probabilidade_chuva .. "%")
  print("Temperatura: ")
  print("  Atual:  " .. format.temperature(city.temperatura))
  print("  Máxima: " .. format.temperature(city.maxima))
  print("  Mínima: " .. format.temperature(city.minima))
  print("  Sensação Térmica: " .. format.temperature(city.sensacao_termica))
end

for _, daily in ipairs(city.previsao) do
  local day = string.sub(daily.data, 9, 10)
  if options.day and day ~= options.day then
    goto continue
  end

  if options.day == nil and daily.data ~= date then
    print("---------------------------------------")
  end

  if daily.data ~= date then
    -- API returns current day info again, so print the header only for following days
    print("Data: " .. daily.data)
    print("  Condição: " .. icons(daily.condicao.descricao) .. "  " .. daily.condicao.descricao)
    print("  Temperatura: ")
    print("    Máxima: " .. format.temperature(daily.maxima))
    print("    Mínima: " .. format.temperature(daily.minima))
  end

  print("")
  for _, hourly in ipairs(daily.horas) do
    hour = string.sub(hourly.data, 12, 13)
    hour = hour .. "h"
    if options.hour and hour ~= options.hour then
      goto continue
    end

    local temperature = format.temperature(hourly.temperatura)
    local condition = icons(hourly.condicao.descricao) .. "  " .. hourly.condicao.descricao
    print("  " .. hour .. "    " .. temperature .. "    " .. condition)
    ::continue::
  end
  ::continue::
end

print("")

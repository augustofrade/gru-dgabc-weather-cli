---@class HasMinMaxTemperature
---@field maxima number
---@field minima number

---@class City
---@source Weather
---@field temperatura number
---@field sensacao_termica number
---@field previsao table<WeatherDaily>

---@class WeatherDaily
---@source Weather
---@source HasMinMaxTemperature
---@field condicao WeatherCondition
---@field horas table<WeatherHourly>

---@class WeatherHourly
---@source Weather
---@field condicao WeatherCondition

---@class WeatherCondition
---@field descricao string

---@class Weather
---@source WeatherCondition
---@field cidade string
---@field data string
---@field probabilidade_chuva number


local format = require("format")
local get_args = require("args")
local args = get_args()

local filter_hour = args.get_option({ "h", "hour" })
local filter_day = args.get_option({ "d", "day" })
local filter_tomorrow = args.get_option({ "tomorrow" })

if filter_tomorrow then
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

  filter_day = tostring(tomorrow)
end

local url = "https://www.dgabc.com.br/Content/Noticias/GerarUltimas/clima-weatherapi.json"

local resp, err = gru.http.get(url)
if err then
  error(err)
end

---@type table<City>
local data, err = gru.json.parse(resp.body:raw())
if err then
  error(err)
end

local city = data[1]
local icons = format.icons
local date = string.sub(city.data, 1, 10)
local hour = string.sub(city.data, 12, 16)

if filter_day == nil then
  print("Cidade: " .. city.cidade)
  print("Data: " .. date .. " " .. hour)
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
  if filter_day and day ~= filter_day then
    goto continue
  end

  if filter_day == nil and daily.data ~= date then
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
    if filter_hour and hour ~= filter_hour then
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

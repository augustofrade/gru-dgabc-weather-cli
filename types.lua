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

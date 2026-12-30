local format = require("format")
local args = require("args")()
local util = require("util")
local weather = require("weather")
local prints = require("prints")

-- CLI options
local options = {
  hour = args.get_option({ "h", "hour" }),
  day = args.get_option({ "d", "day" }),
  daily_only = args.get_option({ "daily-only" }),
  filter_tomorrow = args.get_option({ "tomorrow" }),
  filter_today = args.get_option({ "today" }),
  city = args.get_option({ "c", "city" }),
  skip_cache = args.get_option({ "skip-cache" }),
  benchmark = args.get_option({ "benchmark" }),
  minimal_display = args.get_option({ "now", "minimal" }),
  log = args.get_option({ "log" }, true)
}

if options.benchmark then
  gru.runtime.benchmark_execution()
end

local city = weather.get(options.city, options.skip_cache, options.log)
if not city then
  print(gru.colors.light_red("Cidade não encontrada\n"))
  return
end

if options.minimal_display then
  prints.minimal_weather_data(city)
  return
end

if options.filter_today then
  options.day = tostring(util.get_today())
elseif options.filter_tomorrow then
  options.day = tostring(util.get_tomorrow())
end

local date = string.sub(city.data, 1, 10)
local hour = string.sub(city.data, 12, 16)
city.data = date .. " " .. hour

local todays_day = tostring(gru.time.now().day())
if options.day == nil or options.day == todays_day then
  -- Display full city header only if a day different from today is requested
  -- As the full city data is for the current day only.
  prints.todays_city_header(city)
end



------------------------------
--- Actual Weather Display ---
------------------------------


for i, daily in ipairs(city.previsao) do
  local day = string.sub(daily.data, 9, 10)
  if options.day and day ~= options.day then
    goto continue
  end

  if options.day == nil and daily.data ~= date then
    -- Show a separator only for days other than today
    print("---------------------------------------")
  end

  if i > 1 then
    -- API returns the same city weather data for the current day,
    -- therefore, print the header only for second and third days
    prints.daily_weather_data(daily, options.hour ~= nil)
  end

  if options.daily_only then
    goto continue
  end

  print("")
  for _, hourly in ipairs(daily.horas) do
    hour = string.sub(hourly.data, 12, 13)
    hour = hour .. "h"
    if options.hour and hour ~= options.hour then
      goto continue
    end

    prints.hourly_weather_data(hourly, hour)
    ::continue::
  end
  ::continue::
end

print("")

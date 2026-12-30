local url = "https://www.dgabc.com.br/Content/Noticias/GerarUltimas/clima-weatherapi.json"

local temp_dir = gru.fs.temp_dir()
local temp_file = gru.path.join(temp_dir, "gru_weather_cache.json")
local cache_duration = 60 * 15 -- 15 minutes

-- Get cached weather data if available and not expired
local get_cached = function()
  if not gru.fs.exists(temp_file) then
    return nil
  end

  local stat = gru.fs.stat(temp_file)
  if stat.last_modification_time + cache_duration < gru.time.now().unix() then
    return nil
  end

  local content = gru.fs.read_file(temp_file)
  return gru.json.parse(content)
end

-- Filter weather data by city
local filter_city = function(data, city)
  if not city then
    return data[1]
  end


  for _, c in ipairs(data) do
    if c.cidade == city then
      return c
    end
  end

  return nil
end

-- Fetch weather data from API or cache
local get_api = function(city, skip_cache, should_log)
  local log = require("util").logger(should_log)

  local cached = get_cached()
  if not skip_cache and cached then
    log("Using cached weather data\n")
    return filter_city(cached, city)
  end

  log("Fetching weather data from remote resource\n")

  local resp, err = gru.http.get(url)
  if err then
    error(err)
  end

  local body = resp.body:raw()

  ---@type table<City>
  local data, err = gru.json.parse(body)
  if err then
    error(err)
  end

  gru.fs.write_file(temp_file, body)

  return filter_city(data, city)
end

return {
  get = get_api
}
